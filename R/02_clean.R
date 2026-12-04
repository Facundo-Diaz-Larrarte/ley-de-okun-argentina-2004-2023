# 02_clean.R — Calendario único, limpieza, transformaciones y validaciones
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
})

cat("=== [02_clean.R] Construyendo tabla calendario 2004T1–2023T4 ===\n")

raw_list <- readRDS("data/processed/raw_parsed.rds")

# 1. Calendario maestro completo (80 trimestres consecutivos, antes de cualquier join o rezago)
cal <- expand.grid(trimestre = 1:4, anio = 2004:2023) %>%
  arrange(anio, trimestre) %>%
  mutate(
    t_idx = row_number(),
    periodo = paste0(anio, "T", trimestre),
    anio_trim = anio + (trimestre - 1) / 4
  ) %>%
  select(t_idx, periodo, anio, trimestre, anio_trim)

if (nrow(cal) != 80L) stop("El calendario 2004T1–2023T4 debe tener exactamente 80 filas.")

# 2. Unir series oficiales
df <- cal %>%
  left_join(raw_list$pib_orig %>% select(periodo, pib_real), by = "periodo") %>%
  left_join(raw_list$pib_desest %>% select(periodo, pib_desest), by = "periodo") %>%
  left_join(raw_list$eph_sspm %>% select(periodo, desempleo = desempleo_sspm), by = "periodo")

# Aserciones de esquema y rangos
if (nrow(df) != 80L) stop("Join alteró el número de filas.")
if (any(duplicated(df$periodo))) stop("Periodos duplicados.")
if (any(is.na(df$pib_real)) || any(df$pib_real <= 0)) stop("PIB real faltante o <= 0.")
if (any(is.na(df$pib_desest)) || any(df$pib_desest <= 0)) stop("PIB desestacionalizado faltante o <= 0.")
if (any(df$desempleo <= 0 | df$desempleo >= 100, na.rm = TRUE)) stop("Desempleo fuera de (0, 100).")

# 3. Transformaciones y banderas (muestra observada sin imputación)
df <- df %>%
  mutate(
    flag_imputado = FALSE,
    flag_cobertura = ifelse(periodo <= "2006T2", "28_aglomerados", "31_aglomerados"),
    flag_indec_reserva = (periodo >= "2007T2" & periodo <= "2015T4"),
    pib_lag1 = lag(pib_real, 1L),
    pib_desest_lag1 = lag(pib_desest, 1L),
    u_lag1 = lag(desempleo, 1L),
    # Crecimiento porcentual QoQ (escala %: 1.5 significa +1.5%)
    g_pib = 100 * (pib_real / pib_lag1 - 1),
    g_pib_desest = 100 * (pib_desest / pib_desest_lag1 - 1),
    # Crecimiento interanual (para sensibilidad)
    g_pib_ia = 100 * (pib_real / lag(pib_real, 4L) - 1),
    # Cambio absoluto de desocupación (puntos porcentuales; NA si falta u_t o u_{t-1})
    delta_u = desempleo - u_lag1,
    d_covid = ifelse(periodo == "2020T2", 1L, 0L),
    g_pos = ifelse(is.na(g_pib), NA_real_, pmax(g_pib, 0)),
    g_neg = ifelse(is.na(g_pib), NA_real_, pmin(g_pib, 0)),
    g_pos_desest = ifelse(is.na(g_pib_desest), NA_real_, pmax(g_pib_desest, 0)),
    g_neg_desest = ifelse(is.na(g_pib_desest), NA_real_, pmin(g_pib_desest, 0)),
    flag_valido = !is.na(g_pib) & !is.na(delta_u),
    flag_valido_sin_2015T3 = flag_valido & !(periodo %in% c("2015T3")),
    flag_valido_sin_covid = flag_valido & !(periodo %in% c("2020T2", "2020T3"))
  ) %>%
  select(-pib_lag1, -pib_desest_lag1, -u_lag1)

# Verificar que 2016T2 NO tenga delta_u válido (no unir trimestres no consecutivos)
if (!is.na(df$delta_u[df$periodo == "2016T2"])) {
  stop("Error crítico: 2016T2 no debe tener delta_u porque 2016T1 está ausente.")
}
if (sum(df$flag_valido) != 76L) {
  stop(sprintf("Se esperaban 76 diferencias válidas observadas, se obtuvieron %d.", sum(df$flag_valido)))
}

# 4. Dataset de sensibilidad: imputación recursiva de Fleisman (2025)
# Media móvil de los últimos 4 trimestres sobre 2015T3–2016T1
df_imp <- df %>%
  mutate(desempleo_orig = desempleo)

for (p_target in c("2015T3", "2015T4", "2016T1")) {
  idx <- which(df_imp$periodo == p_target)
  df_imp$desempleo[idx] <- mean(df_imp$desempleo[(idx - 4L):(idx - 1L)])
  df_imp$flag_imputado[idx] <- TRUE
}

df_imp <- df_imp %>%
  mutate(
    delta_u = desempleo - lag(desempleo, 1L),
    flag_valido = !is.na(g_pib) & !is.na(delta_u),
    flag_valido_sin_covid = flag_valido & !(periodo %in% c("2020T2", "2020T3"))
  )

if (sum(df_imp$flag_valido) != 79L) {
  stop("Dataset imputado debe tener 79 diferencias válidas.")
}

# 5. Guardar CSVs limpios y diccionario de datos
write.csv(df, "data/processed/okun_argentina_trimestral.csv", row.names = FALSE)
write.csv(df_imp, "data/processed/okun_argentina_imputado_fleisman.csv", row.names = FALSE)

dict <- data.frame(
  variable = names(df),
  tipo = sapply(df, function(x) class(x)[1]),
  unidad = c(
    "indice entero (1-80)", "texto YYYYTi", "anio calendario", "trimestre (1-4)", "anio decimal",
    "millones de ARS a precios de 2004", "millones de ARS a precios de 2004 (desest.)",
    "porcentaje (0-100)", "logico", "categoria", "logico",
    "porcentaje (% QoQ)", "porcentaje (% QoQ desest.)", "porcentaje (% interanual)",
    "puntos porcentuales (p.p. QoQ)", "dummy binaria (0/1)",
    "porcentaje (%)", "porcentaje (%)", "porcentaje (%)", "porcentaje (%)",
    "logico", "logico", "logico"
  ),
  descripcion = c(
    "Indice temporal consecutivo trimestral",
    "Identificador de trimestre (2004T1-2023T4)",
    "Anio", "Trimestre del anio", "Tiempo continuo para graficos",
    "PIB real serie original (INDEC Cuadro 1)",
    "PIB real serie desestacionalizada (INDEC)",
    "Tasa de desocupacion EPH urbana (0-100%)",
    "Indica observacion imputada (FALSE en muestra principal)",
    "Cobertura EPH (28 hasta 2006T2; 31 desde 2006T3)",
    "Periodo con reservas estadisticas oficiales INDEC (2007T2-2015T4)",
    "Crecimiento trimestral del PIB real original: 100*(PIB_t/PIB_{t-1}-1)",
    "Crecimiento trimestral del PIB real desestacionalizado",
    "Crecimiento interanual del PIB real original",
    "Cambio trimestral de la tasa de desocupacion: u_t - u_{t-1}",
    "Pulso COVID-19 (1 en 2020T2, 0 en el resto)",
    "Componente positivo de g_pib: max(g_pib, 0)",
    "Componente negativo de g_pib: min(g_pib, 0)",
    "Componente positivo de g_pib_desest: max(g_pib_desest, 0)",
    "Componente negativo de g_pib_desest: min(g_pib_desest, 0)",
    "Muestra observada valida (N=76)",
    "Muestra observada excluyendo tambien 2015T3 (N=75)",
    "Muestra observada excluyendo 2020T2 y 2020T3 (N=74)"
  ),
  stringsAsFactors = FALSE
)
write.csv(dict, "data/metadata/data_dictionary.csv", row.names = FALSE)

# 6. Verificación manual de 3 trimestres normales y bordes de huecos/COVID
sink("outputs/logs/verificacion_manual_transformaciones.txt")
cat("=== Verificación manual de transformaciones (T08) ===\n\n")
check_periods <- c("2004T1", "2004T2", "2010T3", "2015T2", "2015T3", "2015T4", "2016T1", "2016T2", "2016T3", "2020T1", "2020T2", "2020T3", "2023T4")
print(df[df$periodo %in% check_periods, c("t_idx", "periodo", "pib_real", "pib_desest", "desempleo", "g_pib", "g_pib_desest", "delta_u", "flag_valido")], row.names = FALSE)

cat("\nVerificación aritmética puntual:\n")
for (p in c("2004T2", "2010T3", "2023T4")) {
  i <- which(df$periodo == p)
  g_calc <- 100 * (df$pib_real[i] / df$pib_real[i - 1] - 1)
  du_calc <- df$desempleo[i] - df$desempleo[i - 1]
  cat(sprintf("%s: g_pib = %.6f (manual %.6f) | delta_u = %.6f (manual %.6f)\n",
              p, df$g_pib[i], g_calc, df$delta_u[i], du_calc))
  stopifnot(abs(df$g_pib[i] - g_calc) < 1e-12, abs(df$delta_u[i] - du_calc) < 1e-12)
}
cat("\nValores imputados sensibilidad Fleisman (media movil 4T):\n")
print(df_imp[df_imp$periodo %in% c("2015T2", "2015T3", "2015T4", "2016T1", "2016T2"),
             c("periodo", "desempleo_orig", "desempleo", "flag_imputado", "delta_u")], row.names = FALSE)
sink()

cat("=== [02_clean.R] Completado. N válido observado = 76; N imputado = 79 ===\n")

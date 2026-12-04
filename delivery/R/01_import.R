# 01_import.R — Importación y auditoría de fuentes oficiales inalteradas
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(readxl)
  library(dplyr)
})

cat("=== [01_import.R] Iniciando importación desde data/raw/ ===\n")

req_files <- c(
  "data/raw/indec_pib_oferta_demanda_original.xls",
  "data/raw/indec_pib_oferta_demanda_desest.xls",
  "data/raw/sspm_indec_eph_continua_2003_2026.csv",
  "data/raw/indec_eph_cuadros_2016_2026.xls"
)
for (f in req_files) {
  if (!file.exists(f)) stop("Archivo raw faltante: ", f)
}

# 1. PIB real original (Base 2004, millones de pesos) — Cuadro 1
pib_raw <- suppressMessages(
  read_excel("data/raw/indec_pib_oferta_demanda_original.xls",
             sheet = "cuadro 1", col_names = FALSE)
)

# Verificar esquema esperado
row_pib_idx <- which(grepl("^Producto Interno Bruto$", trimws(as.character(pib_raw[[2]]))))
if (length(row_pib_idx) != 1L) stop("No se encontró fila única 'Producto Interno Bruto' en cuadro 1.")
if (!grepl("precios de 2004", paste(as.character(pib_raw[2, 1]), collapse = " "), ignore.case = TRUE)) {
  stop("Unidad inesperada en PIB original (se esperaba precios de 2004).")
}

row_yr_orig <- as.character(unlist(pib_raw[4, ]))
row_tr_orig <- as.character(unlist(pib_raw[5, ]))
row_val_orig <- suppressWarnings(as.numeric(unlist(pib_raw[row_pib_idx, ])))

pib_orig_df <- data.frame(anio = integer(), trimestre = integer(), pib_real = numeric(), stringsAsFactors = FALSE)
cur_yr <- NA_integer_
for (j in 3:ncol(pib_raw)) {
  yr_txt <- trimws(row_yr_orig[j])
  if (!is.na(yr_txt) && grepl("^(20[0-9]{2})", yr_txt)) {
    cur_yr <- as.integer(sub("^(20[0-9]{2}).*", "\\1", yr_txt))
  }
  tr_txt <- trimws(row_tr_orig[j])
  if (!is.na(tr_txt) && grepl("^[1-4].*trimestre", tr_txt, ignore.case = TRUE) && !is.na(cur_yr)) {
    tr_num <- as.integer(sub("^([1-4]).*", "\\1", tr_txt))
    val <- row_val_orig[j]
    if (!is.na(val)) {
      pib_orig_df <- rbind(pib_orig_df, data.frame(anio = cur_yr, trimestre = tr_num, pib_real = val))
    }
  }
}
pib_orig_df <- pib_orig_df %>%
  mutate(periodo = paste0(anio, "T", trimestre)) %>%
  arrange(anio, trimestre)

if (any(duplicated(pib_orig_df$periodo))) stop("Duplicados en pib_orig_df.")
if (any(pib_orig_df$pib_real <= 0)) stop("Valores no positivos en pib_real.")
cat(sprintf("PIB original importado: %d trimestres (%s a %s)\n",
            nrow(pib_orig_df), min(pib_orig_df$periodo), max(pib_orig_df$periodo)))

# 2. PIB real desestacionalizado (Base 2004, millones de pesos)
pibd_raw <- suppressMessages(
  read_excel("data/raw/indec_pib_oferta_demanda_desest.xls",
             sheet = "desestacionalizado n", col_names = FALSE)
)
hdr_idx <- which(trimws(as.character(pibd_raw[[1]])) == "Año" &
                   trimws(as.character(pibd_raw[[2]])) == "Trimestre" &
                   trimws(as.character(pibd_raw[[3]])) == "PIB")
if (length(hdr_idx) != 1L) stop("Esquema inesperado en PIB desestacionalizado.")

roman_map <- c("I" = 1L, "II" = 2L, "III" = 3L, "IV" = 4L)
pib_desest_df <- data.frame(anio = integer(), trimestre = integer(), pib_desest = numeric(), stringsAsFactors = FALSE)
cur_yr <- NA_integer_
for (i in (hdr_idx + 1L):nrow(pibd_raw)) {
  yr_txt <- trimws(as.character(pibd_raw[[1]][i]))
  if (!is.na(yr_txt) && grepl("^(20[0-9]{2})", yr_txt)) {
    cur_yr <- as.integer(sub("^(20[0-9]{2}).*", "\\1", yr_txt))
  }
  tr_txt <- trimws(as.character(pibd_raw[[2]][i]))
  val <- suppressWarnings(as.numeric(pibd_raw[[3]][i]))
  if (!is.na(tr_txt) && tr_txt %in% names(roman_map) && !is.na(cur_yr) && !is.na(val)) {
    pib_desest_df <- rbind(pib_desest_df,
                           data.frame(anio = cur_yr, trimestre = unname(roman_map[tr_txt]), pib_desest = val))
  }
}
pib_desest_df <- pib_desest_df %>%
  mutate(periodo = paste0(anio, "T", trimestre)) %>%
  arrange(anio, trimestre)

if (any(duplicated(pib_desest_df$periodo))) stop("Duplicados en pib_desest_df.")
if (any(pib_desest_df$pib_desest <= 0)) stop("Valores no positivos en pib_desest.")
cat(sprintf("PIB desestacionalizado importado: %d trimestres (%s a %s)\n",
            nrow(pib_desest_df), min(pib_desest_df$periodo), max(pib_desest_df$periodo)))

# 3. EPH Continua histórica (SSPM / INDEC CSV, escala 0-1 -> 0-100 p.p.)
sspm <- read.csv("data/raw/sspm_indec_eph_continua_2003_2026.csv", stringsAsFactors = FALSE)
if (!all(c("indice_tiempo", "eph_continua_desocupacion_total") %in% names(sspm))) {
  stop("Columnas esperadas ausentes en CSV SSPM.")
}
eph_sspm_df <- sspm %>%
  transmute(
    anio = as.integer(substr(indice_tiempo, 1, 4)),
    mes = as.integer(substr(indice_tiempo, 6, 7)),
    trimestre = (mes - 1L) %/% 3L + 1L,
    periodo = paste0(anio, "T", trimestre),
    desempleo_sspm = as.numeric(eph_continua_desocupacion_total) * 100
  ) %>%
  select(periodo, anio, trimestre, desempleo_sspm) %>%
  arrange(anio, trimestre)

if (any(duplicated(eph_sspm_df$periodo))) stop("Duplicados en eph_sspm_df.")
if (any(eph_sspm_df$desempleo_sspm < 0 | eph_sspm_df$desempleo_sspm > 100, na.rm = TRUE)) {
  stop("Tasa de desocupación fuera de rango [0, 100] en SSPM.")
}
cat(sprintf("EPH SSPM importada: %d trimestres (%s a %s), NAs = %d\n",
            nrow(eph_sspm_df), min(eph_sspm_df$periodo), max(eph_sspm_df$periodo),
            sum(is.na(eph_sspm_df$desempleo_sspm))))

# 4. EPH Cuadro 1.8 oficial INDEC (2016T2-2026T2) para validación cruzada
raw18 <- suppressMessages(
  read_excel("data/raw/indec_eph_cuadros_2016_2026.xls", sheet = "Cuadro 1.8", col_names = FALSE)
)
row_tot_idx <- which(grepl("Total 31 aglomerados urbanos", as.character(raw18[[1]]), ignore.case = TRUE))
if (length(row_tot_idx) != 1L) stop("No se encontró fila única 'Total 31 aglomerados urbanos' en Cuadro 1.8.")

r_yr <- as.character(unlist(raw18[3, ]))
r_tr <- as.character(unlist(raw18[5, ]))
r_u  <- suppressWarnings(as.numeric(unlist(raw18[row_tot_idx, ])))

eph_xls_df <- data.frame(periodo = character(), desempleo_indec_xls = numeric(), stringsAsFactors = FALSE)
cur_yr <- NA_integer_
for (j in 2:ncol(raw18)) {
  if (!is.na(r_yr[j]) && grepl("20[0-9]{2}", r_yr[j])) {
    cur_yr <- as.integer(sub(".*(20[0-9]{2}).*", "\\1", r_yr[j]))
  }
  if (!is.na(r_tr[j]) && grepl("^[1-4]", trimws(r_tr[j])) && !is.na(cur_yr) && !is.na(r_u[j])) {
    tr <- as.integer(sub("^([1-4]).*", "\\1", trimws(r_tr[j])))
    eph_xls_df <- rbind(eph_xls_df, data.frame(periodo = paste0(cur_yr, "T", tr), desempleo_indec_xls = r_u[j]))
  }
}

overlap <- inner_join(eph_sspm_df, eph_xls_df, by = "periodo") %>%
  filter(periodo >= "2016T2" & periodo <= "2023T4") %>%
  mutate(diff_abs = abs(desempleo_sspm - desempleo_indec_xls))

max_diff <- max(overlap$diff_abs, na.rm = TRUE)
cat(sprintf("Validación solapamiento EPH 2016T2–2023T4 (n=%d): diff máx = %.5f p.p.\n", nrow(overlap), max_diff))
if (max_diff > 0.1) stop("Discrepancia excesiva (> 0.1 p.p.) entre SSPM e INDEC Cuadro 1.8.")

write.csv(overlap, "outputs/tables/audit_eph_overlap.csv", row.names = FALSE)

# 5. Guardar auditoría de disponibilidad 2003T1–2023T4
cal_audit <- expand.grid(trimestre = 1:4, anio = 2003:2023) %>%
  arrange(anio, trimestre) %>%
  mutate(periodo = paste0(anio, "T", trimestre)) %>%
  left_join(pib_orig_df %>% select(periodo, pib_real), by = "periodo") %>%
  left_join(pib_desest_df %>% select(periodo, pib_desest), by = "periodo") %>%
  left_join(eph_sspm_df %>% select(periodo, desempleo_sspm), by = "periodo") %>%
  left_join(eph_xls_df, by = "periodo") %>%
  mutate(
    cobertura_eph = case_when(
      periodo <= "2003T2" ~ "Pre-EPH Continua",
      periodo <= "2006T2" ~ "28 aglomerados",
      TRUE ~ "31 aglomerados"
    ),
    nota_indec = case_when(
      anio == 2003 ~ "Fuera de serie PIB base 2004",
      periodo >= "2007T2" & periodo <= "2015T4" ~ "Reserva INDEC 2007-2015 (Decreto 55/2016)",
      periodo == "2016T1" ~ "EPH suspendida (emergencia estadistica)",
      periodo == "2020T2" ~ "ASPO COVID-19: relevamiento telefonico y advertencia INDEC",
      TRUE ~ "Serie regular"
    )
  )

write.csv(cal_audit, "data/metadata/audit_trimestral.csv", row.names = FALSE)

saveRDS(
  list(pib_orig = pib_orig_df, pib_desest = pib_desest_df, eph_sspm = eph_sspm_df, eph_xls = eph_xls_df),
  file = "data/processed/raw_parsed.rds"
)
cat("=== [01_import.R] Completado correctamente ===\n")

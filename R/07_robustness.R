# 07_robustness.R — Sensibilidad, réplica Fleisman (2025), estabilidad y modelo dinámico M4
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
  library(lmtest)
  library(sandwich)
  library(car)
  library(ggplot2)
})

cat("=== [07_robustness.R] Ejecutando análisis de robustez y sensibilidad ===\n")

saved <- readRDS("outputs/models/modelos_principales.rds")
vcov_calendar_hac <- saved$vcov_calendar_hac
df <- read.csv("data/processed/okun_argentina_trimestral.csv", stringsAsFactors = FALSE) %>%
  mutate(trim_f = factor(trimestre, levels = 1:4, labels = c("T1", "T2", "T3", "T4")))
df_imp <- read.csv("data/processed/okun_argentina_imputado_fleisman.csv", stringsAsFactors = FALSE) %>%
  mutate(trim_f = factor(trimestre, levels = 1:4, labels = c("T1", "T2", "T3", "T4")))

fit_extract <- function(mod, label, var_name, t_idx) {
  V_hc1 <- vcovHC(mod, type = "HC1")
  V_hac <- vcov_calendar_hac(mod, t_idx, lag = 4L, adjust = TRUE)
  ct_hc1 <- coeftest(mod, vcov. = V_hc1)
  ct_hac <- coeftest(mod, vcov. = V_hac)
  est <- ct_hac[var_name, 1]
  se_hc1 <- ct_hc1[var_name, 2]
  se_hac <- ct_hac[var_name, 2]
  p_hac <- ct_hac[var_name, 4]
  t_crit <- qt(0.975, df = df.residual(mod))
  s <- summary(mod)
  data.frame(
    especificacion = label,
    variable = var_name,
    n = nobs(mod),
    estimacion = unname(est),
    se_hc1 = unname(se_hc1),
    se_hac = unname(se_hac),
    p_hac = unname(p_hac),
    ic95_hac_inf = unname(est - t_crit * se_hac),
    ic95_hac_sup = unname(est + t_crit * se_hac),
    r2 = s$r.squared,
    r2_adj = s$adj.r.squared,
    stringsAsFactors = FALSE
  )
}

rob_rows <- list()

# Base M2a, M2b, M2b_desest para referencia
d_obs <- df %>% filter(flag_valido)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib + trim_f, data = d_obs), "Base M2a (PIB orig., N=76)", "g_pib", d_obs$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib + trim_f + d_covid, data = d_obs), "Base M2b (PIB orig. + COVID, N=76)", "g_pib", d_obs$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib_desest + trim_f + d_covid, data = d_obs), "Base M2b_desest (PIB desest. + COVID, N=76)", "g_pib_desest", d_obs$t_idx)

# S1: Exclusion COVID (sin 2020T2; sin 2020T2-2020T3)
d_no_t2 <- d_obs %>% filter(periodo != "2020T2")
d_no_cov <- d_obs %>% filter(flag_valido_sin_covid)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib + trim_f, data = d_no_t2), "S1a: PIB orig. sin 2020T2", "g_pib", d_no_t2$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib + trim_f, data = d_no_cov), "S1b: PIB orig. sin 2020T2-T3", "g_pib", d_no_cov$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib_desest + trim_f, data = d_no_cov), "S1c: PIB desest. sin 2020T2-T3", "g_pib_desest", d_no_cov$t_idx)

# S2: Politica de faltantes (sin 2015T3 vs imputado Fleisman 4T MA)
d_no_15t3 <- df %>% filter(flag_valido_sin_2015T3)
d_imp <- df_imp %>% filter(flag_valido)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib + trim_f + d_covid, data = d_no_15t3), "S2a: Obs. excluyendo también 2015T3", "g_pib", d_no_15t3$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib + trim_f + d_covid, data = d_imp), "S2b: Imputado Fleisman 4T MA + COVID", "g_pib", d_imp$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib_desest + trim_f + d_covid, data = d_imp), "S2c: Imputado 4T MA (PIB desest. + COVID)", "g_pib_desest", d_imp$t_idx)

# S3: Submuestras (post-2016 limpia y 31 aglomerados desde 2006T4)
d_post16 <- d_obs %>% filter(periodo >= "2016T3")
d_post16_nocov <- d_post16 %>% filter(!(periodo %in% c("2020T2", "2020T3")))
d_31agl <- d_obs %>% filter(periodo >= "2006T4")
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib + trim_f + d_covid, data = d_post16), "S3a: Submuestra limpia 2016T3-2023T4 (PIB orig.)", "g_pib", d_post16$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib_desest + trim_f + d_covid, data = d_post16), "S3b: Submuestra limpia 2016T3-2023T4 (PIB desest.)", "g_pib_desest", d_post16$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib_desest + trim_f, data = d_post16_nocov), "S3c: Submuestra 2016T3-2023T4 sin 2020T2-T3", "g_pib_desest", d_post16_nocov$t_idx)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib_desest + trim_f + d_covid, data = d_31agl), "S3d: Cobertura 31 aglom. 2006T4-2023T4 (PIB desest.)", "g_pib_desest", d_31agl$t_idx)

# S4: Crecimiento interanual (advirtiendo autocorrelacion por solapamiento)
rob_rows[[length(rob_rows) + 1L]] <- fit_extract(lm(delta_u ~ g_pib_ia + trim_f + d_covid, data = d_obs %>% filter(!is.na(g_pib_ia))), "S4: Crecimiento interanual PIB orig. (HAC)", "g_pib_ia", (d_obs %>% filter(!is.na(g_pib_ia)))$t_idx)

rob_tbl <- bind_rows(rob_rows)
write.csv(rob_tbl, "outputs/tables/robustez_sensibilidad.csv", row.names = FALSE)

# S5: Replica exacta de ventana Fleisman (2005T1-2021T2, N=66)
d_fl_imp <- df_imp %>% filter(periodo >= "2005T1" & periodo <= "2021T2")
d_fl_obs <- d_obs %>% filter(periodo >= "2005T1" & periodo <= "2021T2")
m_fl_imp <- lm(delta_u ~ g_pib + trim_f, data = d_fl_imp)
m_fl_obs <- lm(delta_u ~ g_pib + trim_f, data = d_fl_obs)
m_fl_cov <- lm(delta_u ~ g_pib + trim_f + d_covid, data = d_fl_imp)

rep_tbl <- bind_rows(
  fit_extract(m_fl_imp, "Replica Fleisman (2005T1-2021T2, imputado 4T MA, sin COVID)", "g_pib", d_fl_imp$t_idx),
  fit_extract(m_fl_obs, "Ventana Fleisman solo observados (2005T1-2021T2, N=63)", "g_pib", d_fl_obs$t_idx),
  fit_extract(m_fl_cov, "Ventana Fleisman imputado + d_covid (2005T1-2021T2)", "g_pib", d_fl_imp$t_idx)
)
write.csv(rep_tbl, "outputs/tables/replicacion_fleisman.csv", row.names = FALSE)

# S6: Prueba ex ante de quiebre estructural (2016T3: reinicio EPH / post-2015)
d_obs <- d_obs %>% mutate(d_post16 = ifelse(periodo >= "2016T3", 1L, 0L))
m_chow <- lm(delta_u ~ g_pib_desest * d_post16 + trim_f + d_covid, data = d_obs)
V_chow_hac <- vcov_calendar_hac(m_chow, d_obs$t_idx, lag = 4L, adjust = TRUE)
w_chow <- linearHypothesis(m_chow, c("d_post16 = 0", "g_pib_desest:d_post16 = 0"), vcov. = V_chow_hac, test = "F")
chow_df <- data.frame(
  punto_quiebre = "2016T3 (reinicio EPH / post-2015)",
  modelo_base = "M2b_desest",
  f_hac = w_chow$F[2],
  df1 = w_chow$Df[2],
  df2 = w_chow$Res.Df[2],
  p_hac = w_chow$`Pr(>F)`[2],
  cambio_pendiente = unname(coef(m_chow)["g_pib_desest:d_post16"]),
  n = nobs(m_chow),
  stringsAsFactors = FALSE
)
write.csv(chow_df, "outputs/tables/quiebre_estructural_chow.csv", row.names = FALSE)

# S7: Evaluacion modelo dinamico M4 (rezagos estrictamente calendarizados)
df_dyn <- df %>%
  mutate(
    lag_g_pib = lag(g_pib, 1L),
    lag_g_desest = lag(g_pib_desest, 1L),
    lag_delta_u = lag(delta_u, 1L)
  ) %>%
  filter(flag_valido & !is.na(lag_delta_u) & !is.na(lag_g_pib))

m4_orig <- lm(delta_u ~ g_pib + lag_g_pib + lag_delta_u + trim_f + d_covid, data = df_dyn)
m4_desest <- lm(delta_u ~ g_pib_desest + lag_g_desest + lag_delta_u + trim_f + d_covid, data = df_dyn)

extract_m4 <- function(mod, name, g0, g1, t_idx) {
  V_hac <- vcov_calendar_hac(mod, t_idx, lag = 4L, adjust = TRUE)
  ct <- coeftest(mod, vcov. = V_hac)
  s <- summary(mod)
  dm_lr <- deltaMethod(mod, paste0("(`", g0, "` + `", g1, "`) / (1 - `lag_delta_u`)"), vcov. = V_hac)
  w_dyn <- linearHypothesis(mod, c(paste0(g1, " = 0"), "lag_delta_u = 0"), vcov. = V_hac, test = "F")
  data.frame(
    modelo = name,
    n = nobs(mod),
    beta0_inmediato = unname(ct[g0, 1]),
    p_beta0 = unname(ct[g0, 4]),
    beta1_rezago_g = unname(ct[g1, 1]),
    p_beta1 = unname(ct[g1, 4]),
    phi_rezago_du = unname(ct["lag_delta_u", 1]),
    p_phi = unname(ct["lag_delta_u", 4]),
    efecto_acumulado = unname(dm_lr$Estimate),
    se_acumulado_hac = unname(dm_lr$SE),
    ic95_acum_inf = unname(dm_lr$`2.5 %`),
    ic95_acum_sup = unname(dm_lr$`97.5 %`),
    wald_dinamica_f = w_dyn$F[2],
    wald_dinamica_p = w_dyn$`Pr(>F)`[2],
    r2_adj = s$adj.r.squared,
    aic = AIC(mod),
    stringsAsFactors = FALSE
  )
}

m4_tbl <- bind_rows(
  extract_m4(m4_orig, "M4 (PIB original)", "g_pib", "lag_g_pib", df_dyn$t_idx),
  extract_m4(m4_desest, "M4_desest (PIB desest.)", "g_pib_desest", "lag_g_desest", df_dyn$t_idx)
)
write.csv(m4_tbl, "outputs/tables/modelo_dinamico_m4.csv", row.names = FALSE)

# Figura 5: Forest plot comparativo de sensibilidad de beta
plot_rob <- rob_tbl %>%
  filter(!grepl("^S4:", especificacion)) %>%
  mutate(especificacion = factor(especificacion, levels = rev(especificacion)))

fig5 <- ggplot(plot_rob, aes(x = estimacion, y = especificacion)) +
  geom_vline(xintercept = 0, linetype = "dashed", color = "firebrick") +
  geom_vline(xintercept = -0.107, linetype = "dotted", color = "gray40") +
  geom_errorbar(aes(xmin = ic95_hac_inf, xmax = ic95_hac_sup), orientation = "y", width = 0.25, color = "#1b4f72", linewidth = 0.7) +
  geom_point(color = "#1b4f72", size = 2.4) +
  labs(
    title = "Sensibilidad del coeficiente de Okun ante especificaciones y muestras",
    subtitle = "Estimación puntual e intervalo de confianza al 95% (HAC calendarizados, L=4)",
    x = "Coeficiente estimado (p.p. en cambio de desocupación por +1% en PIB)",
    y = NULL,
    caption = "Fuente: elaboración propia con datos de INDEC (2004T2–2023T4).\nLínea punteada: referencia agregada de Fleisman (2025) = -0,107."
  ) +
  theme_minimal(base_size = 9.8) +
  theme(plot.title = element_text(face = "bold"))

ggsave("outputs/figures/fig5_robustez_coeficientes.png", fig5, width = 8.8, height = 5.4, dpi = 300, bg = "white")
ggsave("outputs/figures/fig5_robustez_coeficientes.pdf", fig5, width = 8.8, height = 5.4, bg = "white")

cat("=== [07_robustness.R] Completado ===\n")

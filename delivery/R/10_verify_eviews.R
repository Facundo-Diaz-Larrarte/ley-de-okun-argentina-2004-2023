# 10_verify_eviews.R — Verificación cruzada numérica R vs. EViews 12
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
})

cat("=== [10_verify_eviews.R] Contrastando EViews 12 vs. R ===\n")

res <- readRDS("outputs/models/results_summary.rds")
ev  <- read.csv("eviews/eviews_resultados.csv", stringsAsFactors = FALSE)

mods <- res$modelos_principales
rob  <- res$robustez
flei <- res$replicacion_fleisman
m4   <- res$modelo_dinamico_m4

get_r_row <- function(ev_model) {
  if (ev_model == "M1_OLS") {
    r <- mods %>% filter(modelo == "M1", termino == "g_pib")
    return(data.frame(r_est = r$estimacion, r_se = r$se_ols, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "OLS"))
  }
  if (ev_model == "M2a_OLS") {
    r <- mods %>% filter(modelo == "M2a", termino == "g_pib")
    return(data.frame(r_est = r$estimacion, r_se = r$se_ols, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "OLS"))
  }
  if (ev_model == "M2b_White") {
    r <- mods %>% filter(modelo == "M2b", termino == "g_pib")
    return(data.frame(r_est = r$estimacion, r_se = r$se_hc1, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "White (HC1)"))
  }
  if (ev_model == "M2b_desest_OLS") {
    r <- mods %>% filter(modelo == "M2b_desest", termino == "g_pib_desest")
    return(data.frame(r_est = r$estimacion, r_se = r$se_ols, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "OLS"))
  }
  if (ev_model == "M2b_desest_White") {
    r <- mods %>% filter(modelo == "M2b_desest", termino == "g_pib_desest")
    return(data.frame(r_est = r$estimacion, r_se = r$se_hc1, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "White (HC1)"))
  }
  if (ev_model == "M3_pos_White") {
    r <- mods %>% filter(modelo == "M3", termino == "g_pos_desest")
    return(data.frame(r_est = r$estimacion, r_se = r$se_hc1, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "White (HC1)"))
  }
  if (ev_model == "M3_neg_White") {
    r <- mods %>% filter(modelo == "M3", termino == "g_neg_desest")
    return(data.frame(r_est = r$estimacion, r_se = r$se_hc1, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "White (HC1)"))
  }
  if (ev_model == "M4_desest_beta0") {
    r <- m4 %>% filter(modelo == "M4_desest (PIB desest.)")
    return(data.frame(r_est = r$beta0_inmediato, r_se = NA_real_, r_r2 = NA_real_, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "White (HC1)"))
  }
  if (ev_model == "S1c_sin_covid") {
    r <- rob %>% filter(especificacion == "S1c: PIB desest. sin 2020T2-T3")
    return(data.frame(r_est = r$estimacion, r_se = r$se_hc1, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "White (HC1)"))
  }
  if (ev_model == "S3b_post2016") {
    r <- rob %>% filter(especificacion == "S3b: Submuestra limpia 2016T3-2023T4 (PIB desest.)")
    return(data.frame(r_est = r$estimacion, r_se = r$se_hc1, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "White (HC1)"))
  }
  if (ev_model == "Replica_Fleisman") {
    r <- flei %>% filter(grepl("Replica Fleisman", especificacion))
    return(data.frame(r_est = r$estimacion, r_se = r$se_hc1, r_r2 = r$r2, r_r2_adj = r$r2_adj, r_n = r$n, tipo_ee = "White (HC1)"))
  }
  stop("Modelo desconocido: ", ev_model)
}

r_rows <- bind_rows(lapply(ev$modelo, get_r_row))
cmp <- bind_cols(ev, r_rows) %>%
  mutate(
    diff_est = abs(estimacion - r_est),
    diff_se = abs(se - r_se),
    diff_r2 = abs(r2 - r_r2),
    diff_n = abs(n - r_n)
  )

write.csv(cmp, "outputs/tables/comparacion_r_vs_eviews.csv", row.names = FALSE)

# Aserciones estrictas: todas las estimaciones puntuales, R2, N y EE (OLS y White) deben coincidir
stopifnot(all(cmp$diff_est < 1e-6))
stopifnot(all(cmp$diff_n == 0))
stopifnot(all(cmp$diff_r2 < 1e-6, na.rm = TRUE))
stopifnot(all(cmp$diff_se < 1e-5, na.rm = TRUE))

cat("Verificación estricta R vs EViews 12 SUPERADA:\n")
cat(sprintf("  Máx diff estimación puntual : %.3e\n", max(cmp$diff_est)))
cat(sprintf("  Máx diff N                  : %d\n", max(cmp$diff_n)))
cat(sprintf("  Máx diff R2                 : %.3e\n", max(cmp$diff_r2, na.rm = TRUE)))
cat(sprintf("  Máx diff EE (OLS / White)   : %.3e\n", max(cmp$diff_se, na.rm = TRUE)))
print(cmp %>% select(modelo, tipo_ee, estimacion, r_est, diff_est, se, r_se, diff_se, n, r_n))

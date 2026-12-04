# 04_stationarity.R — Análisis de estacionariedad (ADF/KPSS) y autocorrelación por segmentos contiguos
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
  library(urca)
  library(ggplot2)
  library(patchwork)
})

cat("=== [04_stationarity.R] Ejecutando pruebas ADF y KPSS ===\n")

df <- read.csv("data/processed/okun_argentina_trimestral.csv", stringsAsFactors = FALSE)
df_imp <- read.csv("data/processed/okun_argentina_imputado_fleisman.csv", stringsAsFactors = FALSE)

run_adf_kpss <- function(x, var_label, seg_label, adf_type = "drift", kpss_type = "mu", max_lags = 4L) {
  x <- x[!is.na(x)]
  n <- length(x)
  lags_use <- min(max_lags, floor((n - 1) / 3))
  adf_fit <- ur.df(x, type = adf_type, lags = lags_use, selectlags = "BIC")
  stat_name <- if (adf_type == "none") "tau1" else if (adf_type == "drift") "tau2" else "tau3"
  adf_stat <- unname(adf_fit@teststat[1, stat_name])
  adf_cv <- adf_fit@cval[stat_name, ]
  adf_lags <- ncol(adf_fit@testreg$coefficients) - ifelse(adf_type == "none", 1L, ifelse(adf_type == "drift", 2L, 3L))
  adf_concl <- ifelse(adf_stat < adf_cv["5pct"], "Rechaza raiz unitaria (5%)",
               ifelse(adf_stat < adf_cv["10pct"], "Rechaza raiz unitaria (10%)", "No rechaza raiz unitaria"))

  kpss_fit <- ur.kpss(x, type = kpss_type, lags = "short")
  kpss_stat <- unname(kpss_fit@teststat)
  kpss_cv5 <- unname(kpss_fit@cval[1, "5pct"])
  kpss_concl <- ifelse(kpss_stat > kpss_cv5, "Rechaza estacionariedad (5%)", "No rechaza estacionariedad (5%)")

  data.frame(
    variable = var_label,
    segmento = seg_label,
    n = n,
    adf_deterministico = adf_type,
    adf_rezagos_bic = adf_lags,
    adf_estadistico = adf_stat,
    adf_vc_1pct = unname(adf_cv["1pct"]),
    adf_vc_5pct = unname(adf_cv["5pct"]),
    adf_vc_10pct = unname(adf_cv["10pct"]),
    adf_conclusion = adf_concl,
    kpss_tipo = kpss_type,
    kpss_estadistico = kpss_stat,
    kpss_vc_5pct = kpss_cv5,
    kpss_conclusion = kpss_concl,
    stringsAsFactors = FALSE
  )
}

res_list <- list(
  # PIB continuo 2004T1-2023T4
  run_adf_kpss(log(df$pib_real), "ln(pib_real)", "2004T1-2023T4 (continuo)", "trend", "tau", 4L),
  run_adf_kpss(log(df$pib_desest), "ln(pib_desest)", "2004T1-2023T4 (continuo)", "trend", "tau", 4L),
  run_adf_kpss(df$g_pib, "g_pib", "2004T2-2023T4 (continuo)", "drift", "mu", 4L),
  run_adf_kpss(df$g_pib_desest, "g_pib_desest", "2004T2-2023T4 (continuo)", "drift", "mu", 4L),

  # Desempleo observado por segmentos contiguos (sin cruzar hueco 2015T4-2016T1)
  run_adf_kpss(df$desempleo[df$periodo <= "2015T3"], "desempleo", "Seg. A: 2004T1-2015T3", "drift", "mu", 4L),
  run_adf_kpss(df$desempleo[df$periodo >= "2016T2"], "desempleo", "Seg. B: 2016T2-2023T4", "drift", "mu", 4L),
  run_adf_kpss(df$delta_u[df$periodo <= "2015T3"], "delta_u", "Seg. A: 2004T2-2015T3", "none", "mu", 4L),
  run_adf_kpss(df$delta_u[df$periodo >= "2016T3"], "delta_u", "Seg. B: 2016T3-2023T4", "none", "mu", 4L),

  # Sensibilidad con serie imputada continua (Fleisman 4T MA)
  run_adf_kpss(df_imp$desempleo, "desempleo (imputado 4T)", "2004T1-2023T4 (imputado)", "drift", "mu", 4L),
  run_adf_kpss(df_imp$delta_u, "delta_u (imputado 4T)", "2004T2-2023T4 (imputado)", "none", "mu", 4L)
)

stat_tbl <- bind_rows(res_list)
write.csv(stat_tbl, "outputs/tables/estacionariedad_adf_kpss.csv", row.names = FALSE)

# Figura ACF/PACF por segmentos contiguos
make_acf_df <- function(x, titulo, type = "correlation") {
  x <- x[!is.na(x)]
  a <- acf(x, lag.max = 12, type = type, plot = FALSE)
  ci <- qnorm(0.975) / sqrt(length(x))
  idx <- if (type == "correlation") 2:length(a$lag) else 1:length(a$lag)
  data.frame(
    lag = as.integer(a$lag[idx]),
    val = as.numeric(a$acf[idx]),
    ci = ci,
    titulo = titulo
  )
}

acf_all <- bind_rows(
  make_acf_df(df$g_pib, "ACF: g_pib (2004T2-2023T4)", "correlation"),
  make_acf_df(df$g_pib_desest, "ACF: g_pib_desest (2004T2-2023T4)", "correlation"),
  make_acf_df(df$delta_u[df$periodo <= "2015T3"], "ACF: delta_u Seg. A (2004T2-2015T3)", "correlation"),
  make_acf_df(df$delta_u[df$periodo >= "2016T3"], "ACF: delta_u Seg. B (2016T3-2023T4)", "correlation")
)

p_acf <- ggplot(acf_all, aes(x = lag, y = val)) +
  geom_hline(yintercept = 0, color = "gray40") +
  geom_hline(aes(yintercept = ci), linetype = "dashed", color = "#1f618d") +
  geom_hline(aes(yintercept = -ci), linetype = "dashed", color = "#1f618d") +
  geom_segment(aes(xend = lag, yend = 0), color = "#2c3e50", linewidth = 0.7) +
  geom_point(color = "#2c3e50", size = 1.6) +
  facet_wrap(~titulo, ncol = 2) +
  scale_x_continuous(breaks = 1:12) +
  labs(
    title = "Función de autocorrelación (ACF) en diferencias trimestrales",
    subtitle = "Calculada respetando segmentos contiguos del calendario (sin cruzar hueco 2015T4–2016T2)",
    x = "Rezago (trimestres)", y = "Autocorrelación",
    caption = "Bandas punteadas: intervalo aproximado al 95% (+/- 1.96/sqrt(N)). Fuente: INDEC."
  ) +
  theme_minimal(base_size = 10)

ggsave("outputs/figures/fig_acf_pacf.png", p_acf, width = 8.5, height = 5.2, dpi = 300, bg = "white")
ggsave("outputs/figures/fig_acf_pacf.pdf", p_acf, width = 8.5, height = 5.2, bg = "white")

cat("=== [04_stationarity.R] Completado: estacionariedad_adf_kpss.csv y fig_acf_pacf ===\n")

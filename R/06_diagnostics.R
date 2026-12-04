# 06_diagnostics.R — Diagnósticos econométricos calendarizados y análisis de influencia
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
  library(lmtest)
  library(car)
  library(tseries)
  library(ggplot2)
  library(patchwork)
})

cat("=== [06_diagnostics.R] Ejecutando diagnósticos sobre modelos principales ===\n")

saved <- readRDS("outputs/models/modelos_principales.rds")
models_list <- saved$models
df_obs <- saved$df_obs

# Helper: Breusch-Godfrey calendarizado (con rezagos reales e_{t-1}..e_{t-p} alineados por t_idx)
bg_calendar <- function(mod, t_idx, order = 1L) {
  X <- model.matrix(mod)
  e <- as.numeric(residuals(mod))
  n <- length(e)
  t_max <- max(t_idx)

  # Mapear residuos al calendario completo 1..t_max
  e_cal <- rep(NA_real_, t_max)
  e_cal[t_idx] <- e

  # Construir matriz de rezagos reales
  lag_mat <- matrix(0, nrow = n, ncol = order)
  valid_all_lags <- rep(TRUE, n)
  for (l in seq_len(order)) {
    idx_lag <- t_idx - l
    ok <- idx_lag >= 1L & !is.na(e_cal[pmax(idx_lag, 1L)])
    lag_mat[ok, l] <- e_cal[idx_lag[ok]]
    valid_all_lags <- valid_all_lags & ok
  }
  colnames(lag_mat) <- paste0("e_lag", seq_len(order))

  # Variante 1: auxiliar con ceros en huecos (estilo Godfrey/Wooldridge sobre muestra completa N)
  aux_full <- lm(e ~ X - 1 + lag_mat)
  r2_full <- summary(aux_full)$r.squared
  lm_full <- n * r2_full
  p_full <- pchisq(lm_full, df = order, lower.tail = FALSE)

  # Variante 2: submuestra estrictamente con todos los rezagos contiguos disponibles
  n_strict <- sum(valid_all_lags)
  aux_strict <- lm(e[valid_all_lags] ~ X[valid_all_lags, , drop = FALSE] - 1 + lag_mat[valid_all_lags, , drop = FALSE])
  r2_strict <- summary(aux_strict)$r.squared
  lm_strict <- n_strict * r2_strict
  p_strict <- pchisq(lm_strict, df = order, lower.tail = FALSE)

  list(
    n_full = n, lm_full = lm_full, p_full = p_full,
    n_strict = n_strict, lm_strict = lm_strict, p_strict = p_strict
  )
}

target_models <- c("M1", "M2a", "M2b", "M2b_desest", "M3")
white_formulas <- list(
  M1 = ~ g_pib + I(g_pib^2),
  M2a = ~ g_pib + I(g_pib^2) + trim_f,
  M2b = ~ g_pib + I(g_pib^2) + trim_f + d_covid,
  M2b_desest = ~ g_pib_desest + I(g_pib_desest^2) + trim_f + d_covid,
  M3 = ~ g_pos_desest + I(g_pos_desest^2) + g_neg_desest + I(g_neg_desest^2) + trim_f + d_covid
)
diag_rows <- list()

for (nm in target_models) {
  mod <- models_list[[nm]]
  e <- residuals(mod)
  n <- nobs(mod)
  k <- length(coef(mod))

  bg1 <- bg_calendar(mod, df_obs$t_idx, order = 1L)
  bg4 <- bg_calendar(mod, df_obs$t_idx, order = 4L)
  bp <- bptest(mod)
  wt <- bptest(mod, varformula = white_formulas[[nm]], data = df_obs)
  jb <- jarque.bera.test(e)
  sw <- shapiro.test(e)
  rst <- resettest(mod, power = 2:3, type = "fitted")
  max_vif <- if (k > 2L) {
    v <- car::vif(mod)
    if (is.matrix(v)) max(v[, "GVIF^(1/(2*Df))"]^2) else max(v)
  } else {
    1.0
  }

  cd <- cooks.distance(mod)
  hatv <- hatvalues(mod)
  thr_cook <- 4 / n
  inf_idx <- which(cd > thr_cook)
  inf_periods <- paste(df_obs$periodo[inf_idx], collapse = ", ")

  diag_rows[[length(diag_rows) + 1L]] <- data.frame(
    modelo = nm,
    n = n,
    bg1_lm_full = bg1$lm_full, bg1_p_full = bg1$p_full,
    bg1_n_strict = bg1$n_strict, bg1_lm_strict = bg1$lm_strict, bg1_p_strict = bg1$p_strict,
    bg4_lm_full = bg4$lm_full, bg4_p_full = bg4$p_full,
    bg4_n_strict = bg4$n_strict, bg4_lm_strict = bg4$lm_strict, bg4_p_strict = bg4$p_strict,
    bp_stat = unname(bp$statistic), bp_p = unname(bp$p.value),
    white_stat = unname(wt$statistic), white_p = unname(wt$p.value),
    jb_stat = unname(jb$statistic), jb_p = unname(jb$p.value),
    sw_stat = unname(sw$statistic), sw_p = unname(sw$p.value),
    reset_f = unname(rst$statistic), reset_p = unname(rst$p.value),
    max_vif = max_vif,
    n_cook_gt_4n = length(inf_idx),
    max_cook_d = max(cd, na.rm = TRUE),
    periodos_influyentes_cook = inf_periods,
    max_hat = max(hatv),
    stringsAsFactors = FALSE
  )
}

diag_tbl <- bind_rows(diag_rows)
write.csv(diag_tbl, "outputs/tables/diagnosticos_modelos.csv", row.names = FALSE)

# Figura diagnóstica de residuos para M2b y M2b_desest
make_diag_plots <- function(mod, label) {
  d <- data.frame(
    periodo = df_obs$periodo,
    t_idx = df_obs$t_idx,
    fitted = fitted(mod),
    resid = residuals(mod),
    cook = cooks.distance(mod)
  )
  p1 <- ggplot(d, aes(x = fitted, y = resid)) +
    geom_hline(yintercept = 0, linetype = "dashed", color = "gray40") +
    geom_point(color = "#1b4f72", alpha = 0.8) +
    labs(title = paste0(label, ": Residuos vs. ajustados"), x = "Valores ajustados", y = "Residuos") +
    theme_minimal(base_size = 9.5)

  p2 <- ggplot(d, aes(sample = resid)) +
    stat_qq(color = "#1b4f72", alpha = 0.8) +
    stat_qq_line(color = "firebrick") +
    labs(title = paste0(label, ": Gráfico Q-Q normal"), x = "Cuantiles teóricos", y = "Cuantiles muestrales") +
    theme_minimal(base_size = 9.5)

  p3 <- ggplot(d, aes(x = t_idx, y = cook)) +
    geom_hline(yintercept = 4 / nrow(d), linetype = "dashed", color = "firebrick") +
    geom_col(fill = "#2c3e50", width = 0.6) +
    labs(title = paste0(label, ": Distancia de Cook"), x = "Índice temporal", y = "Cook's D") +
    theme_minimal(base_size = 9.5)

  # ACF de residuos en Segmento A y B por separado (calendar-safe)
  e_segA <- d$resid[d$periodo <= "2015T3"]
  aA <- acf(e_segA, lag.max = 8, plot = FALSE)
  ciA <- qnorm(0.975) / sqrt(length(e_segA))
  df_aA <- data.frame(lag = as.integer(aA$lag[-1]), val = as.numeric(aA$acf[-1]))
  p4 <- ggplot(df_aA, aes(x = lag, y = val)) +
    geom_hline(yintercept = 0, color = "gray40") +
    geom_hline(yintercept = c(-ciA, ciA), linetype = "dashed", color = "#1f618d") +
    geom_segment(aes(xend = lag, yend = 0), color = "#2c3e50", linewidth = 0.7) +
    geom_point(color = "#2c3e50", size = 1.5) +
    scale_x_continuous(breaks = 1:8) +
    labs(title = paste0(label, ": ACF residuos (Seg. A 2004T2–2015T3)"), x = "Rezago", y = "ACF") +
    theme_minimal(base_size = 9.5)

  (p1 + p2) / (p3 + p4)
}

fig_diag <- make_diag_plots(models_list[["M2b_desest"]], "M2b_desest")
ggsave("outputs/figures/fig_diagnosticos_residuos.png", fig_diag, width = 8.8, height = 6.0, dpi = 300, bg = "white")
ggsave("outputs/figures/fig_diagnosticos_residuos.pdf", fig_diag, width = 8.8, height = 6.0, bg = "white")

cat("=== [06_diagnostics.R] Completado ===\n")

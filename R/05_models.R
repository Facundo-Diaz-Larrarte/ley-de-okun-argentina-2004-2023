# 05_models.R — Estimación de modelos principales (M1, M2a, M2b, M2b_desest, M3) e inferencia HAC calendarizada
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
  library(lmtest)
  library(sandwich)
  library(car)
})

cat("=== [05_models.R] Estimando modelos principales y asimetría ===\n")

# Helper: Matriz de covarianzas Newey-West (kernel Bartlett) respetando distancia real de calendario
vcov_calendar_hac <- function(mod, t_idx, lag = 4L, adjust = TRUE) {
  X <- model.matrix(mod)
  e <- residuals(mod)
  n <- nrow(X)
  k <- ncol(X)
  if (length(t_idx) != n) stop("Longitud de t_idx no coincide con el modelo.")

  bread <- solve(crossprod(X)) * n
  U <- X * as.numeric(e) # n x k

  # Omega = (1/n) * sum_{|t_i - t_j| <= lag} w(|t_i - t_j|) * u_i u_j'
  Omega <- crossprod(U) / n
  if (lag > 0L) {
    for (i in seq_len(n - 1L)) {
      for (j in (i + 1L):n) {
        d <- abs(t_idx[j] - t_idx[i])
        if (d >= 1L && d <= lag) {
          w <- 1 - d / (lag + 1)
          cross_ij <- tcrossprod(U[i, ], U[j, ])
          Omega <- Omega + w * (cross_ij + t(cross_ij)) / n
        }
      }
    }
  }
  V <- (bread %*% Omega %*% bread) / n
  if (adjust) {
    V <- V * (n / (n - k))
  }
  dimnames(V) <- list(colnames(X), colnames(X))
  V
}

# Autoverificación de vcov_calendar_hac contra sandwich::NeweyWest en serie contigua
set.seed(2026)
tmp_df <- data.frame(t = 1:40, x = rnorm(40))
tmp_df$y <- 1 - 0.2 * tmp_df$x + arima.sim(model = list(ar = 0.4), n = 40)
tmp_mod <- lm(y ~ x, data = tmp_df)
diff_nw <- max(abs(vcov_calendar_hac(tmp_mod, tmp_df$t, lag = 4L, adjust = TRUE) -
                     NeweyWest(tmp_mod, lag = 4L, prewhite = FALSE, adjust = TRUE)))
if (diff_nw > 1e-10) {
  stop(sprintf("Fallo autoverificación vcov_calendar_hac: diff = %.3e", diff_nw))
}
cat(sprintf("Autoverificación vcov_calendar_hac vs sandwich::NeweyWest: diff máx = %.3e [OK]\n", diff_nw))

# Cargar datos observados
df <- read.csv("data/processed/okun_argentina_trimestral.csv", stringsAsFactors = FALSE)
df_obs <- df %>%
  filter(flag_valido) %>%
  mutate(
    trim_f = factor(trimestre, levels = 1:4, labels = c("T1", "T2", "T3", "T4")),
    d_contr_desest = ifelse(g_pib_desest < 0, 1L, 0L)
  )

cat(sprintf("Muestra común observada: N = %d (%s a %s, excluye 2015T4–2016T2)\n",
            nrow(df_obs), min(df_obs$periodo), max(df_obs$periodo)))

# Estimación MCO
m1 <- lm(delta_u ~ g_pib, data = df_obs)
m2a <- lm(delta_u ~ g_pib + trim_f, data = df_obs)
m2b <- lm(delta_u ~ g_pib + trim_f + d_covid, data = df_obs)
m2b_desest <- lm(delta_u ~ g_pib_desest + trim_f + d_covid, data = df_obs)
m3 <- lm(delta_u ~ g_pos_desest + g_neg_desest + trim_f + d_covid, data = df_obs)
m3_orig <- lm(delta_u ~ g_pos + g_neg + trim_f + d_covid, data = df_obs)
m3_jump <- lm(delta_u ~ g_pos_desest + g_neg_desest + d_contr_desest + trim_f + d_covid, data = df_obs)

models_list <- list(
  M1 = m1,
  M2a = m2a,
  M2b = m2b,
  M2b_desest = m2b_desest,
  M3 = m3,
  M3_orig = m3_orig,
  M3_jump = m3_jump
)

# Extracción uniforme de coeficientes, EE (OLS, HC3, HAC calendarizado), IC95% y métricas
extract_model_table <- function(mod, name, t_idx) {
  s <- summary(mod)
  V_ols <- vcov(mod)
  V_hc1 <- vcovHC(mod, type = "HC1")
  V_hac <- vcov_calendar_hac(mod, t_idx, lag = 4L, adjust = TRUE)

  ct_ols <- coeftest(mod, vcov. = V_ols)
  ct_hc1 <- coeftest(mod, vcov. = V_hc1)
  ct_hac <- coeftest(mod, vcov. = V_hac)

  df_res <- df.residual(mod)
  t_crit <- qt(0.975, df = df_res)

  est <- ct_ols[, 1]
  se_ols <- ct_ols[, 2]
  se_hc1 <- ct_hc1[, 2]
  se_hac <- ct_hac[, 2]

  p_unilat_neg_hac <- pt(ct_hac[, 3], df = df_res, lower.tail = TRUE)

  data.frame(
    modelo = name,
    termino = rownames(ct_ols),
    estimacion = unname(est),
    se_ols = unname(se_ols),
    p_ols = unname(ct_ols[, 4]),
    se_hc1 = unname(se_hc1),
    p_hc1 = unname(ct_hc1[, 4]),
    ic95_hc1_inf = unname(est - t_crit * se_hc1),
    ic95_hc1_sup = unname(est + t_crit * se_hc1),
    se_hac = unname(se_hac),
    p_hac = unname(ct_hac[, 4]),
    p_unilateral_neg_hac = unname(p_unilat_neg_hac),
    ic95_hac_inf = unname(est - t_crit * se_hac),
    ic95_hac_sup = unname(est + t_crit * se_hac),
    n = nobs(mod),
    r2 = s$r.squared,
    r2_adj = s$adj.r.squared,
    f_stat = unname(s$fstatistic[1]),
    aic = AIC(mod),
    bic = BIC(mod),
    stringsAsFactors = FALSE
  )
}

coef_tbl <- bind_rows(lapply(names(models_list), function(nm) {
  extract_model_table(models_list[[nm]], nm, df_obs$t_idx)
}))
write.csv(coef_tbl, "outputs/tables/modelos_principales.csv", row.names = FALSE)

# Pruebas de Wald de asimetría (H0: beta_pos = beta_neg)
wald_asym <- function(mod, name, lhs_var, rhs_var, t_idx) {
  hyp <- paste0(lhs_var, " = ", rhs_var)
  V_ols <- vcov(mod)
  V_hc1 <- vcovHC(mod, type = "HC1")
  V_hac <- vcov_calendar_hac(mod, t_idx, lag = 4L, adjust = TRUE)

  w_ols <- linearHypothesis(mod, hyp, vcov. = V_ols, test = "F")
  w_hc1 <- linearHypothesis(mod, hyp, vcov. = V_hc1, test = "F")
  w_hac <- linearHypothesis(mod, hyp, vcov. = V_hac, test = "F")

  b <- coef(mod)
  data.frame(
    modelo = name,
    beta_pos = unname(b[lhs_var]),
    beta_neg = unname(b[rhs_var]),
    diferencia_pos_menos_neg = unname(b[lhs_var] - b[rhs_var]),
    f_ols = w_ols$F[2], p_ols = w_ols$`Pr(>F)`[2],
    f_hc1 = w_hc1$F[2], p_hc1 = w_hc1$`Pr(>F)`[2],
    f_hac = w_hac$F[2], p_hac = w_hac$`Pr(>F)`[2],
    n = nobs(mod),
    stringsAsFactors = FALSE
  )
}

asym_tbl <- bind_rows(
  wald_asym(m3, "M3 (PIB desest.)", "g_pos_desest", "g_neg_desest", df_obs$t_idx),
  wald_asym(m3_orig, "M3_orig (PIB original)", "g_pos", "g_neg", df_obs$t_idx),
  wald_asym(m3_jump, "M3_jump (PIB desest. + salto)", "g_pos_desest", "g_neg_desest", df_obs$t_idx)
)
write.csv(asym_tbl, "outputs/tables/asimetria_m3_wald.csv", row.names = FALSE)

# Umbral de crecimiento compatible con delta_u = 0 (-alpha / beta)
calc_threshold <- function(mod, name, slope_var, t_idx) {
  b <- coef(mod)
  V_hac <- vcov_calendar_hac(mod, t_idx, lag = 4L, adjust = TRUE)
  dm <- deltaMethod(mod, paste0("-`(Intercept)` / `", slope_var, "`"), vcov. = V_hac)
  data.frame(
    modelo = name,
    intercepto = unname(b["(Intercept)"]),
    pendiente = unname(b[slope_var]),
    umbral_g_pct = unname(dm$Estimate),
    umbral_se_hac = unname(dm$SE),
    umbral_ic95_inf = unname(dm$`2.5 %`),
    umbral_ic95_sup = unname(dm$`97.5 %`),
    nota = ifelse(name == "M1", "Intercepto incondicional", "Intercepto condicionado a T1 (sin COVID)"),
    stringsAsFactors = FALSE
  )
}

thresh_tbl <- bind_rows(
  calc_threshold(m1, "M1", "g_pib", df_obs$t_idx),
  calc_threshold(m2a, "M2a", "g_pib", df_obs$t_idx),
  calc_threshold(m2b, "M2b", "g_pib", df_obs$t_idx),
  calc_threshold(m2b_desest, "M2b_desest", "g_pib_desest", df_obs$t_idx)
)
write.csv(thresh_tbl, "outputs/tables/umbrales_crecimiento.csv", row.names = FALSE)

saveRDS(
  list(models = models_list, df_obs = df_obs, vcov_calendar_hac = vcov_calendar_hac),
  file = "outputs/models/modelos_principales.rds"
)

cat("=== [05_models.R] Completado ===\n")

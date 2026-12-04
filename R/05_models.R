# 05_models.R — Estimación de modelos principales (M1, M2a, M2b, M2b_desest, M3) e inferencia OLS y White (HC1)
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
  library(lmtest)
  library(sandwich)
  library(car)
})

cat("=== [05_models.R] Estimando modelos principales y asimetría ===\n")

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

# Extracción uniforme de coeficientes, EE (OLS, HC1/White), IC95% y métricas
extract_model_table <- function(mod, name) {
  s <- summary(mod)
  V_ols <- vcov(mod)
  V_hc1 <- vcovHC(mod, type = "HC1")

  ct_ols <- coeftest(mod, vcov. = V_ols)
  ct_hc1 <- coeftest(mod, vcov. = V_hc1)

  df_res <- df.residual(mod)
  t_crit <- qt(0.975, df = df_res)

  est <- ct_ols[, 1]
  se_ols <- ct_ols[, 2]
  se_hc1 <- ct_hc1[, 2]

  p_unilat_neg_ols <- pt(ct_ols[, 3], df = df_res, lower.tail = TRUE)
  p_unilat_neg_hc1 <- pt(ct_hc1[, 3], df = df_res, lower.tail = TRUE)

  data.frame(
    modelo = name,
    termino = rownames(ct_ols),
    estimacion = unname(est),
    se_ols = unname(se_ols),
    p_ols = unname(ct_ols[, 4]),
    p_unilateral_neg_ols = unname(p_unilat_neg_ols),
    ic95_ols_inf = unname(est - t_crit * se_ols),
    ic95_ols_sup = unname(est + t_crit * se_ols),
    se_hc1 = unname(se_hc1),
    p_hc1 = unname(ct_hc1[, 4]),
    p_unilateral_neg_hc1 = unname(p_unilat_neg_hc1),
    ic95_hc1_inf = unname(est - t_crit * se_hc1),
    ic95_hc1_sup = unname(est + t_crit * se_hc1),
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
  extract_model_table(models_list[[nm]], nm)
}))
write.csv(coef_tbl, "outputs/tables/modelos_principales.csv", row.names = FALSE)

# Pruebas de Wald de asimetría (H0: beta_pos = beta_neg)
wald_asym <- function(mod, name, lhs_var, rhs_var) {
  hyp <- paste0(lhs_var, " = ", rhs_var)
  V_ols <- vcov(mod)
  V_hc1 <- vcovHC(mod, type = "HC1")

  w_ols <- linearHypothesis(mod, hyp, vcov. = V_ols, test = "F")
  w_hc1 <- linearHypothesis(mod, hyp, vcov. = V_hc1, test = "F")

  b <- coef(mod)
  data.frame(
    modelo = name,
    beta_pos = unname(b[lhs_var]),
    beta_neg = unname(b[rhs_var]),
    diferencia_pos_menos_neg = unname(b[lhs_var] - b[rhs_var]),
    f_ols = w_ols$F[2], p_ols = w_ols$`Pr(>F)`[2],
    f_hc1 = w_hc1$F[2], p_hc1 = w_hc1$`Pr(>F)`[2],
    n = nobs(mod),
    stringsAsFactors = FALSE
  )
}

asym_tbl <- bind_rows(
  wald_asym(m3, "M3 (PIB desest.)", "g_pos_desest", "g_neg_desest"),
  wald_asym(m3_orig, "M3_orig (PIB original)", "g_pos", "g_neg"),
  wald_asym(m3_jump, "M3_jump (PIB desest. + salto)", "g_pos_desest", "g_neg_desest")
)
write.csv(asym_tbl, "outputs/tables/asimetria_m3_wald.csv", row.names = FALSE)

# Umbral de crecimiento compatible con delta_u = 0 (-alpha / beta)
calc_threshold <- function(mod, name, slope_var) {
  b <- coef(mod)
  V_hc1 <- vcovHC(mod, type = "HC1")
  dm <- deltaMethod(mod, paste0("-`(Intercept)` / `", slope_var, "`"), vcov. = V_hc1)
  data.frame(
    modelo = name,
    intercepto = unname(b["(Intercept)"]),
    pendiente = unname(b[slope_var]),
    umbral_g_pct = unname(dm$Estimate),
    umbral_se_hc1 = unname(dm$SE),
    umbral_ic95_inf = unname(dm$`2.5 %`),
    umbral_ic95_sup = unname(dm$`97.5 %`),
    nota = ifelse(name == "M1", "Intercepto incondicional", "Intercepto condicionado a T1 (sin COVID)"),
    stringsAsFactors = FALSE
  )
}

thresh_tbl <- bind_rows(
  calc_threshold(m1, "M1", "g_pib"),
  calc_threshold(m2a, "M2a", "g_pib"),
  calc_threshold(m2b, "M2b", "g_pib"),
  calc_threshold(m2b_desest, "M2b_desest", "g_pib_desest")
)
write.csv(thresh_tbl, "outputs/tables/umbrales_crecimiento.csv", row.names = FALSE)

saveRDS(
  list(models = models_list, df_obs = df_obs),
  file = "outputs/models/modelos_principales.rds"
)

cat("=== [05_models.R] Completado ===\n")

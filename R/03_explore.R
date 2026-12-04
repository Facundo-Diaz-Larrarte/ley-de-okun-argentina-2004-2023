# 03_explore.R — Estadísticos descriptivos y visualizaciones exploratorias
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
  library(ggplot2)
  library(patchwork)
  library(scales)
})

cat("=== [03_explore.R] Generando descriptivos y figuras exploratorias ===\n")

df <- read.csv("data/processed/okun_argentina_trimestral.csv", stringsAsFactors = FALSE)
df_obs <- df %>% filter(flag_valido)

# 1. Tabla descriptiva (muestra completa observada, submuestras y por trimestre)
calc_stats <- function(x, var_name, grupo) {
  x <- x[!is.na(x)]
  data.frame(
    grupo = grupo,
    variable = var_name,
    n = length(x),
    media = mean(x),
    de = sd(x),
    min = min(x),
    q25 = unname(quantile(x, 0.25)),
    mediana = median(x),
    q75 = unname(quantile(x, 0.75)),
    max = max(x),
    stringsAsFactors = FALSE
  )
}

vars_desc <- c("pib_real", "pib_desest", "desempleo", "g_pib", "g_pib_desest", "delta_u")

desc_list <- list()
for (v in vars_desc) {
  desc_list[[length(desc_list) + 1]] <- calc_stats(df_obs[[v]], v, "Muestra observada (2004T2-2023T4)")
  desc_list[[length(desc_list) + 1]] <- calc_stats(df_obs[[v]][df_obs$periodo <= "2015T3"], v, "Pre-interrupcion (2004T2-2015T3)")
  desc_list[[length(desc_list) + 1]] <- calc_stats(df_obs[[v]][df_obs$periodo >= "2016T3"], v, "Post-reconstitucion (2016T3-2023T4)")
}

# Estacionalidad por trimestre
for (tr in 1:4) {
  sub <- df_obs %>% filter(trimestre == tr)
  for (v in c("g_pib", "g_pib_desest", "delta_u")) {
    desc_list[[length(desc_list) + 1]] <- calc_stats(sub[[v]], v, paste0("Trimestre ", tr))
  }
}

desc_df <- bind_rows(desc_list)
write.csv(desc_df, "outputs/tables/descriptivos.csv", row.names = FALSE)

# 2. Tema gráfico unificado
theme_okun <- theme_minimal(base_size = 10.5) +
  theme(
    plot.title = element_text(face = "bold", size = 11.5),
    plot.subtitle = element_text(size = 9.5, color = "gray30"),
    plot.caption = element_text(size = 8, color = "gray40", hjust = 0),
    panel.grid.minor = element_blank(),
    legend.position = "bottom",
    legend.title = element_blank()
  )

save_fig <- function(plot_obj, name, width = 8.5, height = 5.2) {
  ggsave(paste0("outputs/figures/", name, ".png"), plot_obj, width = width, height = height, dpi = 300, bg = "white")
  ggsave(paste0("outputs/figures/", name, ".pdf"), plot_obj, width = width, height = height, bg = "white")
}

# Coordenadas de sombreado
# Reserva INDEC 2007T2-2015T4: 2007.25 a 2015.75
# Hueco EPH 2015T4-2016T1: 2015.75 a 2016.25
# COVID 2020T2: 2020.25

# Figura 1: Series en niveles (PIB real y Desocupación)
df_pib_long <- df %>%
  select(anio_trim, `Serie original` = pib_real, `Desestacionalizada` = pib_desest) %>%
  pivot_longer(-anio_trim, names_to = "serie", values_to = "valor") %>%
  mutate(valor_miles = valor / 1000)

p1a <- ggplot() +
  annotate("rect", xmin = 2007.25, xmax = 2015.75, ymin = -Inf, ymax = Inf, fill = "grey85", alpha = 0.45) +
  annotate("rect", xmin = 2020.15, xmax = 2020.60, ymin = -Inf, ymax = Inf, fill = "firebrick", alpha = 0.15) +
  geom_line(data = df_pib_long, aes(x = anio_trim, y = valor_miles, color = serie, linetype = serie), linewidth = 0.75) +
  scale_color_manual(values = c("Desestacionalizada" = "#1b4f72", "Serie original" = "#7fb3d5")) +
  scale_linetype_manual(values = c("Desestacionalizada" = "solid", "Serie original" = "dashed")) +
  scale_x_continuous(breaks = seq(2004, 2024, by = 2)) +
  labs(
    title = "A. PIB real trimestral (precios de 2004)",
    x = NULL, y = "Miles de millones de ARS (2004)"
  ) +
  theme_okun

p1b <- ggplot(df, aes(x = anio_trim, y = desempleo)) +
  annotate("rect", xmin = 2007.25, xmax = 2015.75, ymin = -Inf, ymax = Inf, fill = "grey85", alpha = 0.45) +
  annotate("rect", xmin = 2015.70, xmax = 2016.20, ymin = -Inf, ymax = Inf, fill = "orange", alpha = 0.25) +
  annotate("rect", xmin = 2020.15, xmax = 2020.60, ymin = -Inf, ymax = Inf, fill = "firebrick", alpha = 0.15) +
  geom_vline(xintercept = 2006.5, linetype = "dotted", color = "gray35", linewidth = 0.5) +
  geom_line(color = "#922b21", linewidth = 0.85, na.rm = TRUE) +
  geom_point(color = "#922b21", size = 1.1, na.rm = TRUE) +
  annotate("text", x = 2011.5, y = 14.3, label = "Período con reserva INDEC\n(2007T2–2015T4)", size = 2.8, color = "gray25") +
  annotate("text", x = 2016.0, y = 12.2, label = "Hueco EPH\n(2015T4–2016T1)", size = 2.6, color = "darkorange4") +
  annotate("text", x = 2020.35, y = 14.3, label = "COVID-19\n(2020T2)", size = 2.6, color = "firebrick") +
  scale_x_continuous(breaks = seq(2004, 2024, by = 2)) +
  labs(
    title = "B. Tasa de desocupación abierta urbana (EPH)",
    x = "Año", y = "Porcentaje (%)",
    caption = "Fuente: elaboración propia con datos oficiales de INDEC (Cuentas Nacionales base 2004 y EPH Continua).\nLínea punteada: paso de 28 a 31 aglomerados urbanos (2006T3)."
  ) +
  theme_okun

fig1 <- p1a / p1b + plot_layout(heights = c(1, 1.05))
save_fig(fig1, "fig1_series_niveles", width = 8.5, height = 6.2)

# Figura 2: Variaciones trimestrales (g_pib, g_pib_desest y delta_u)
p2a <- ggplot(df %>% filter(!is.na(g_pib)), aes(x = anio_trim)) +
  geom_hline(yintercept = 0, color = "gray50", linewidth = 0.4) +
  geom_line(aes(y = g_pib, color = "Original (g_pib)"), linewidth = 0.55, alpha = 0.75) +
  geom_line(aes(y = g_pib_desest, color = "Desestacionalizado (g_pib_desest)"), linewidth = 0.8) +
  scale_color_manual(values = c("Desestacionalizado (g_pib_desest)" = "#1b4f72", "Original (g_pib)" = "#7fb3d5")) +
  scale_x_continuous(breaks = seq(2004, 2024, by = 2)) +
  labs(title = "A. Crecimiento trimestral del PIB real (%)", x = NULL, y = "Variación trimestral (%)") +
  theme_okun

p2b <- ggplot(df, aes(x = anio_trim, y = delta_u)) +
  geom_hline(yintercept = 0, color = "gray50", linewidth = 0.4) +
  annotate("rect", xmin = 2015.70, xmax = 2016.45, ymin = -Inf, ymax = Inf, fill = "orange", alpha = 0.2) +
  geom_line(color = "#922b21", linewidth = 0.75, na.rm = TRUE) +
  geom_point(data = df %>% filter(periodo %in% c("2020T2", "2020T3")), aes(x = anio_trim, y = delta_u), color = "firebrick", size = 2.2) +
  annotate("text", x = 2020.25, y = 2.95, label = "2020T2 (+2.7 p.p.)", size = 2.8, color = "firebrick") +
  annotate("text", x = 2020.6, y = -1.75, label = "2020T3 (-1.4 p.p.)", size = 2.8, color = "firebrick") +
  scale_x_continuous(breaks = seq(2004, 2024, by = 2)) +
  labs(
    title = "B. Variación trimestral de la tasa de desocupación (p.p.)",
    x = "Año", y = "Puntos porcentuales (p.p.)",
    caption = "Fuente: elaboración propia con datos de INDEC. Se omiten diferencias dependientes del hueco EPH (2015T4–2016T2)."
  ) +
  theme_okun

fig2 <- p2a / p2b + plot_layout(heights = c(1, 1.05))
save_fig(fig2, "fig2_diferencias_temporales", width = 8.5, height = 6.0)

# Figura 3: Dispersión de Okun (g_pib original y g_pib_desest vs delta_u)
p3a <- ggplot(df_obs, aes(x = g_pib, y = delta_u)) +
  geom_hline(yintercept = 0, linetype = "dotted", color = "gray60") +
  geom_vline(xintercept = 0, linetype = "dotted", color = "gray60") +
  geom_point(aes(color = factor(d_covid)), size = 2, alpha = 0.85) +
  geom_smooth(method = "lm", formula = y ~ x, se = TRUE, color = "#1b4f72", fill = "#aed6f1", linewidth = 0.8) +
  geom_smooth(data = df_obs %>% filter(d_covid == 0), method = "lm", formula = y ~ x, se = FALSE, color = "#117864", linetype = "dashed", linewidth = 0.8) +
  scale_color_manual(values = c("0" = "#2c3e50", "1" = "firebrick"), labels = c("Observación regular", "2020T2 (COVID-19)")) +
  labs(
    title = "A. PIB real original",
    subtitle = "Sólida: N=76; discontinua: sin 2020T2",
    x = "Crecimiento trimestral del PIB real original (%)",
    y = "Cambio en desocupación (p.p.)"
  ) +
  theme_okun

p3b <- ggplot(df_obs, aes(x = g_pib_desest, y = delta_u)) +
  geom_hline(yintercept = 0, linetype = "dotted", color = "gray60") +
  geom_vline(xintercept = 0, linetype = "dotted", color = "gray60") +
  geom_point(aes(color = factor(d_covid)), size = 2, alpha = 0.85) +
  geom_smooth(method = "lm", formula = y ~ x, se = TRUE, color = "#1b4f72", fill = "#aed6f1", linewidth = 0.8) +
  geom_smooth(data = df_obs %>% filter(d_covid == 0), method = "lm", formula = y ~ x, se = FALSE, color = "#117864", linetype = "dashed", linewidth = 0.8) +
  scale_color_manual(values = c("0" = "#2c3e50", "1" = "firebrick"), labels = c("Observación regular", "2020T2 (COVID-19)")) +
  labs(
    title = "B. PIB desestacionalizado",
    subtitle = "Aísla el ciclo de la estacionalidad",
    x = "Crecimiento trimestral del PIB desestacionalizado (%)",
    y = NULL
  ) +
  theme_okun

fig3 <- (p3a + p3b) + plot_layout(guides = "collect") +
  plot_annotation(
    caption = "Fuente: elaboración propia con datos de INDEC (2004T2–2023T4, N=76 observaciones válidas sin imputación).",
    theme = theme(plot.caption = element_text(size = 8, color = "gray40", hjust = 0))
  ) & theme(legend.position = "bottom")
save_fig(fig3, "fig3_dispersion_okun", width = 9.0, height = 4.6)

# Figura 4: Perfil estacional y asimetría cíclica
df_seas <- df_obs %>%
  group_by(trimestre) %>%
  summarise(
    g_pib_media = mean(g_pib),
    g_desest_media = mean(g_pib_desest),
    delta_u_media = mean(delta_u),
    .groups = "drop"
  ) %>%
  pivot_longer(-trimestre, names_to = "serie", values_to = "media") %>%
  mutate(serie = recode(serie,
    g_pib_media = "Crec. PIB original (%)",
    g_desest_media = "Crec. PIB desestacionalizado (%)",
    delta_u_media = "Cambio desocupación (p.p.)"
  ))

p4a <- ggplot(df_seas, aes(x = factor(paste0("T", trimestre)), y = media, fill = serie)) +
  geom_hline(yintercept = 0, color = "gray50") +
  geom_col(position = position_dodge(width = 0.75), width = 0.65) +
  scale_fill_manual(values = c("#1b4f72", "#5dade2", "#922b21")) +
  labs(
    title = "A. Promedio por trimestre calendario (estacionalidad)",
    x = "Trimestre", y = "Promedio muestral (% o p.p.)"
  ) +
  theme_okun

df_asym <- df_obs %>%
  mutate(regimen = ifelse(g_pib_desest >= 0, "Expansión (g_desest >= 0)", "Contracción (g_desest < 0)"))

p4b <- ggplot(df_asym, aes(x = g_pib_desest, y = delta_u, color = regimen)) +
  geom_hline(yintercept = 0, linetype = "dotted", color = "gray60") +
  geom_vline(xintercept = 0, linetype = "dotted", color = "gray60") +
  geom_point(size = 2, alpha = 0.8) +
  geom_smooth(method = "lm", formula = y ~ x, se = TRUE, alpha = 0.18, linewidth = 0.85) +
  scale_color_manual(values = c("Contracción (g_desest < 0)" = "#b03a2e", "Expansión (g_desest >= 0)" = "#1f618d")) +
  labs(
    title = "B. Pendientes por fase del ciclo (PIB desestacionalizado)",
    x = "Crecimiento PIB desestacionalizado (%)", y = "Cambio en desocupación (p.p.)"
  ) +
  theme_okun

fig4 <- p4a + p4b + plot_annotation(
  caption = "Fuente: elaboración propia con datos de INDEC (2004T2–2023T4, N=76).",
  theme = theme(plot.caption = element_text(size = 8, color = "gray40", hjust = 0))
)
save_fig(fig4, "fig4_estacionalidad_asimetria", width = 9.2, height = 4.6)

cat("=== [03_explore.R] Completado: descriptivos.csv y 4 figuras guardadas ===\n")

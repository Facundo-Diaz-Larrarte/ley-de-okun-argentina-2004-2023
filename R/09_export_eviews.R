# 09_export_eviews.R — Exportación de base limpia para EViews 12
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(dplyr)
  library(writexl)
})

cat("=== [09_export_eviews.R] Exportando datos para EViews 12 ===\n")

dir.create("eviews", recursive = TRUE, showWarnings = FALSE)

df_obs <- read.csv("data/processed/okun_argentina_trimestral.csv", stringsAsFactors = FALSE)
df_imp <- read.csv("data/processed/okun_argentina_imputado_fleisman.csv", stringsAsFactors = FALSE)

ev_df <- df_obs %>%
  transmute(
    obs = paste0(anio, "Q", trimestre),
    pib_real = pib_real,
    pib_desest = pib_desest,
    desempleo = desempleo,
    desempleo_imp = df_imp$desempleo,
    d_covid = d_covid,
    d_post16 = ifelse(periodo >= "2016T3", 1L, 0L),
    trimestre = trimestre,
    d_t2 = ifelse(trimestre == 2L, 1L, 0L),
    d_t3 = ifelse(trimestre == 3L, 1L, 0L),
    d_t4 = ifelse(trimestre == 4L, 1L, 0L)
  )

write.csv(ev_df, "eviews/okun_argentina_eviews.csv", row.names = FALSE, na = "NA", quote = FALSE)
write_xlsx(ev_df, "eviews/okun_argentina_eviews.xlsx")

cat("Exportado: eviews/okun_argentina_eviews.csv y .xlsx (filas:", nrow(ev_df), ")\n")

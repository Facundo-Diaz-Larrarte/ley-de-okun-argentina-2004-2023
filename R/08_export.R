# 08_export.R — Consolidación de resultados verificados para Quarto y reproducibilidad
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

suppressPackageStartupMessages({
  library(jsonlite)
  library(dplyr)
})

cat("=== [08_export.R] Consolidando resultados en results_summary.rds/.json ===\n")

res <- list(
  meta = list(
    fecha_ejecucion = format(Sys.time(), "%Y-%m-%d %H:%M:%S"),
    r_version = R.version.string,
    muestra_niveles = "2004T1–2023T4",
    muestra_diferencias = "2004T2–2023T4",
    n_niveles = 80L,
    n_observado_valido = 76L,
    n_imputado_fleisman = 79L,
    trimestres_excluidos_obs = c("2015T4", "2016T1", "2016T2")
  ),
  eph_overlap = read.csv("outputs/tables/audit_eph_overlap.csv", stringsAsFactors = FALSE),
  descriptivos = read.csv("outputs/tables/descriptivos.csv", stringsAsFactors = FALSE),
  estacionariedad = read.csv("outputs/tables/estacionariedad_adf_kpss.csv", stringsAsFactors = FALSE),
  modelos_principales = read.csv("outputs/tables/modelos_principales.csv", stringsAsFactors = FALSE),
  asimetria = read.csv("outputs/tables/asimetria_m3_wald.csv", stringsAsFactors = FALSE),
  umbrales = read.csv("outputs/tables/umbrales_crecimiento.csv", stringsAsFactors = FALSE),
  diagnosticos = read.csv("outputs/tables/diagnosticos_modelos.csv", stringsAsFactors = FALSE),
  robustez = read.csv("outputs/tables/robustez_sensibilidad.csv", stringsAsFactors = FALSE),
  replicacion_fleisman = read.csv("outputs/tables/replicacion_fleisman.csv", stringsAsFactors = FALSE),
  chow = read.csv("outputs/tables/quiebre_estructural_chow.csv", stringsAsFactors = FALSE),
  modelo_dinamico_m4 = read.csv("outputs/tables/modelo_dinamico_m4.csv", stringsAsFactors = FALSE)
)

saveRDS(res, "outputs/models/results_summary.rds")
write_json(res, "outputs/models/results_summary.json", pretty = TRUE, auto_unbox = TRUE)

cat("=== [08_export.R] Exportación completada ===\n")

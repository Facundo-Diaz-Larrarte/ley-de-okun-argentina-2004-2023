# run_all.R — Script maestro de reproducción completa (T00–T14)
# Ejecutar desde la raíz del proyecto: Rscript run_all.R

dir.create("outputs/logs", recursive = TRUE, showWarnings = FALSE)
log_con <- file("outputs/logs/run_all.log", open = "wt", encoding = "UTF-8")
sink(log_con, split = TRUE)

cat("=================================================================\n")
cat("Proyecto: Evaluación empírica de la Ley de Okun en Argentina\n")
cat("Inicio de ejecución:", format(Sys.time(), "%Y-%m-%d %H:%M:%S"), "\n")
cat("Directorio:", getwd(), "\n")
cat("=================================================================\n\n")

scripts <- c(
  "R/00_setup.R",
  "R/01_import.R",
  "R/02_clean.R",
  "R/03_explore.R",
  "R/04_stationarity.R",
  "R/05_models.R",
  "R/06_diagnostics.R",
  "R/07_robustness.R",
  "R/08_export.R"
)

for (sc in scripts) {
  cat("\n>>> Ejecutando:", sc, "<<<\n")
  source(sc, local = new.env(), encoding = "UTF-8")
}

cat("\n=================================================================\n")
cat("Ejecución completa finalizada sin errores:", format(Sys.time(), "%Y-%m-%d %H:%M:%S"), "\n")
cat("=================================================================\n")
sink()
close(log_con)

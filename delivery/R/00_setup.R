# 00_setup.R — Configuración de entorno y verificación de paquetes
# Proyecto: Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

options(repos = c(CRAN = "https://cloud.r-project.org"))
options(scipen = 999)

required_pkgs <- c(
  "readxl",
  "dplyr",
  "tidyr",
  "zoo",
  "ggplot2",
  "urca",
  "lmtest",
  "sandwich",
  "car",
  "tseries",
  "knitr",
  "kableExtra",
  "scales",
  "jsonlite",
  "broom",
  "patchwork"
)

cat("=== Verificación de paquetes R ===\n")
installed <- rownames(installed.packages())
missing_pkgs <- setdiff(required_pkgs, installed)

if (length(missing_pkgs) > 0) {
  cat("Instalando paquetes faltantes:", paste(missing_pkgs, collapse = ", "), "\n")
  install.packages(missing_pkgs, dependencies = TRUE, quiet = FALSE)
} else {
  cat("Todos los paquetes requeridos ya están instalados.\n")
}

for (pkg in required_pkgs) {
  ok <- requireNamespace(pkg, quietly = TRUE)
  if (!ok) {
    stop(paste0("Error crítico: no se pudo cargar el paquete '", pkg, "'."))
  }
  cat(sprintf("  [OK] %-12s %s\n", pkg, as.character(packageVersion(pkg))))
}

dir.create("outputs/logs", recursive = TRUE, showWarnings = FALSE)
sink("outputs/logs/sessionInfo.txt")
cat("Fecha de ejecución:", format(Sys.time(), "%Y-%m-%d %H:%M:%S %Z"), "\n\n")
print(sessionInfo())
sink()

cat("sessionInfo() guardado en outputs/logs/sessionInfo.txt\n")

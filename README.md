# Evaluación empírica de la Ley de Okun en Argentina (2004–2023)

Proyecto de investigación aplicada en Macroeconomía y Econometría ejecutado de manera reproducible con **R** y **Quarto**, replicando y adaptando la metodología agregada de Fleisman (2025) con apoyo diagnóstico de Magariños (2018).

## Estructura del repositorio

- `sources/`: documentos originales de 2024 (`original_work/`) y 7 PDFs bibliográficos (`bibliography/`), conservados sin modificación.
- `data/raw/`: archivos oficiales descargados de INDEC y Datos Abiertos (`sspm`) con su manifiesto SHA256 en `data/metadata/sources_manifest.csv`.
- `data/processed/`: series limpias (`okun_argentina_trimestral.csv` y sensibilidad `okun_argentina_imputado_fleisman.csv`).
- `data/metadata/`: diccionario de variables, auditoría trimestral (`2003T1–2023T4`) y matriz de recuperación del borrador 2024.
- `R/`: scripts numerados `00_setup.R` a `08_export.R`.
- `run_all.R`: script maestro que ejecuta todo el flujo de datos, modelos, diagnósticos y exportación.
- `outputs/`: figuras (`figures/`), tablas CSV (`tables/`), objetos consolidados (`models/results_summary.rds/.json`) y bitácoras (`logs/`).
- `report/`: fuentes Quarto (`informe.qmd`, `anexo.qmd`), bibliografía (`references.bib`), estilo (`apa.csl`) y PDFs renderizados.
- `delivery/`: paquete final de entrega con informe, anexo, CSV procesado, diccionario, manifiesto y reporte de QA.

## Requisitos e instrucciones de reproducción

1. Contar con **R** (`>= 4.6.2`), **Quarto** (`>= 1.11.9`) y una distribución LaTeX (`MiKTeX` / `TinyTeX` con `pdflatex`).
2. Ubicarse en la raíz del proyecto (`Plan_Okun/`) y ejecutar:

```powershell
Rscript run_all.R
quarto render report/informe.qmd
quarto render report/anexo.qmd
```

3. Verificar que `outputs/logs/run_all.log` finalice sin errores y que `report/informe.pdf` y `report/anexo.pdf` se generen correctamente.

## Reproducción en EViews 12 (opcional / equivalente)

En `eviews/` (y `delivery/eviews/`) se incluyen:
- `okun_argentina_2004_2023.wf1`: workfile de EViews 12 con todas las series, ecuaciones (`M1`–`M4`, asimetría, Chow `2016T3`, submuestras y réplica de Fleisman), pruebas diagnósticas y gráficos congelados.
- `okun_argentina.prg`: programa completo para regenerar el `.wf1` desde `okun_argentina_eviews.csv`.
- `okun_argentina_eviews.xlsx` y `comparacion_r_vs_eviews.csv`: planilla limpia y verificación numérica R vs. EViews 12.

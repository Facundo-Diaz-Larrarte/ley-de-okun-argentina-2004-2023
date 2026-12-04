# Reporte de Aseguramiento de Calidad (QA — Puerta G3)

Fecha: 2026-12-02  
Proyecto: **Evaluación empírica de la Ley de Okun en Argentina (2004–2023)**

## 1. Reejecución limpia desde fuentes inalteradas
- Se conservaron sin modificación los 9 PDFs en `sources/` y los 9 archivos oficiales descargados en `data/raw/`.
- Se eliminaron los artefactos generados (`data/processed/*`, `outputs/figures/*`, `outputs/models/*`, `report/*.pdf` y tablas CSV generadas por R) y se ejecutó de punta a punta:
  - `Rscript run_all.R` → código de salida `0`.
  - `quarto render report/informe.qmd` → código de salida `0` (`report/informe.pdf`, **9 páginas**).
  - `quarto render report/anexo.qmd` → código de salida `0` (`report/anexo.pdf`, **5 páginas**).

## 2. Verificación numérica, bibliográfica y visual
- **Autoverificación HAC calendarizado (`R/05_models.R`):** diferencia máxima frente a `sandwich::NeweyWest` en serie contigua = `2.776e-17`.
- **Validación de solapamiento EPH (`2016T2–2023T4`, n = 31):** discrepancia máxima entre CSV SSPM y `Cuadro 1.8` INDEC = `0.04207` p.p. (redondeo a 1 decimal).
- **Auditoría textual (`pdftotext`):** cero marcadores pendientes (`TODO`, `TBD`, `FIXME`, `=<`, `[?]`, `NaN`), citas APA 7 resueltas (incluyendo `Knotek, E. S., II. (2007)`), cero uso de `Ley de Okun en Argentina y Estudios Comparados.pdf`.
- **Inspección visual página por página:** realizadas sobre `outputs/logs/informe_page-1..9.png` mediante `pdftoppm`. Se corrigieron encabezados duplicados de tablas, desbordamiento de Tabla 1, recorte de subtítulo/leyenda en Figuras 1, 2 y 3, y doble operador `=<` en valores $p$.

## 3. Checklist final (`TASKS.md`)
- [x] Todas las afirmaciones cuantitativas provienen de archivos o salidas verificadas (`results_summary.rds`).
- [x] Muestras, unidades y fechas coinciden entre título, texto, tablas y código (`2004T1–2023T4`, $N = 76$ diferencias observadas).
- [x] Datos faltantes (`2015T4–2016T1`), cambios de cobertura (`28 -> 31` en `2006T3`), COVID-19 (`2020T2`) y período de reservas INDEC (`2007T2–2015T4`) están documentados.
- [x] Hipótesis respondidas sin confundir no rechazo con prueba de verdad.
- [x] Resultados desfavorables (asimetría n.s., quiebre Chow n.s., dinámica M4 n.s. al 5%) y limitaciones preservados.
- [x] Figuras legibles, con unidades, leyendas y fuente oficial.
- [x] Referencias cruzadas, bibliografía APA 7 y autoría correcta (Magariños en UNS; fechas verificadas).
- [x] PDF renderizado y revisado página por página (`informe.pdf` = 9 páginas, dentro del rango objetivo ~10 páginas).
- [x] Código ejecutado y salida regenerada; `README.md` documentado.
- [x] Anexos y paquete `delivery/` completos; sin placeholders ni cifras ilustrativas.

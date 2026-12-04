# Plan maestro | Ley de Okun en Argentina
Versión 1.0 · 2 de diciembre de 2026 · Plan de ejecución, no informe de resultados.

## 1. Mandato y alcance
Completar el trabajo de integración de Macroeconomía y Econometría iniciado en 2024 por Díaz Larrarte, Eandi y Reinoso. Entregar un informe académico de unas diez páginas en español, reproducible con R y Quarto. Estudiar Argentina, originalmente 2003–2023; adoptar provisionalmente 2004–2023 trimestral si la auditoría confirma cobertura. No ampliar a 2024–2026 sin aprobación. Replicar y adaptar el análisis agregado de Fleisman (2025), complementado por Magariños (2018). No se pretende producir una tesis ni un estudio causal. El VAR original solo se recuperará si lo exige la consigna o existe una razón econométrica clara. El formato prioritario es PDF; dashboard HTML de resultados opcional si efectivamente lo requiere la consigna.

## 2. Resultado académico esperado
Pregunta: ¿existe una asociación inversa estadísticamente significativa entre crecimiento del PIB real y cambios en la tasa de desocupación urbana argentina en el período elegido? ¿Difiere entre trimestres de crecimiento y contracción?
Objetivo general: estimar y evaluar la relación de Okun. Objetivos específicos: describir series y ciclo; estimar magnitud e incertidumbre; evaluar supuestos y robustez; contrastar asimetría; comparar con antecedentes compatibles. Hipótesis principal beta < 0; nula beta = 0 (para prueba unilateral formal, H0 beta >= 0). Hipótesis secundaria: igualdad de pendientes de crecimiento positivo y negativo. Robustez no equivale a exigir significancia en todas las variantes.

## 3. Ejecución por etapas y puertas de control
| Etapa | Actividades | Salida / condición de cierre |
|---|---|---|
| 0. Inicio | Leer CONTEXT, METHODOLOGY, BIBLIOGRAPHY, TASKS y AGENTS; verificar consigna, entorno R/Quarto y PDFs; registrar decisiones | Inventario, entorno, dudas pendientes |
| 1. Recuperación | Leer íntegramente borrador y tia 2; revisar anotaciones visuales; separar texto recuperable de afirmaciones sin evidencia | Diagnóstico, registro de devoluciones y matriz de recuperación |
| 2. Bibliografía | Extraer especificaciones, unidades, muestras, coeficientes, pruebas y páginas; conseguir referencias primarias faltantes | Matriz de antecedentes y archivo .bib verificados |
| 3. Datos | Descargar PIB y EPH oficiales; documentar fuentes, revisiones, cobertura y discontinuidades | Datos originales inalterados, inventario y auditoría |
| 4. Muestra | Comparar escenarios; decidir tratamiento de faltantes y estacionalidad antes de conocer resultados | Protocolo fechado y muestra aprobada |
| 5. Procesamiento | Construir calendario trimestral completo, unir series, validar unidades y transformar | CSV limpio, diccionario, registro de exclusiones y scripts |
| 6. Exploración | Graficar niveles y diferencias, descriptivos, dispersión, contexto histórico, ADF/KPSS pertinentes | Figuras y tabla descriptiva; decisión sobre dinámica |
| 7. Estimaciones | MCO base, estacional, COVID, asimetría; dinámico solo si justificado | Objetos, tabla de modelos con N y muestra, intervalos |
| 8. Validación | Diagnósticos, inferencia HAC, sensibilidad a faltantes/COVID/submuestra; comparar mismas observaciones | Reporte de diagnóstico y robustez, modelo principal defendible |
| 9. Discusión | Interpretar magnitudes, comparar estudios según unidades, explicar límites | Nota interpretativa basada en salidas reales |
| 10. Redacción | Escribir en Quarto, insertar figuras/tablas desde scripts; referencias APA 7 | Informe borrador completo, anexos |
| 11. QA y entrega | Reejecutar desde entorno limpio, revisar citas y cifras, renderizar, verificar páginas visualmente | PDF final, QMD, código, datos, README, registro de QA |

No saltar la auditoría de datos. Si una puerta no se supera, documentar el problema y resolverlo o presentar una alternativa defendible. No declarar completado un trabajo no ejecutado.

## 4. Estructura del informe (10 páginas orientativas)
| Sección | Páginas |
|---|---:|
| Portada | 1 |
| Resumen (120–180 palabras), introducción, objetivos | 1 |
| Marco macroeconómico | 1 |
| Antecedentes empíricos | 1 |
| Datos y metodología | 1 |
| Descriptivos y gráficos | 1 |
| Resultados econométricos | 1.5 |
| Diagnósticos y sensibilidad | 1 |
| Discusión y conclusiones | 1 |
| Referencias | 0.5 |
| Total | 10 |
Ajustar si la consigna excluye portada, referencias o anexos. No comprimir a costa de legibilidad. En marco teórico explicar demanda de trabajo, productividad, horas, participación, informalidad y regularidad empírica; no desarrollar todas las teorías del desempleo si no aportan. En resultados distinguir correlación de causalidad; una estimación no significativa también es un resultado válido.

## 5. Entregables finales
- Informe PDF listo para entregar; fuente Quarto (.qmd) y bibliografía .bib.
- Datos originales con URL y fecha de descarga, datos procesados CSV, diccionario y muestra por modelo.
- Scripts R numerados, script maestro y registro de versiones/paquetes (renv si disponible).
- Figuras y tablas regenerables, anexo econométrico, registro de decisiones y QA.
- README con instrucciones exactas de reproducción. HTML/dashboard solo como complemento si se solicita; no sustituye PDF de diez páginas.

## 6. Estructura de trabajo
```text
okun/
  AGENTS.md  MASTER_PLAN.md  CONTEXT.md  METHODOLOGY.md  BIBLIOGRAPHY.md  TASKS.md
  README.md  decisions.md  progress.md
  sources/{original_work,bibliography}/
  data/{raw,processed,metadata}/
  R/{00_setup,01_import,02_clean,03_explore,04_stationarity,05_models,06_diagnostics,07_robustness,08_export}.R
  run_all.R
  outputs/{figures,tables,logs,models}/
  report/{informe.qmd,references.bib,anexo.qmd}/
  delivery/
```
Mantener rutas relativas. Evitar dependencias innecesarias. Usar un entorno con R y Quarto realmente disponibles; si no, preparar código y ejecutar en RStudio/Codex local. No presentar resultados de código no ejecutado.

## 7. Prioridades
Imprescindible: datos, MCO base y estacional, controles justificados, diagnósticos, robustez esencial, discusión, PDF. Recomendado: asimetría. Opcional: modelo dinámico, prueba formal de quiebre, dashboard. Fuera de alcance por defecto: desagregación sectorial, VAR/VECM, filtros de brechas, causalidad estructural, pronóstico.

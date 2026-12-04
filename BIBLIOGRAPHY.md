# Bibliografía y trazabilidad
## Fuentes adjuntas prioritarias
| Fuente | Ubicación inicial a revisar | Uso |
|---|---|---|
| Fleisman, J. T. (2025). Crecimiento y desempleo en Argentina: un análisis sectorial de la Ley de Okun (2005–2021). Tesis de maestría, Universidad Torcuato Di Tella. | pp. impresas 8–12, 17–19, anexos | Réplica agregada, datos, dummies y asimetría |
| Magariños, N. A. (2018). Un análisis conceptual y empírico de la Ley de Okun para Argentina. Trabajo de grado, Universidad Nacional del Sur. | pp. 27–38, 39–46, 52 | MCO, primeras diferencias, interpretación, diagnósticos |
| Zanin, L. (2019, manuscrito fechado 8 de noviembre). On the estimation of Okun’s coefficient in some countries in Latin America: a comparison between OLS and GME estimators. | pp. 1–3 y resultados | MCO anual y comparación internacional; verificar versión publicada |
| Fernández, R. A., y Simes, H. Cumplimiento de la Ley de Okun en la ciudad de Posadas utilizando modelos estáticos. | introducción, metodología y resultados | Antecedente regional y asimetría; verificar año editorial, no inferirlo del nombre del archivo |
| Gulli, I. Ley de Okun y Descomposición de las Fluctuaciones Económicas. | resumen, metodología y resultados | Argentina 1974–2002, ECM y coeficiente reportado de magnitud 0.19; verificar año y convención de signo |
| Porras Arena, M. S. Estudios sobre la Ley de Okun: nueva evidencia. Tesis doctoral, Universidad de Valladolid. | capítulos 1 y 3 | Formulaciones, heterogeneidad y evidencia regional; verificar fecha |
| Ley de Okun en Argentina y Estudios Comparados.pdf | referencias y tabla comparativa | Guía secundaria; verificar cada afirmación en fuente primaria. No citar como paper arbitrado sin comprobar autoría y publicación |

Fleisman: https://repositorio.utdt.edu/handle/20.500.13098/13557 (consta en el PDF). Los demás metadatos pendientes se deben completar desde portadas y repositorios oficiales.

## Referencias a localizar y verificar
- Okun, A. M. (1962). Potential GNP: Its Measurement and Significance. Proceedings of the Business and Economic Statistics Section, American Statistical Association, 98–104. Fuente primaria.
- Ball, L., Leigh, D., & Loungani, P. (2017). Okun’s Law: Fit at 50? Journal of Money, Credit and Banking. DOI candidato: 10.1111/jmcb.12420. Verificar metadatos y versión FMI.
- Knotek, E. S., II (2007). How Useful Is Okun’s Law? Federal Reserve Bank of Kansas City, Economic Review. Verificar volumen y páginas.
- Wooldridge, J. M., Introducción a la econometría: un enfoque moderno, o Gujarati y Porter, Econometría. Utilizar edición realmente consultada, identificar capítulos y páginas; Enders solo si se requiere dinámica.
- INDEC: metodología de EPH, documentación de comparabilidad y cobertura, metodología de Cuentas Nacionales base 2004, publicaciones de mercado laboral y PIB utilizadas. Registrar URL, fecha, edición y notas.
- Referencias del borrador a Castillero Ortiz y Páez Cortés: recuperar solo si aportan algo específico; no citar de segunda mano como si se hubieran leído.

## Matriz que debe completar el ejecutor
Crear `outputs/tables/matriz_bibliografica.csv` con: id, autor, año, título, tipo de publicación, enlace/DOI, país, muestra, frecuencia, definición de variables y escala, especificación, método, coeficiente y signo, IC/p si disponibles, controles, limitaciones, página exacta y uso. No rellenar campos ausentes por analogía. Priorizar 6–10 referencias realmente utilizadas; no inflar bibliografía. Extraer ecuaciones y resultados relevantes de PDFs completos, incluyendo imágenes/tablas. Generar `report/references.bib` con metadatos comprobados, citar con APA 7 y cruzar referencias del texto. Citar adaptaciones metodológicas explícitamente y escribir texto original, sin copiar prosa ajena.

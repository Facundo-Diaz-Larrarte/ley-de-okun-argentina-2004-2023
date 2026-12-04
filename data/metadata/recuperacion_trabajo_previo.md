# Diagnóstico y recuperación del trabajo previo (T01)

Fuentes auditadas (inalteradas en `sources/original_work/`):
1. `DIAZ_LARRARTE_FACUNDO_JOAQUIN_Doc43475555_ActividadDevolucion_DIAZ_LARRARTE_FACUNDO_JOAQUIN__Rev_MG_04-11-2024_15_05_23_PM.pdf` (5 páginas, 18 anotaciones ocultas de revisión `MG`, fecha 04-11-2024).
2. `tia 2.pdf` (4 páginas, salidas parciales de EViews sin proyecto base).

## Hallazgos clave de la auditoría
- **Anotaciones de revisión (`MG`):** Se recuperaron 18 comentarios (15 resaltados con texto y 3 notas adhesivas) que solicitaban: (i) iniciar contextualizando la relevancia de observar producto y empleo, (ii) corregir redacción y notación de la ecuación de Okun, (iii) respaldar afirmaciones sobre informalidad argentina con informes oficiales, (iv) respetar formato de citas textuales APA (autor, año y página), (v) trasladar antecedentes comparados al inicio del texto, (vi) corregir la etiqueta `"Biografía"` a `"Bibliografía"` y completar referencias.
- **Errores conceptuales y de atribución en el borrador 2024:**
  - En p. 2, define incorrectamente el parámetro $\theta$ como *"proporción de crecimiento en t, que supera a aquel que mantiene el nivel de desempleo constante"* en lugar de la sensibilidad del desempleo ante brechas de crecimiento.
  - En p. 3, anuncia un modelo VAR sin especificar variables, transformaciones, rezagos ni muestra.
  - En p. 4, justifica una dummy en 2020T2 de forma informal (*"fierazo!!!"*) señalando que sin ella los tests no resultaban viables, práctica metodológicamente inadecuada si no se fundamenta económicamente y estadísticamente antes de estimar.
  - En p. 5, atribuye la tesis de Magariños a la Universidad de Zaragoza (es **Universidad Nacional del Sur**) y lista dos referencias no leídas (`Castillero Ortiz` y `Páez Cortés`).
- **Inconsistencias críticas en `tia 2.pdf`:**
  - P. 1 muestra correlogramas simples de niveles/tasas de las variables, no diagnósticos residuales de un modelo estimado.
  - P. 2 muestra un test Jarque–Bera de un VAR con muestra `2018Q2–2023Q4` (`N = 23`) tras agregar una variable `ficticia1` ad hoc.
  - P. 3 muestra tests LM de autocorrelación y heterocedasticidad conjunta de un VAR con muestra `2004Q1–2024Q2` (`N = 76`). **Son muestras incompatibles entre sí** y no permiten reconstruir la especificación.
  - Pp. 2–4 incurren en la falacia de afirmar que no rechazar $H_0$ ($p > 0.05$) *"demuestra"* normalidad, ausencia de autocorrelación y *"eficiencia garantizada"* de los estimadores.
- **Documento descartado (`Ley de Okun en Argentina y Estudios Comparados.pdf`):** Verificado como síntesis secundaria generada por IA (sin autoría ni arbitraje, con etiquetas `[cite:]` residuales, error algebraico sobre el intercepto $\alpha$, citas cruzadas erróneas y un CV usado como paper). **Excluido como fuente citable.**

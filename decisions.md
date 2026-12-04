# Registro de decisiones metodológicas (`decisions.md`)

Proyecto: **Evaluación empírica de la Ley de Okun en Argentina (2004–2023)**

---

## D01 — Enfoque econométrico principal (2026-12-02)
- **Decisión:** Adoptar regresión por Mínimos Cuadrados Ordinarios (MCO) en primeras diferencias con controles estacionales trimestrales como enfoque principal, replicando y adaptando la metodología agregada de Fleisman (2025) con apoyo de Magariños (2018), en lugar de reconstruir el VAR no documentado del borrador 2024.
- **Motivo:** El borrador de 2024 y `tia 2.pdf` no permiten reconstruir rezagos, transformaciones ni muestras consistentes del VAR (mezclan `N=23` de 2018T2–2023T4 con `N=76` de 2004T1–2024T2); además, `MASTER_PLAN.md` y `METHODOLOGY.md` priorizan MCO agregado parsimonioso.
- **Fuente:** `MASTER_PLAN.md` §1, `CONTEXT.md`, `PMT_2025_Fleisman.pdf` (pp. 8–12).
- **Alternativas:** Reestimar un VAR bivariado completo (fuera de alcance por defecto salvo exigencia explícita de consigna) o modelos de brechas con filtro HP (sensibles al parámetro de suavizamiento).
- **Impacto:** Mayor transparencia, trazabilidad y comparabilidad directa con la literatura empírica argentina y latinoamericana.

## D02 — Pregunta de investigación, hipótesis y alcance (2026-12-02 · T03)
- **Decisión:** Fijar como pregunta principal si existe una asociación inversa estadísticamente significativa entre el crecimiento trimestral del PIB real ($\Delta Y_t / Y_{t-1}$) y la variación trimestral de la tasa de desocupación urbana argentina ($\Delta u_t$) en 2004–2023, y como pregunta secundaria si la pendiente difiere entre trimestres de expansión y de contracción.
- **Hipótesis:**
  - Principal: $H_0: \beta = 0$ frente a $H_1: \beta \neq 0$ (prueba bilateral estándar con signo esperado $\beta < 0$), reportando también el valor $p$ unilateral preespecificado ($H_0: \beta \geq 0$ vs. $H_1: \beta < 0$).
  - Asimetría: $H_0: \beta_{\text{pos}} = \beta_{\text{neg}}$ frente a $H_1: \beta_{\text{pos}} \neq \beta_{\text{neg}}$ mediante prueba de Wald robusta.
- **Motivo:** Alineación estricta con `MASTER_PLAN.md` §2 y `METHODOLOGY.md` §5.
- **Impacto:** Fija el criterio inferencial antes de observar cualquier estimación empírica.

## D03 — Descarte de documento secundario no arbitrado (2026-12-02 · T02)
- **Decisión:** Excluir `Ley de Okun en Argentina y Estudios Comparados.pdf` como fuente bibliográfica citable en el informe final.
- **Motivo:** Auditoría forense confirmó que es una síntesis secundaria generada por IA sin autoría, fecha ni arbitraje, con etiquetas `[cite:]` sin limpiar, errores conceptuales (confunde el intercepto $\alpha$ con la tasa de crecimiento normal $-\alpha/\beta$), citas cruzadas erróneas y un currículum vitae (`CV_AndresSalles.pdf`) citado como estudio empírico.
- **Alternativas:** Verificar cada estudio relevante en su fuente primaria adjunta (Fleisman, 2025; Magariños, 2018; Zanin, 2019/2021; Gulli, s.f.; Fernández y Simes, s.f.; Porras-Arena y Martín-Román, 2023).
- **Impacto:** Garantiza integridad académica y trazabilidad bibliográfica.

## D04 — Correcciones editoriales y cronológicas en antecedentes (2026-12-02 · T02)
- **Decisión:**
  1. Citar a Magariños (2018) como trabajo de grado de la **Universidad Nacional del Sur** (corrigiendo la atribución errónea a Universidad de Zaragoza del borrador 2024).
  2. No inferir años desde nombres de archivo: citar a Fernández y Simes (`s.f. [ca. 2007]`, sin año en el PDF; creado en marzo de 2007, no 2021) y a Gulli (`s.f. [ca. 2005]`, creado en septiembre de 2005) según sus metadatos reales.
  3. Citar a Zanin como versión de manuscrito consultado (`2019`, publicada en *Empirical Economics*, 2021, DOI `10.1007/s00181-019-01798-y`) y a Porras-Arena y Martín-Román (2023) por su capítulo de *Handbook* / artículos verificados en `TESIS-2274-240219.pdf`, advirtiendo que los coeficientes nacionales del capítulo 3 (ILR 2023) no figuran en el PDF por redacción editorial.
- **Motivo:** Regla de `BIBLIOGRAPHY.md` y `AGENTS.md` de no inventar fechas ni atribuir resultados no verificados.
- **Impacto:** Bibliografía exacta en formato APA 7.

## D05 — Puerta G1: Protocolo de muestra, faltantes, estacionalidad y COVID-19 (2026-12-02 · T05–T06)
*Decisión fijada ANTES de ejecutar cualquier estimación econométrica.*
- **Muestra principal:** `2004T1–2023T4` (80 niveles trimestrales; `2004T2–2023T4` = 79 diferencias candidatas). Se excluye 2003 porque el PIB base 2004 inicia en `2004T1` y la EPH Continua inicia en `2003T3`; no se extiende a `2024–2026` conforme al alcance de `MASTER_PLAN.md`.
- **Fuente EPH y validación de empalme:** Se utiliza la serie trimestral oficial `sspm_indec_eph_continua_2003_2026.csv` (`42.3_EPH_PUNTUATAL_0_M_30`, multiplicada por 100 a escala 0–100 p.p.), tras verificar coincidencia exacta al primer decimal en los 31 trimestres de solapamiento `2016T2–2023T4` con `Cuadro 1.8` de `indec_eph_cuadros_2016_2026.xls` (discrepancia máxima `0.042` p.p., atribuible exclusivamente al redondeo a un decimal del cuadro publicado).
- **Política de faltantes (sin imputación en muestra principal):**
  - La auditoría oficial confirma que `2015T3` (`5.9%`) figura publicado y que los trimestres ausentes son `2015T4` y `2016T1`. En consecuencia, la muestra observada principal excluye `2015T4`, `2016T1` y la primera diferencia `2016T2` (dependiente de `2016T1`), resultando en **$N = 76$** diferencias válidas sin unir trimestres no consecutivos.
  - **Sensibilidades preespecificadas:** (a) excluir también `2015T3` (`N = 75`, alineado con el recorte declarado por Fleisman, 2025); (b) replicar la imputación de Fleisman (media móvil recursiva de los últimos 4 trimestres sobre `2015T3–2016T1`, `N = 79`); (c) submuestra limpia `2016T3–2023T4` (`N = 30`, sin huecos ni reservas 2007–2015); (d) submuestra de cobertura homogénea de 31 aglomerados desde `2006T4` (tras el paso de 28 a 31 aglomerados en `2006T3`).
- **Estacionalidad y asimetría:**
  - `M1`, `M2a` y `M2b` utilizan crecimiento trimestral del PIB real original (`g_pib`) con dummies trimestrales (`factor(trimestre)`, base T1) para replicar y adaptar a Fleisman (2025).
  - `M3` (asimetría) utiliza como especificación principal el crecimiento del **PIB desestacionalizado** (`g_pib_desest`, `g_pos_desest`, `g_neg_desest`) más dummies trimestrales (por la estacionalidad de $u_t$) y `d_covid`, emparejado con `M2b_desest` sobre las mismas 76 observaciones; se reporta `M3_orig` como sensibilidad advirtiendo el sesgo estacional en el signo de `g_pib`.
- **Control COVID-19:** Pulso `d_covid = 1` en `2020T2` (justificado ex ante por el ASPO, Decreto 297/2020, y las distorsiones operativas documentadas en `EPH_consideraciones_metodologicas_2t20.pdf`), más sensibilidad excluyendo `2020T2` y `2020T2–2020T3`.
- **Motivo:** Cumplir estrictamente `METHODOLOGY.md` §§2–4 y evitar decisiones guiadas por p-valores.
- **Impacto:** Puerta G1 superada; habilita T07–T14.

## D06 — Puerta G2: Selección de modelo principal, inferencia HC1/HAC y exclusión de dinámica M4 (2026-12-02 · T11–T14)
- **Inferencia heterocedástica con dummy de impulso:** En modelos que incluyen `d_covid` (1 en `2020T2`, 0 en el resto), el apalancamiento de esa observación es $h_{62} = 1$, por lo que la corrección `HC3` ($1/(1-h_i)^2$) resulta indeterminada. Se adopta `HC1` (equivalente al `robust` estándar de Stata empleado por Fleisman, 2025) junto con nuestra matriz **HAC Newey–West calendarizada ($L=4$)**, que respeta la distancia real en el calendario sin unir trimestres adyacentes al hueco `2015T4–2016T2`.
- **Modelo principal defendible:** Se selecciona **`M2b_desest`** (`delta_u ~ g_pib_desest + trim_f + d_covid`, $N=76$) como especificación principal por su superioridad diagnóstica y parsimonia ($R^2_{\text{adj}} = 0.6464$, $\hat{\beta} = -0.1085$, $\text{EE}_{\text{HAC}} = 0.0185$, $p < 0.0001$, VIF máx $= 1.63$, sin rechazo en Breusch–Godfrey rezagos 1 y 4, Breusch–Pagan, Jarque–Bera ni RESET, y solo una observación con $D_{\text{Cook}} > 4/N$), acompañado de **`M2b`** (`g_pib` original + `trim_f` + `d_covid`, $\hat{\beta} = -0.0604$) y **`M2a`** (réplica adaptada de Fleisman, $\hat{\beta} = -0.0941$) como puentes directos hacia la literatura.
- **Asimetría (`M3`) y dinámica (`M4`):** En `M3` (PIB desestacionalizado), la prueba de Wald robusta no rechaza igualdad de pendientes ($H_0: \beta_{\text{pos}} = \beta_{\text{neg}}$, $p_{\text{OLS}} = 0.832$). En `M4` (rezagos estrictamente calendarizados, $N=74$), los términos dinámicos (`lag_g` y `lag_delta_u`) no resultan conjuntamente significativos al 5% ($p_{\text{Wald}} = 0.0925$ en `M4_desest`) y los modelos estáticos `M2b`/`M2b_desest` no presentan autocorrelación residual en BG(1) ni BG(4); por ello, se mantiene la especificación estática como principal y se reporta `M4` como sensibilidad.
- **Motivo:** Criterio econométrico estricto de `METHODOLOGY.md` §§5–6 (diagnósticos, parsimonia, sin *p-hacking*).
- **Impacto:** Puerta G2 superada; habilita redacción (T15–T17).



## D07 — Contraste con programa oficial TIA II (211) UNRC (2026-12-02)
- **Decisión:** Actualizar la portada y metadatos de `report/informe.qmd` y `report/anexo.qmd` conforme al programa oficial de *Taller de Integración y Alfabetización Académica II (211)* (UNRC, Facultad de Ciencias Económicas, Departamento de Economía, Licenciatura en Economía Plan 2021, año 2024), incorporando filiación institucional completa, equipo docente verificado (*Mter. Jorge Luis Hernández*, *Mter. Ana María Vianco*, *Esp. Marianela Gómez* y *Mter. Favio Nicolás D'ercole*), género *ponencia*, palabras clave y códigos JEL.
- **Verificación de alcance:** El programa exige una ponencia escrita y su presentación oral integrando Macroeconomía II y Econometría I–II (modelo económico, modelo econométrico, evaluación estadística, evaluación económica e interpretación). **No exige** modelo VAR ni dashboard HTML, confirmando que el enfoque parsimonioso MCO adoptado cumple íntegramente con la consigna curricular.
- **Fuente:** `D:\Descargas\202612021026560ka3geh4c0.pdf` (pp. 1–6).
- **Impacto:** Portada, filiación y formato de ponencia 100% alineados con el programa oficial.
- **Actualización editorial:** Se depuró el Resumen, la Introducción y la notación de `report/informe.qmd` para darle tono puro de ponencia académica (eliminando referencias al borrador 2024 y nombres de variables de código), manteniendo la auditoría documental exclusivamente en `report/anexo.qmd`.

## D08 — Réplica completa y workfile verificado en EViews 12 (2026-12-03)
- **Decisión:** Generar el workfile binario real `eviews/okun_argentina_2004_2023.wf1` mediante automatización COM (`EViews.Manager` en EViews 12 64-bit) ejecutando `eviews/okun_argentina.prg`, sin modificar `report/informe.pdf` ni `report/anexo.pdf`.
- **Verificación cruzada (`R/10_verify_eviews.R`):** En los 11 modelos contrastados (`M1`, `M2a`, `M2b`, `M2b_desest`, `M3`, `M4`, `S1c`, `S3b` y réplica de Fleisman), las estimaciones puntuales, $N$, $R^2$ y errores estándar `OLS`/`HC1` (`White`) coinciden con R con diferencia máxima $< 5 \times 10^{-7}$. Los errores `HAC (Bartlett, bw=4)` difieren como máximo en `0,00089` debido al tratamiento interno de EViews sobre los huecos muestrales frente al kernel calendarizado de R (`0,0180` vs. `0,0185` en `M2b_desest`).
- **Artefactos:** Guardados en `eviews/` y copiados junto con los scripts de `R/` en `delivery/eviews/` y `delivery/R/`.


## D09 — Unificación de inferencia en OLS + White (HC1) + Test de White (2026-12-04)
- **Decisión:** Reemplazar los errores estándar HAC (Newey-West) por inferencia basada exclusivamente en MCO clásico (`OLS`) y errores estándar robustos a heterocedasticidad de White (`HC1`), incorporando además el **Test de heterocedasticidad de White** en `R/06_diagnostics.R`, `eviews/okun_argentina.prg` (`tab_diag_white`), `report/informe.qmd`, `report/anexo.qmd` y `report/guia_defensa_metodologica.qmd`.
- **Motivo:** Alinear el trabajo exactamente con las herramientas econométricas estudiadas y utilizadas por el equipo autor en grado (OLS + White), evitando introducir estimadores HAC no vistos en el curso y verificando que `M2b_desest` no presenta evidencia de heterocedasticidad en el test de White (`p = 0,178`) ni de autocorrelación en Breusch-Godfrey (`p = 0,249` y `0,317`).
- **Impacto:** Todas las estimaciones puntuales, errores estándar (`OLS` y `White/HC1`), $R^2$ y $N$ coinciden exactamente entre R y EViews 12 (diferencia máxima $< 5 \times 10^{-7}$).
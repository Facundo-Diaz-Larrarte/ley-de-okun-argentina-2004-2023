# Dossier Metodológico y Guía de Defensa Integral (de la A a la Z)
Equipo autor: Facundo Díaz Larrarte, Alexis Eandi, Tomás Reinoso
2026-12-04

- [<span class="toc-section-number">1</span> Mapa general del proyecto
  (de la A a la Z) y síntesis
  ejecutiva](#mapa-general-del-proyecto-de-la-a-a-la-z-y-síntesis-ejecutiva)
- [<span class="toc-section-number">2</span> Origen del trabajo y por
  qué se reformuló el borrador de
  2024](#origen-del-trabajo-y-por-qué-se-reformuló-el-borrador-de-2024)
- [<span class="toc-section-number">3</span> Pregunta de investigación,
  objetivos e
  hipótesis](#pregunta-de-investigación-objetivos-e-hipótesis)
- [<span class="toc-section-number">4</span> Fundamento macroeconómico:
  por qué se comporta así el
  coeficiente](#fundamento-macroeconómico-por-qué-se-comporta-así-el-coeficiente)
- [<span class="toc-section-number">5</span> Auditoría bibliográfica:
  qué tomamos y qué mejoramos de cada
  autor](#auditoría-bibliográfica-qué-tomamos-y-qué-mejoramos-de-cada-autor)
- [<span class="toc-section-number">6</span> Datos oficiales,
  construcción de la base, muestra y
  huecos](#datos-oficiales-construcción-de-la-base-muestra-y-huecos)
  - [<span class="toc-section-number">6.1</span> Fuentes oficiales y
    verificación cruzada](#fuentes-oficiales-y-verificación-cruzada)
  - [<span class="toc-section-number">6.2</span> Por qué `2004T1–2023T4`
    ($80$ niveles, $N = 76$ diferencias) y por qué NO
    imputamos](#por-qué-2004t12023t4-80-niveles-n--76-diferencias-y-por-qué-no-imputamos)
  - [<span class="toc-section-number">6.3</span> Las cuatro
    discontinuidades institucionales documentadas en notas del
    INDEC](#las-cuatro-discontinuidades-institucionales-documentadas-en-notas-del-indec)
- [<span class="toc-section-number">7</span> Transformaciones y análisis
  de estacionariedad (ADF y
  KPSS)](#transformaciones-y-análisis-de-estacionariedad-adf-y-kpss)
- [<span class="toc-section-number">8</span> Estrategia de modelado e
  inferencia (de `M1` a
  `M4`)](#estrategia-de-modelado-e-inferencia-de-m1-a-m4)
  - [<span class="toc-section-number">8.1</span> Dos decisiones de
    inferencia que distinguen el rigor
    econométrico](#dos-decisiones-de-inferencia-que-distinguen-el-rigor-econométrico)
- [<span class="toc-section-number">9</span> Cómo explicar los gráficos,
  diagnósticos, robustez y contraste R vs. EViews
  12](#cómo-explicar-los-gráficos-diagnósticos-robustez-y-contraste-r-vs-eviews-12)
  - [<span class="toc-section-number">9.1</span> Lectura guiada de los
    gráficos del informe](#lectura-guiada-de-los-gráficos-del-informe)
  - [<span class="toc-section-number">9.2</span> Diagnósticos completos
    (Tabla 3) y análisis de sensibilidad (Tabla
    4)](#diagnósticos-completos-tabla-3-y-análisis-de-sensibilidad-tabla-4)
  - [<span class="toc-section-number">9.3</span> Verificación cruzada en
    EViews 12](#verificación-cruzada-en-eviews-12)
- [<span class="toc-section-number">10</span> Limitaciones honestas y
  guía de 10 preguntas difíciles en la
  defensa](#limitaciones-honestas-y-guía-de-10-preguntas-difíciles-en-la-defensa)
  - [<span class="toc-section-number">10.1</span> Cinco limitaciones que
    debés reconocer antes que te las
    marquen](#cinco-limitaciones-que-debés-reconocer-antes-que-te-las-marquen)
  - [<span class="toc-section-number">10.2</span> Respuestas modelo a 10
    preguntas clásicas de una profesora de
    Econometría](#respuestas-modelo-a-10-preguntas-clásicas-de-una-profesora-de-econometría)
- [Referencias](#referencias)

> **Propósito de este documento:** reunir en un único texto explicativo
> el *qué*, el *cómo* y, sobre todo, el **porqué** de cada decisión
> tomada en la investigación —desde la reformulación del borrador de
> 2024 hasta la verificación cruzada entre **R** y **EViews 12**— para
> defender la ponencia con solvencia ante la cátedra de Econometría y
> Macroeconomía.

# Mapa general del proyecto (de la A a la Z) y síntesis ejecutiva

Todo el flujo de trabajo responde a una cadena lógica cerrada y 100%
trazable:

1.  **A — Punto de partida y auditoría previa:** Se revisó el borrador
    de noviembre de 2024 (con 18 comentarios docentes de revisión) y
    `tia 2.pdf`. Se detectó que el VAR previo mezclaba muestras
    incompatibles ($N=23$ y $N=76$) y carecía de base/código
    reproducible; conforme al programa de TIA II (211), se reorientó el
    estudio hacia un diseño parsimonioso en Mínimos Cuadrados Ordinarios
    (MCO) en primeras diferencias trimestrales.
2.  **B — Pregunta, hipótesis y teoría:** Se fijaron dos preguntas
    (existencia/magnitud de asociación inversa y posible asimetría
    cíclica), con hipótesis preespecificadas antes de estimar, ancladas
    en Okun (1962) y en la descomposición de demanda y oferta de trabajo
    (Porras-Arena & Martín-Román, 2023a).
3.  **C — Auditoría bibliográfica primaria:** Se leyeron íntegramente
    las fuentes primarias (priorizando a Fleisman (2025) y Magariños
    (2018), junto a Zanin (2021), Gulli (s.f.), Fernández & Simes
    (s.f.), Ball et al. (2017), Knotek (2007) y Porras-Arena &
    Martín-Román (2023b)), y se descartó un PDF secundario sin autoría
    generado por IA por contener errores conceptuales y citas cruzadas
    falsas.
4.  **D — Adquisición y auditoría de datos oficiales:** Se descargaron
    series oficiales del INDEC de PIB real base 2004 (original y
    desestacionalizado) y tasa de desocupación EPH Continua
    (`2004T1–2023T4`, 80 niveles). Se validó el empalme de la serie
    histórica contra `Cuadro 1.8` del INDEC (discrepancia máxima 0,0421
    p.p.) y se fijó **antes de estimar** la muestra observada sin
    imputación ($N=76$ diferencias válidas).
5.  **E — Estacionariedad y modelado:** Se evaluaron raíces unitarias
    (ADF y KPSS) respetando segmentos contiguos; se estimaron `M1`,
    `M2a`, `M2b`, $\text{M2b}_{\text{desest}}$, `M3` (asimetría) y `M4`
    (dinámica) sobre muestra común ($N=76$), con errores `HC1` y una
    matriz **HAC Newey–West calendarizada ($L=4$)**.
6.  **F — Diagnósticos, robustez y contraste R vs. EViews 12:** El
    modelo principal seleccionado ($\text{M2b}_{\text{desest}}$) estima
    $\hat{\beta} = -0,109$ ($\text{EE}_{\text{HAC}} = 0,019$,
    $p < 0,001$, $R^2_{\text{aj}} = 0,646$), supera todos los contrastes
    diagnósticos, replica exactamente a Fleisman (2025) (`-0,1066`
    vs. `-0,107`), no halla asimetría ($p_{\text{Wald}} = 0,716$) ni
    quiebre en `2016T3` ($p = 0,587$), y coincide hasta el sexto decimal
    entre R y EViews 12.

# Origen del trabajo y por qué se reformuló el borrador de 2024

El trabajo de integración había sido iniciado en 2024 en *Taller de
Integración y Alfabetización Académica II (211)* (UNRC, Licenciatura en
Economía Plan 2021). Al auditar los archivos originales
(`DIAZ_LARRARTE...pdf` y `tia 2.pdf`), aparecieron cinco razones
técnicas que obligaban a reconstruir el análisis desde cero en lugar de
“parchar” el borrador viejo:

1.  **Incompatibilidad muestral en `tia 2.pdf`:** La página 2 mostraba
    un test de normalidad Jarque–Bera sobre `2018Q2–2023Q4` ($N=23$)
    tras introducir una variable `ficticia1` no documentada; la página 3
    mostraba tests LM y de heterocedasticidad sobre `2004Q1–2024Q2`
    ($N=76$); y la página 1 mostraba correlogramas simples de variables
    brutas en lugar de residuos del modelo. No existía el archivo `.wf1`
    ni las transformaciones utilizadas, por lo que los resultados eran
    irreproducibles.
2.  **Falacia estadística del no rechazo:** El texto de `tia 2.pdf`
    (pp. 2–4) afirmaba que obtener $p > 0{,}05$ en Jarque–Bera o White
    “demostraba” normalidad y “eficiencia garantizada”. En Econometría,
    **no rechazar $H_0$ nunca prueba que $H_0$ sea verdadera**: solo
    indica ausencia de evidencia suficiente en contra dada la potencia
    de la muestra.
3.  **Anotaciones docentes recuperadas (18 comentarios de `MG`):** La
    docente había señalado que faltaba contextualizar primero la
    relevancia económica del nexo producto–empleo, corregir la notación
    de la ecuación de Okun (el borrador definía mal el parámetro
    $\theta$), respaldar la informalidad con fuentes oficiales, respetar
    el formato de citas APA y evitar justificar la dummy `2020T2` de
    modo *ad hoc* (*“sin esta variable había varios test que no eran
    viables”*).
4.  **Errores bibliográficos del borrador 2024:** Se atribuía
    erróneamente la tesis de Magariños (2018) a la Universidad de
    Zaragoza cuando pertenece a la **Universidad Nacional del Sur**, y
    se listaban autores no consultados de primera mano (*Castillero
    Ortiz* y *Páez Cortés*).
5.  **Por qué MCO parsimonioso y no VAR:** Al verificar el programa
    oficial de TIA II (211) (UNRC, 2024), la materia exige una
    **ponencia** que integre Macroeconomía II y Econometría I–II sobre
    datos reales; **no exige un modelo VAR**. Además, la relación
    contemporánea de Okun se modela de forma directa y transparente
    mediante MCO en primeras diferencias (Fleisman, 2025; Magariños,
    2018), preservando 70 grados de libertad con $N=76$ (mientras que un
    VAR bivariado con 4 rezagos consume rápidamente grados de libertad y
    exige supuestos de identificación para impulsar shocks).

# Pregunta de investigación, objetivos e hipótesis

Para que no quede ninguna ambigüedad sobre el alcance del estudio, se
definieron explícitamente dos preguntas y dos pares de hipótesis **antes
de mirar las regresiones**:

- **Pregunta principal:** *¿Existe una asociación inversa
  estadísticamente significativa entre el crecimiento trimestral del PIB
  real y los cambios en la tasa de desocupación urbana argentina en el
  período `2004–2023`?*
  - **Hipótesis:** $H_0: \beta = 0$ frente a $H_1: \beta \neq 0$ (prueba
    bilateral estándar con signo esperado $\beta < 0$). También se
    reporta la prueba **unilateral preespecificada**
    ($H_0: \beta \geq 0$ frente a $H_1: \beta < 0$), porque la teoría
    predice estrictamente signo negativo; mantener el criterio fijado
    *ex ante* impide cambiar a prueba unilateral *post hoc* para mejorar
    p-valores.
- **Pregunta secundaria (asimetría):** *¿Difiere la magnitud de la
  pendiente entre trimestres de crecimiento positivo y trimestres de
  contracción?*
  - **Hipótesis:** $H_0: \beta_{\text{pos}} = \beta_{\text{neg}}$ frente
    a $H_1: \beta_{\text{pos}} \neq \beta_{\text{neg}}$, evaluada
    mediante prueba de Wald robusta.
- **Criterio de honestidad científica:** Un resultado no significativo
  (como la ausencia de asimetría o el rechazo nulo del test de quiebre)
  también es un hallazgo empírico válido e informativo sobre cómo ajusta
  el mercado laboral argentino; jamás se buscan especificaciones para
  “forzar” significancia (*p-hacking*).

# Fundamento macroeconómico: por qué se comporta así el coeficiente

Frente a la pregunta teórica *“¿qué hay detrás de $\beta$?”*, la
explicación se apoya en tres pilares de Okun (1962), Knotek (2007) y
Porras-Arena & Martín-Román (2023a):

1.  **Regularidad empírica, no ley causal:** La ecuación
    $\Delta u_t = \alpha + \beta g_t + \varepsilon_t$ describe una
    correlación condicional macroeconómica. En la economía real,
    producto, empleo, productividad y salarios se determinan
    simultáneamente.
2.  **Identidad de crecimiento normal ($g_Y^*$):** Desde la contabilidad
    del crecimiento laboral, el empleo ($N$) crece solo si el
    crecimiento del producto ($g_Y$) supera la suma del crecimiento de
    la productividad media por hora ($g_{LP}$) y de las horas trabajadas
    por ocupado ($g_H$). Para que además baje la tasa de desocupación
    ($\Delta u < 0$), el empleo debe crecer por encima de la fuerza de
    trabajo ($g_{LF}$). De allí surge:
    $$g_Y^* = g_{LP} + g_H + g_{LF}, \qquad \Delta u_t \approx \beta \left(g_{Yt} - g_Y^*\right), \quad \text{con } \beta < 0.$$
3.  **Por qué $|\beta| < 1$ y por qué es aún menor en Argentina
    ($\approx -0{,}11$ frente a $\approx -0{,}40$ en economías
    desarrolladas):**
    - *Margen intensivo y acaparamiento de mano de obra (labor
      hoarding):* ante caídas transitorias, las firmas reducen horas
      extras o turnos antes que despedir personal por costos de
      indemnización, búsqueda y capacitación.
    - *Margen de oferta laboral:* en recesiones, algunos desocupados
      dejan de buscar empleo y pasan a la **inactividad** (*trabajador
      desalentado*), amortiguando el alza de la tasa de desocupación
      abierta; en otros hogares ocurre el efecto contrario (*trabajador
      adicional*).
    - *Informalidad y autoempleo refugio (Porras-Arena & Martín-Román,
      2023b):* en América Latina y Argentina, la ausencia de un seguro
      de desempleo universal obliga a muchos trabajadores desplazados
      del sector formal a refugiarse en cuentapropismo precario o
      changas informales. Así, el shock recesivo se absorbe mediante
      caída de ingresos reales, subocupación y precarización más que en
      un salto 1 a 1 del desempleo abierto.
4.  **Cuidado con la dirección ($U$-dependiente vs. $Y$-dependiente):**
    Nuestro modelo regresa $\Delta u_t$ sobre $g_t$ ($U$-dependiente).
    Como prueban Barreto y Howland (citados en Porras-Arena &
    Martín-Román (2023a)), en MCO el recíproco $1/\hat{\beta}_{U|Y}$
    **no** iguala al coeficiente $\hat{\beta}_{Y|U}$ de regresar $g_t$
    sobre $\Delta u_t$ (solo coincidirían si $R^2 = 1$). Por eso en
    nuestra tabla de antecedentes armonizamos todos los estudios a la
    misma dirección $U$-dependiente.

# Auditoría bibliográfica: qué tomamos y qué mejoramos de cada autor

Además de las fuentes primarias, se auditó el documento adjunto
`Ley de Okun en Argentina y Estudios Comparados.pdf` y se decidió
**excluirlo por completo como fuente citable**: al revisarlo página por
página, se constató que era una síntesis secundaria generada por IA sin
autor ni fecha, con etiquetas `[cite:]` sin limpiar, errores algebraicos
(confundía el intercepto $\alpha$ con la tasa de crecimiento normal
$-\alpha/\beta$), un currículum vitae (`CV_AndresSalles.pdf`) citado
como estudio empírico y referencias cruzadas equivocadas entre Ecuador y
México.

Las fuentes primarias efectivamente verificadas y utilizadas cumplen un
rol preciso:

- **Fleisman (2025) (Tesis de Maestría en Econometría, UTDT — eje
  metodológico):** Estudia Argentina trimestral `2005T1–2021T2` ($N=66$)
  con PIB original base 2004, EPH 31 aglomerados, crecimiento respecto
  del trimestre previo, dummies trimestrales y errores robustos de White
  (`-0,107***`, $\text{EE} = 0{,}0252$, $R^2 = 0{,}527$). **Nuestras
  tres mejoras concretas respecto de Fleisman son:**
  1.  *No imputación en la muestra principal:* Fleisman imputó
      `2015T3–2016T1` con una media móvil recursiva de 4 trimestres;
      nosotros analizamos primero datos observados puros ($N=76$) y
      dejamos su imputación como prueba de sensibilidad.
  2.  *Corrección de la especificación de asimetría:* en su Tabla 2,
      Fleisman omitió las dummies trimestrales (su $R^2$ colapsó de
      `0,527` a `0,024`), definió contracciones sobre el PIB *sin
      desestacionalizar* (confundiendo caídas estacionales de `T3` con
      recesiones) y no reportó un test de Wald formal. Nosotros
      conservamos las dummies trimestrales, clasificamos
      expansiones/contracciones sobre el PIB desestacionalizado y
      ejecutamos Wald robusta.
  3.  *Corrección de calendario:* en los anexos de Stata de su tesis, el
      índice temporal fue codificado como entero (`20051, 20052, ...`),
      haciendo que Stata detectara 16 huecos falsos entre cada `T4` y
      `T1` (reduciendo su Dickey–Fuller a $N=49$ y saltando pares en
      Durbin–Watson). En R y EViews 12 usamos calendario trimestral
      verdadero.
- **Magariños (2018) (Trabajo de Grado, Universidad Nacional del Sur —
  soporte diagnóstico):** Estudia Argentina semestral `1980S1–2013S1`
  ($N=66$) comparando primeras diferencias (`-0,16***` en `1980–91` y
  `2003–13`; `-0,34` en `1992–2002`), brechas HP (`-0,12***`) y
  tendencia-elasticidad (`0,36***`). Demuestra que **solo primeras
  diferencias pasa la prueba de autocorrelación** (Durbin $p=0{,}66$
  vs. $p=0{,}00$ en brechas y tendencia) y advierte explícitamente sobre
  las reservas estadísticas del INDEC entre 2007 y 2015.
- **Zanin (2021) (manuscrito 2019 publicado en *Empirical Economics*):**
  Estima MCO y GME anual (`1995–2017`) para 6 países latinoamericanos.
  Para Argentina reporta $\hat{\beta} = -0{,}300^{***}$ (IC 95%
  `[-0,390; -0,193]`, $R^2 = 0{,}618$, umbral `1,7%`). Es más elevado en
  magnitud que nuestro `-0,109` trimestral porque la frecuencia
  **anual** absorbe rezagos intraanuales de ajuste.
- **Gulli (s.f.) (Univ. Siglo 21, PDF creado en 2005):** Argentina
  semestral `1974S1–2002S1` ($N=55$ en MCO simple: `-0,189***`,
  $\text{EE}=0{,}030$; y VECM/SVAR para descomponer shocks de oferta y
  demanda). Confirma el orden de magnitud histórico semestral, aunque su
  MCO carece de controles estacionales y diagnósticos.
- **Fernández & Simes (s.f.) (CEED–UNaM, PDF creado en 2007, sin año
  impreso):** Posadas / PBG Misiones anual (`1980–1999`, $N=19$,
  $\hat{\theta}$ entre `-0,155` y `-0,304`). Aporta contexto
  subnacional, advirtiendo que el nombre del archivo dice `2021` pero su
  contenido data de 2005–2007 y que presenta limitaciones por tamaño
  muestral muy reducido y falta de diagnósticos.
- **Ball et al. (2017), Knotek (2007) y Porras-Arena & Martín-Román
  (2023a) / Porras-Arena & Martín-Román (2023b) / Porras-Arena &
  Martín-Román (2023c):** Proveen los parámetros de referencia en
  economías avanzadas (`-0,40`), el análisis de estabilidad dinámica, el
  metaanálisis de 1.213 estimaciones (mostrando que la estructura
  laboral pesa más que la metodología) y la evidencia sobre distorsiones
  estadísticas del COVID-19.

# Datos oficiales, construcción de la base, muestra y huecos

## Fuentes oficiales y verificación cruzada

Todos los archivos originales fueron descargados de portales oficiales
del INDEC el 2 de diciembre de 2026 y permanecen inalterados en
`data/raw/` con verificación SHA256 en
`data/metadata/sources_manifest.csv`:

- **PIB real trimestral (precios constantes de 2004, millones de ARS):**
  serie **original** (`sh_oferta_demanda_09_26.xls`, Cuadro 1) y serie
  **desestacionalizada** (`sh_oferta_demanda_desest_09_26.xls`, hoja
  `desestacionalizado n`). Base metodológica: Instituto Nacional de
  Estadística y Censos (2016b).
- **Tasa de desocupación abierta urbana (EPH Continua, `0–100%`):**
  serie trimestral histórica oficial `42.3_EPH_PUNTUATAL_0_M_30` del
  portal Datos Abiertos / SSPM (convertida de proporción `0–1` a
  porcentaje `0–100` multiplicando por 100), validada contra
  `Cuadro 1.8` del informe oficial INDEC
  (`cuadros_eph_informe_09_26.xls`) en los **31 trimestres de
  solapamiento `2016T2–2023T4`**. La diferencia máxima absoluta
  encontrada fue **0,04207 p.p.**, explicada íntegramente por el
  redondeo a un decimal del cuadro publicado (p. ej. `10,9579%` en SSPM
  vs. `11,0%` en Cuadro 1.8 en `2020T4`). Se optó por conservar la serie
  SSPM en toda la ventana `2004T1–2023T4` para mantener precisión
  decimal homogénea sin introducir saltos de redondeo en `2016T2`.

## Por qué `2004T1–2023T4` ($80$ niveles, $N = 76$ diferencias) y por qué NO imputamos

- **Inicio en `2004T1`:** las Cuentas Nacionales base 2004 comienzan
  oficialmente en `2004T1` (no existen valores oficiales homogéneos base
  2004 para 2003, y la EPH Continua recién empezó en `2003T3`).
- **Cierre en `2023T4`:** respeta el alcance delimitado de investigación
  (`2004–2023`, 20 años completos = 80 trimestres) sin extender la
  muestra a `2024–2026` sin autorización explícita.
- **Por qué $N = 80$ (y $N = 76$) no es “poco” en macroeconomía
  trimestral:** equivale a todo el tramo histórico oficial disponible de
  PIB base 2004 hasta 2023, supera el tamaño muestral de Okun (1962)
  ($\approx 55$ trimestres), Fleisman (2025) ($N=66$), Magariños (2018)
  ($N=66$), Gulli (s.f.) ($N=55$) y Zanin (2021)
  ($N \approx 22\text{–}23$), y deja **70 grados de libertad** en un
  modelo de 6 parámetros.
- **Regla estricta ante el hueco EPH (`2015T4–2016T1`):** al tomar
  primeras diferencias desde `2004T2` hasta `2023T4` existen 79
  diferencias candidatas. La auditoría de los datos oficiales confirmó
  que `2015T3` (`5,9%`) figura publicado y que los trimestres ausentes
  por la emergencia estadística son `2015T4` y `2016T1`. Como
  $\Delta u_{\text{2016T2}} = u_{\text{2016T2}} - u_{\text{2016T1}}$, al
  faltar `2016T1` tampoco existe la diferencia `2016T2` (**nunca deben
  unirse trimestres no consecutivos**, ya que saltar de `2015T3` a
  `2016T2` mediría una variación acumulada de 3 trimestres en lugar de
  1). Por ello: $79 - 3 = \mathbf{76}$ diferencias válidas observadas
  sin imputación.

## Las cuatro discontinuidades institucionales documentadas en notas del INDEC

1.  **Cambio de cobertura (`2006T3`):** la EPH pasó de 28 a 31
    aglomerados urbanos (cubriendo solo población urbana, no el total
    nacional rural).
2.  **Período de reservas estadísticas (`2007T2–2015T4`):** según
    Instituto Nacional de Estadística y Censos (2016a), durante la
    emergencia estadística (Decreto 55/2016) se detectaron problemas
    muestrales, omisiones periféricas, caída de la calidad operativa y
    aumento de la no respuesta del `23,4%` al `30,8%`. El INDEC
    desestimó la comparación directa de esas series y no publicó una
    serie retroactiva alternativa.
3.  **Suspensión EPH (`2015T4–2016T1`) y actualización cartográfica
    (`2019T1`):** ausencia total en `2015T4–2016T1` y reanudación en
    `2016T2` (`9,3%`). Desde `2019T1`, Instituto Nacional de Estadística
    y Censos (2019) incorporó radios periféricos faltantes, aclarando
    que las tasas laborales principales **no presentan diferencias
    significativas** con o sin dichas áreas.
4.  **Choque COVID-19 (`2020T2`):** bajo el ASPO (Decreto 297/2020),
    Instituto Nacional de Estadística y Censos (2020) pasó de encuestas
    presenciales a entrevistas telefónicas con ponderación *propensity
    score*, advirtiendo que 15 aglomerados (incluidos CABA y Partidos
    del GBA) no alcanzaron los umbrales habituales de cobertura y
    respuesta.

# Transformaciones y análisis de estacionariedad (ADF y KPSS)

Definimos exactamente:
$$g_t = 100 \times \left(\frac{\text{PIB}_t}{\text{PIB}_{t-1}} - 1\right) \quad [\%], \qquad \Delta u_t = u_t - u_{t-1} \quad [\text{p.p.}].$$
Ambas variables quedan en la **misma escala porcentual** (puntos
porcentuales sobre porcentaje), igual que en Magariños (2018) y Zanin
(2021), y numéricamente equivalente en pendiente a la escala decimal
(`0–1`) de Fleisman (2025).

Antes de estimar regresiones en series temporales es obligatorio evitar
**regresiones espurias** entre variables no estacionarias $I(1)$. Como
`desempleo` y `delta_u` tienen el hueco `2015T4–2016T1`, aplicamos
pruebas **ADF** (con rezagos seleccionados por BIC, máximo 4) y **KPSS**
**por segmentos contiguos** sin cruzar el hueco (además de verificar la
sensibilidad sobre la serie imputada). Recuérdese que en ADF $H_0$ es
*raíz unitaria*, mientras que en KPSS $H_0$ es *estacionariedad*.

| Variable | Segmento | N | Det. | ADF | VC 5% | KPSS | VC 5% | Conclusión ADF |
|:---|:---|---:|:---|:---|:---|:---|:---|:---|
| ln(pib_real) | 2004T1-2023T4 (continuo) | 80 | trend | -2,95 | -3,45 | 0,40 | 0,15 | No rechaza raiz unitaria |
| ln(pib_desest) | 2004T1-2023T4 (continuo) | 80 | trend | -2,71 | -3,45 | 0,40 | 0,15 | No rechaza raiz unitaria |
| g_pib | 2004T2-2023T4 (continuo) | 79 | drift | -3,59 | -2,89 | 0,46 | 0,46 | Rechaza raiz unitaria (5%) |
| g_pib_desest | 2004T2-2023T4 (continuo) | 79 | drift | -5,66 | -2,89 | 0,31 | 0,46 | Rechaza raiz unitaria (5%) |
| desempleo | Seg. A: 2004T1-2015T3 | 47 | drift | -2,76 | -2,93 | 1,02 | 0,46 | Rechaza raiz unitaria (10%) |
| desempleo | Seg. B: 2016T2-2023T4 | 31 | drift | -1,16 | -2,93 | 0,40 | 0,46 | No rechaza raiz unitaria |
| delta_u | Seg. A: 2004T2-2015T3 | 46 | none | -2,10 | -1,95 | 0,37 | 0,46 | Rechaza raiz unitaria (5%) |
| delta_u | Seg. B: 2016T3-2023T4 | 30 | none | -4,38 | -1,95 | 0,16 | 0,46 | Rechaza raiz unitaria (5%) |
| desempleo (imputado 4T) | 2004T1-2023T4 (imputado) | 80 | drift | -2,87 | -2,89 | 0,47 | 0,46 | Rechaza raiz unitaria (10%) |
| delta_u (imputado 4T) | 2004T2-2023T4 (imputado) | 79 | none | -3,47 | -1,95 | 0,23 | 0,46 | Rechaza raiz unitaria (5%) |

Pruebas de raíz unitaria ADF y estacionariedad KPSS por segmentos
contiguos.

**Conclusión de estacionariedad:** los niveles (`ln(pib_real)`,
`ln(pib_desest)` y `desempleo` en ambos segmentos) se comportan como
procesos **$I(1)$** (no rechazan raíz unitaria al 5% en ADF y/o rechazan
estacionariedad en KPSS). Al diferenciar, tanto $g_t^{\text{desest}}$
como $\Delta u_t$ en ambos segmentos contiguos **rechazan raíz unitaria
al 5% en ADF y no rechazan estacionariedad en KPSS** (comportamiento
$I(0)$). En $g_t$ original (sin desestacionalizar), el estadístico KPSS
(`0,463`) queda justo en el umbral del 5% (`0,463`) por la presencia del
patrón estacional determinístico, lo que refuerza la necesidad de
incluir dummies trimestrales y trabajar con PIB desestacionalizado.

# Estrategia de modelado e inferencia (de `M1` a `M4`)

Para comparar modelos anidados y criterios de información de forma
válida, **todos los modelos estáticos principales se estimaron sobre
exactamente las mismas $N=76$ observaciones válidas**:

1.  **`M1` (Referencia pedagógica sin controles):**
    $\Delta u_t = \alpha + \beta g_t + \varepsilon_t$. Resulta casi
    plano ($\hat{\beta} = -0,014$, $p_{\text{HAC}} = 0,081$,
    $R^2_{\text{aj}} = 0,005$) y falla los tests de autocorrelación y
    normalidad. **¿Por qué?** Porque la estacionalidad trimestral del
    PIB argentino (salto enorme en `T2`, caída fuerte en `T3`) domina la
    varianza de $g_t$ original y oculta la relación cíclica.
2.  **`M2a` (Réplica adaptada de Fleisman (2025)):**
    $\Delta u_t = \alpha + \beta g_t + \sum_{j=2}^4 \gamma_j D_{jt} + \varepsilon_t$.
    Al agregar dummies trimestrales (`T1` como base), $R^2_{\text{aj}}$
    salta a **0,552** y aparece la pendiente negativa significativa
    ($\hat{\beta} = -0,094$, $p_{\text{HAC}} = 0,003$). Sin embargo,
    presenta colinealidad moderada entre $g_t$ original y las dummies
    ($\text{VIF máx} = 5,06$) y RESET marginal (`p = 0,074`).
3.  **`M2b` (Adaptación con pulso COVID-19 `2020T2`):**
    $\Delta u_t = \alpha + \beta g_t + \sum_{j=2}^4 \gamma_j D_{jt} + \delta D_t^{\text{COVID}} + \varepsilon_t$.
    La variable ficticia `2020T2` (justificada *ex ante* por el ASPO y
    Instituto Nacional de Estadística y Censos (2020)) capta el salto
    excepcional de `+1,985 p.p.` ($p < 0{,}001$), lleva RESET a
    `p = 0,749` y reduce la pendiente sobre $g_t$ original a `-0,060`
    ($p_{\text{HAC}} = 0,007$), aunque persiste colinealidad estacional
    ($\text{VIF máx} = 7,07$).
4.  **`M2b_desest` (Modelo Principal Seleccionado):**
    $\Delta u_t = \alpha + \beta g_t^{\text{desest}} + \sum_{j=2}^4 \gamma_j D_{jt} + \delta D_t^{\text{COVID}} + \varepsilon_t$.
    - **¿Por qué es el mejor modelo?** Al usar PIB desestacionalizado se
      separa la fluctuación cíclica real de la estacionalidad trimestral
      del producto. El VIF cae a **`1,63`**, $R^2_{\text{aj}}$ alcanza
      **0,646**, $\hat{\beta} = -0,109$
      ($\text{EE}_{\text{HAC}} = 0,019$, $p < 0,001$) y supera todos los
      diagnósticos residuales.
    - **¿Por qué se mantienen las dummies trimestrales si el PIB ya está
      desestacionalizado?** Porque la tasa de desocupación de la EPH
      **no está desestacionalizada**. Como muestra la Tabla 2, respecto
      de `T1` (cuando suele subir la desocupación tras el fin de
      actividades de verano), `T2`, `T3` y `T4` caen entre `1,09` y
      `1,46 p.p.` de forma altamente significativa.

| Regresor                           | Estimación | EE HC1 | EE HAC | p (HAC)  |
|:-----------------------------------|:-----------|:-------|:-------|:---------|
| Constante (base: T1 sin COVID)     | 0,8157     | 0,1358 | 0,1529 | \< 0,001 |
| Crecimiento PIB desest. (g_desest) | -0,1085    | 0,0217 | 0,0185 | \< 0,001 |
| Dummy Trimestre 2 (T2)             | -1,0896    | 0,1772 | 0,2091 | \< 0,001 |
| Dummy Trimestre 3 (T3)             | -1,0917    | 0,1878 | 0,2059 | \< 0,001 |
| Dummy Trimestre 4 (T4)             | -1,4607    | 0,1621 | 0,1967 | \< 0,001 |
| Pulso COVID-19 (2020T2)            | 1,4022     | 0,3313 | 0,2942 | \< 0,001 |

Coeficientes completos del modelo principal seleccionado (M2b_desest, N
= 76).

5.  **`M3` (Asimetría):**
    $\Delta u_t = \alpha + \beta_{\text{pos}} g_t^{\text{desest},+} + \beta_{\text{neg}} g_t^{\text{desest},-} + \sum_{j=2}^4 \gamma_j D_{jt} + \delta D_t^{\text{COVID}} + \varepsilon_t$.
    Se estima sobre el PIB desestacionalizado para no confundir un `T3`
    estacional normal con una recesión. Las pendientes resultan casi
    iguales ($\hat{\beta}_{\text{pos}} = -0,103$ en expansiones y
    $\hat{\beta}_{\text{neg}} = -0,119$ en contracciones; prueba de Wald
    $F_{\text{HAC}} = 0,134$, $p = 0,716$).

## Dos decisiones de inferencia que distinguen el rigor econométrico

- **¿Por qué usamos `HC1` y no `HC3` cuando está `d_covid`?** Porque
  `d_covid` vale `1` en una sola observación (`2020T2`, fila 62 de la
  muestra estimada). Eso genera un apalancamiento exacto $h_{62} = 1$.
  En la fórmula de `HC3`, los residuos se dividen por $(1 - h_i)^2 = 0$,
  volviendo indeterminada la varianza robusta. Por ello usamos **`HC1`**
  (el estimador robusto estándar de White con corrección por grados de
  libertad, idéntico al `cov=white` de EViews y `robust` de Stata).
- **¿Cómo funciona nuestra matriz HAC calendarizada?** Para contemplar
  simultáneamente heterocedasticidad y posible autocorrelación residual
  hasta 4 rezagos (Newey & West, 1987) sin cometer el error de tratar a
  `2015T3` y `2016T3` como vecinos consecutivos, programamos en R
  `vcov_calendar_hac(lag = 4)` usando la **distancia real en
  trimestres** $d_{ij} = |t_i - t_j|$ con pesos de Bartlett
  $1 - d_{ij}/5$. Cuando dos observaciones están separadas por el hueco
  y su distancia real supera 4 trimestres, su peso es exactamente cero.
  Además, verificamos en una serie contigua sin huecos que nuestra
  función coincide con `sandwich::NeweyWest` hasta
  $2{,}78 \times 10^{-17}$.

# Cómo explicar los gráficos, diagnósticos, robustez y contraste R vs. EViews 12

## Lectura guiada de los gráficos del informe

- **Figura 1 (Series en niveles, 2004–2023):** El Panel A muestra el
  ciclo del PIB real (expansión 2004–2011, estancamiento volátil
  2011–2019, caída abrupta en `2020T2` y rebote); la línea punteada
  original ilustra el fuerte serrucho estacional que la línea sólida
  desestacionalizada limpia. El Panel B muestra la caída estructural del
  desempleo desde `14,65%` en `2004T2` hasta mínimos cercanos al
  `5,7%–6%`, destacando la línea punteada en `2006T3` (28 a 31
  aglomerados), la zona gris de reservas oficiales (`2007T2–2015T4`), la
  interrupción real de la curva en `2015T4–2016T1` y el pico pandémico
  en `2020T2` (`13,1%`).
- **Figura 2 (Dispersión de Okun):** El Panel A (PIB original) exhibe
  una nube dispersa y recta casi plana porque la estacionalidad del PIB
  introduce variación horizontal enorme no asociada al ciclo. El Panel B
  (PIB desestacionalizado) muestra claramente la pendiente negativa;
  además, la recta discontinua verde (sin `2020T2`) casi se superpone a
  la azul (con `2020T2`), probando visualmente que **la relación no es
  un artefacto del dato atípico de la pandemia**.
- **Figura 3 (Sensibilidad / *Forest plot*):** Grafica las estimaciones
  puntuales e intervalos de confianza al 95% (HAC) de 13 variantes
  metodológicas. Prácticamente todos los intervalos quedan íntegramente
  a la izquierda del cero y agrupados alrededor de la referencia de
  Fleisman (`-0,107`). La única excepción marginal es `S3a`
  (`2016T3–2023T4` con PIB original y solo $N=30$, $p=0{,}065$),
  mientras que con PIB desestacionalizado en esa misma submuestra
  (`S3b`) vuelve a ser altamente significativa (`-0,115`,
  $p < 0{,}001$).

## Diagnósticos completos (Tabla 3) y análisis de sensibilidad (Tabla 4)

| Modelo | BG(1) | BG(4) | BP | JB | RESET | VIF máx. | Cook\>4/N | Periodos influyentes |
|:---|:---|:---|:---|:---|:---|:---|---:|:---|
| M1 | 0,466 | \< 0,001 | 0,177 | 0,009 | 0,326 | 1,00 | 2 | 2007T2, 2020T2 |
| M2a | 0,369 | 0,128 | 0,101 | 0,839 | 0,074 | 5,06 | 5 | 2009T3, 2012T3, 2020T2, 2021T1, 2023T2 |
| M2b | 0,567 | 0,252 | 0,106 | 0,840 | 0,749 | 7,07 | 2 | 2021T1, 2023T2 |
| M2b_desest | 0,249 | 0,317 | 0,168 | 0,811 | 0,625 | 1,63 | 1 | 2021T1 |
| M3 | 0,244 | 0,290 | 0,257 | 0,829 | 0,575 | 3,63 | 1 | 2021T1 |

Batería diagnóstica completa sobre la muestra común (N = 76; p-valores).

En **`M2b_desest`**, ninguna prueba diagnóstica rechaza la hipótesis
nula favorable (`BG(1)` y `BG(4)` indican ausencia de autocorrelación
hasta 4 trimestres; `BP` no rechaza homocedasticidad; `JB` no rechaza
normalidad; `RESET` no rechaza linealidad; `VIF = 1,63` descarta
colinealidad) y la única observación que supera $4/N$ en distancia de
Cook es `2021T1`.

| Especificación | N | Est. | EE HAC | p (HAC) | R² aj. |
|:---|---:|:---|:---|:---|:---|
| Base M2a (PIB orig., N=76) | 76 | -0,0941 | 0,0310 | 0,003 | 0,5520 |
| Base M2b (PIB orig. + COVID, N=76) | 76 | -0,0604 | 0,0216 | 0,007 | 0,6003 |
| Base M2b_desest (PIB desest. + COVID, N=76) | 76 | -0,1085 | 0,0185 | \< 0,001 | 0,6464 |
| S1a: PIB orig. sin 2020T2 | 75 | -0,0604 | 0,0215 | 0,006 | 0,5317 |
| S1b: PIB orig. sin 2020T2-T3 | 74 | -0,0541 | 0,0216 | 0,015 | 0,5217 |
| S1c: PIB desest. sin 2020T2-T3 | 74 | -0,1106 | 0,0259 | \< 0,001 | 0,5713 |
| S2a: Obs. excluyendo también 2015T3 | 75 | -0,0619 | 0,0216 | 0,006 | 0,6008 |
| S2b: Imputado Fleisman 4T MA + COVID | 79 | -0,0665 | 0,0226 | 0,004 | 0,5025 |
| S2c: Imputado 4T MA (PIB desest. + COVID) | 79 | -0,1221 | 0,0211 | \< 0,001 | 0,5586 |
| S3a: Submuestra limpia 2016T3-2023T4 (PIB orig.) | 30 | -0,0795 | 0,0411 | 0,065 | 0,6439 |
| S3b: Submuestra limpia 2016T3-2023T4 (PIB desest.) | 30 | -0,1150 | 0,0283 | \< 0,001 | 0,6953 |
| S3c: Submuestra 2016T3-2023T4 sin 2020T2-T3 | 28 | -0,1450 | 0,0428 | 0,003 | 0,5795 |
| S3d: Cobertura 31 aglom. 2006T4-2023T4 (PIB desest.) | 66 | -0,1033 | 0,0187 | \< 0,001 | 0,6358 |
| S4: Crecimiento interanual PIB orig. (HAC) | 73 | -0,0286 | 0,0099 | 0,005 | 0,6059 |
| Replica Fleisman (2005T1-2021T2, imputado 4T MA, sin COVID) | 66 | -0,1066 | 0,0262 | \< 0,001 | 0,4971 |

Análisis de sensibilidad, submuestras y réplica exacta de Fleisman
(2025).

Tres resultados clave del análisis de sensibilidad: 1. **Réplica exacta
de Fleisman (`2005T1–2021T2`, $N=66$):** Al aplicar exactamente su media
móvil recursiva de 4 trimestres y errores `HC1`, obtenemos
**$\hat{\beta} = -0{,}1066$** ($\text{EE}_{\text{HC1}} = 0{,}0254$,
$R^2 = 0{,}5280$), replicando al tercer decimal el `-0,107***`
(`0,0252`, `0,527`) reportado en su tesis. 2. **Estabilidad frente a
COVID-19, reservas INDEC y quiebre:** Al excluir `2020T2–2020T3`
($N=74$) da `-0,1106`; en la submuestra limpia `2016T3–2023T4` ($N=30$,
libre de reservas 2007–2015 y de huecos) da `-0,1150` ($p < 0{,}001$); y
el test ex ante de **Chow en `2016T3`** no detecta quiebre estructural
($F_{\text{HAC}} = 0,538$, $p = 0,587$). 3. **¿Por qué descartamos el
modelo dinámico `M4` (ARDL 1,1)?** Al incluir $g_{t-1}^{\text{desest}}$
y $\Delta u_{t-1}$ respetando el calendario ($N=74$), los rezagos no son
conjuntamente significativos al 5% ($p_{\text{Wald}} = 0,092$; efecto
inmediato `-0,1027` y efecto acumulado de largo plazo `-0,1255`). Como
`M2b_desest` ya está libre de autocorrelación residual, se retiene el
modelo estático por **parsimonia**.

## Verificación cruzada en EViews 12

Todo el trabajo fue replicado directamente en **EViews 12 (64-bit)**
mediante el script `okun_argentina.prg`, generando el workfile real
`okun_argentina_2004_2023.wf1`. La Tabla 5 muestra la comparación exacta
entre ambos programas:

| Modelo           | Tipo EE    |   N | Est. EViews | Est. R    | \|Diff\| | EE EViews | EE R   |
|:-----------------|:-----------|----:|:------------|:----------|:---------|:----------|:-------|
| M1_OLS           | OLS        |  76 | -0,014276   | -0,014276 | 4.04e-07 | 0,0121    | 0,0121 |
| M2a_OLS          | OLS        |  76 | -0,094054   | -0,094054 | 4.83e-07 | 0,0182    | 0,0182 |
| M2b_HC1          | HC1/White  |  76 | -0,060445   | -0,060445 | 3.99e-07 | 0,0216    | 0,0216 |
| M2b_desest_HC1   | HC1/White  |  76 | -0,108526   | -0,108526 | 2.87e-07 | 0,0217    | 0,0217 |
| M2b_desest_HAC   | HAC (bw=4) |  76 | -0,108526   | -0,108526 | 2.87e-07 | 0,0180    | 0,0185 |
| M3_pos_HAC       | HAC (bw=4) |  76 | -0,102774   | -0,102774 | 4.71e-07 | 0,0262    | 0,0260 |
| M3_neg_HAC       | HAC (bw=4) |  76 | -0,119268   | -0,119268 | 4.34e-07 | 0,0341    | 0,0332 |
| M4_desest_beta0  | HAC (bw=4) |  74 | -0,102727   | -0,102727 | 4.54e-07 | 0,0196    | —      |
| S1c_sin_covid    | HAC (bw=4) |  74 | -0,110574   | -0,110574 | 2.13e-07 | 0,0250    | 0,0259 |
| S3b_post2016     | HAC (bw=4) |  30 | -0,114961   | -0,114961 | 3.58e-07 | 0,0282    | 0,0283 |
| Replica_Fleisman | HC1/White  |  66 | -0,106627   | -0,106627 | 3.74e-07 | 0,0254    | 0,0254 |

Verificación cruzada numérica entre EViews 12 y R.

Como se observa, **todas las estimaciones puntuales, $N$, $R^2$ y
errores OLS/White (`HC1`) coinciden hasta el sexto decimal** (diferencia
máxima $< 5 \times 10^{-7}$). Las variaciones mínimas en los errores
`HAC (bw=4)` (máximo `0,00089`, p. ej. `0,0180` en EViews vs. `0,0185`
en R) obedecen al tratamiento interno de EViews sobre los huecos
muestrales frente al kernel estrictamente calendarizado de R, sin
alterar ninguna conclusión.

# Limitaciones honestas y guía de 10 preguntas difíciles en la defensa

## Cinco limitaciones que debés reconocer antes que te las marquen

1.  **No causalidad / simultaneidad:** MCO estima una asociación
    contemporánea condicional, sujeta a posible endogeneidad simultánea
    y variables omitidas (productividad, salarios reales, políticas
    activas).
2.  **Cobertura geográfica urbana:** La EPH cubre 28 aglomerados hasta
    `2006T2` y 31 desde `2006T3`, no el total nacional rural.
3.  **Calidad histórica `2007T2–2015T4` y hueco `2015T4–2016T1`:** Las
    reservas metodológicas oficiales del INDEC afectan la comparabilidad
    de nivel del tramo medio, aunque la submuestra limpia
    `2016T3–2023T4` confirma la pendiente.
4.  **Distorsión operativa `2020T2`:** La pandemia mezcló caída real del
    producto con encuesta telefónica, menor tasa de respuesta y caída de
    la PEA (desempleados que dejaron de buscar empleo).
5.  **Enfoque estrictamente agregado:** No captura heterogeneidad
    sectorial (que en Fleisman mostró mayor sensibilidad en Construcción
    y Hotelería que en Administración Pública).

## Respuestas modelo a 10 preguntas clásicas de una profesora de Econometría

1.  ***“¿Por qué no mantuvieron el VAR del borrador 2024?”***\
    Porque ni el borrador ni `tia 2.pdf` permitían reconstruir
    especificaciones ni muestras coherentes, el programa de TIA II (211)
    no exige VAR, y la literatura base (Fleisman, 2025; Magariños, 2018)
    muestra que MCO en primeras diferencias es más parsimonioso (70
    grados de libertad) y pasa todos los diagnósticos sin necesidad de
    rezagos dinámicos ($p_{\text{Wald}} = 0{,}092$ en `M4`).
2.  ***“¿Por qué 80 observaciones (76 en regresión) son
    suficientes?”***\
    Son 20 años completos de la única serie oficial trimestral homogénea
    base 2004 (`2004T1–2023T4`). Es una muestra mayor que la de Okun
    (1962), Fleisman (2025, $N=66$), Magariños (2018, $N=66$), Gulli
    ($N=55$) y Zanin (2021, $N \approx 23$), con más de 12 observaciones
    por parámetro estimado.
3.  ***“¿Por qué dejaron `2015T3` en la muestra principal si Fleisman
    declaró faltantes `2015T3–2016T1`?”***\
    Porque verificamos en la serie oficial publicada del INDEC/SSPM que
    `2015T3` (`5,9%`) sí fue difundido y los trimestres ausentes son
    `2015T4–2016T1` (por lo que también se excluye la diferencia
    `2016T2`). De todas formas, probamos la sensibilidad excluyendo
    también `2015T3` ($N=75$) y la pendiente casi no cambia (`-0,0619`
    vs. `-0,0604`).
4.  ***“¿Por qué usan PIB desestacionalizado pero dejan dummies
    trimestrales?”***\
    Porque la variable dependiente $\Delta u_t$ proviene de la EPH **sin
    desestacionalizar**, por lo que mantiene estacionalidad propia en
    `T2–T4` respecto de `T1` (`-1,09` a `-1,46 p.p.`, todas
    significativas). Quitar las dummies dejaría estacionalidad en los
    residuos.
5.  ***“¿Por qué `M3` (asimetría) usa PIB desestacionalizado?”***\
    Porque si definimos $\mathbf{1}(g_t < 0)$ sobre el PIB original,
    cada tercer trimestre (`T3`, caída post-cosecha de `T2`) quedaría
    clasificado como “contracción” aunque la economía esté creciendo en
    términos cíclicos. El PIB desestacionalizado aísla contracciones
    genuinas.
6.  ***“¿Por qué reportan `HC1` y no `HC3` cuando incluyen
    `d_covid`?”***\
    Porque una dummy de impulso unitaria en una sola observación
    (`2020T2`) produce *leverage* $h_{62} = 1$, haciendo indefinido el
    divisor $(1 - h_{62})^2 = 0$ de `HC3`. `HC1` coincide exactamente
    con el estimador robusto de White en EViews y Stata.
7.  ***“¿No es hacer trampa poner una dummy en `2020T2` para arreglar
    los tests?”***\
    No: fue preespecificada por el shock ASPO y el cambio operativo de
    encuesta documentado por el propio INDEC (noviembre 2020), y
    demostramos que al **eliminar directamente `2020T2` y el rebote
    `2020T3`** ($N=74$), la pendiente sigue siendo `-0,111`
    ($p < 0{,}001$).
8.  ***“¿Por qué cambia en `0,0005` el error HAC entre R (`0,0185`) y
    EViews (`0,0180`)?”***\
    Porque R usa nuestra matriz HAC calendarizada según la distancia
    real en el calendario (no tratando `2015T3` y `2016T3` como
    consecutivos), mientras EViews calcula su matriz sobre las
    observaciones activas de la muestra. La diferencia es inferior al
    milésimo de punto porcentual y no cambia ningún resultado.
9.  ***“Si $R^2_{\text{aj}} = 0{,}646$, ¿el PIB explica el 65% del
    desempleo?”***\
    Cuidado: explica el 64,6% de la varianza de los **cambios
    trimestrales** $\Delta u_t$, incluyendo el patrón estacional y el
    pulso de `2020T2`. Además, el no rechazo de tests diagnósticos
    (`BG`, `BP`, `JB`, `RESET`) no “prueba” que los supuestos se cumplan
    en la población, sino que no hay evidencia para rechazarlos.
10. ***“¿Cómo interpretan el umbral de crecimiento compatible con
    $\Delta u = 0$?”***\
    La fórmula $-\hat{\alpha}/\hat{\beta}$ en `M2b_desest` evalúa el
    intercepto condicionado al trimestre de referencia (`T1`,
    estacionalmente contractivo para el empleo), por lo que no debe
    interpretarse como crecimiento anual requerido ni confundirse con la
    regla aritmética $1/|\hat{\beta}|$ (que indicaría cuántos puntos
    adicionales de crecimiento serían necesarios, en promedio lineal,
    por cada punto de caída del desempleo).

# Referencias

<div id="refs" class="references csl-bib-body hanging-indent"
data-entry-spacing="0" data-line-spacing="2">

<div id="ref-ball2017" class="csl-entry">

Ball, L., Leigh, D., & Loungani, P. (2017). Okun’s Law: Fit at 50?
*Journal of Money, Credit and Banking*, *49*(7), 1413-1441.
<https://doi.org/10.1111/jmcb.12420>

</div>

<div id="ref-fernandez_simes_sf" class="csl-entry">

Fernández, R. A., & Simes, H. (s.f.). *Cumplimiento de la Ley de Okun en
la ciudad de Posadas utilizando modelos estáticos*. Centro de Estudios
de Energía para el Desarrollo, Universidad Nacional de Misiones.

</div>

<div id="ref-fleisman2025" class="csl-entry">

Fleisman, J. T. (2025). *Crecimiento y desempleo en Argentina: un
analisis sectorial de la Ley de Okun (2005–2021)* \[Tesis de maestría,
Universidad Torcuato Di Tella\].
<https://repositorio.utdt.edu/handle/20.500.13098/13557>

</div>

<div id="ref-gulli_sf" class="csl-entry">

Gulli, I. (s.f.). *Ley de Okun y Descomposición de las Fluctuaciones
Económicas*. Universidad Empresarial Siglo 21.

</div>

<div id="ref-indec2016_eph_anexo" class="csl-entry">

Instituto Nacional de Estadística y Censos. (2016a). *Consideraciones
sobre la revisión, evaluación y recuperación de la Encuesta Permanente
de Hogares (EPH). Anexo Informe de prensa, segundo trimestre de 2016*.
Instituto Nacional de Estadística y Censos (INDEC).
<https://www.indec.gob.ar/ftp/cuadros/sociedad/anexo_informe_eph_23_08_16.pdf>

</div>

<div id="ref-indec2016_cuentas" class="csl-entry">

Instituto Nacional de Estadística y Censos. (2016b). *Cuentas
nacionales: metodología de estimación. Base 2004 y serie a precios
constantes y corrientes* (Metodología INDEC N° 21). Instituto Nacional
de Estadística y Censos (INDEC).
<https://www.indec.gob.ar/ftp/cuadros/economia/metodologia_21_cuentas_nacionales.pdf>

</div>

<div id="ref-indec2019_eph_nota" class="csl-entry">

Instituto Nacional de Estadística y Censos. (2019). *Consideraciones
sobre la revisión, evaluación y recuperación de la EPH. Nota
metodológica actualizada para el uso de los datos a partir del primer
trimestre de 2019*. Instituto Nacional de Estadística y Censos (INDEC).
<https://www.indec.gob.ar/ftp/cuadros/sociedad/EPH_nota_metodologica_1_trim_2019.pdf>

</div>

<div id="ref-indec2020_eph_covid" class="csl-entry">

Instituto Nacional de Estadística y Censos. (2020). *EPH.
Consideraciones metodológicas sobre el tratamiento de la información del
segundo trimestre de 2020*. Instituto Nacional de Estadística y Censos
(INDEC).
<https://www.indec.gob.ar/ftp/cuadros/menusuperior/eph/EPH_consideraciones_metodologicas_2t20.pdf>

</div>

<div id="ref-knotek2007" class="csl-entry">

Knotek, E. S., II. (2007). How Useful Is Okun’s Law? *Economic Review*,
*92*(Q IV), 73-103.

</div>

<div id="ref-magarinos2018" class="csl-entry">

Magariños, N. A. (2018). *Un análisis conceptual y empírico de la Ley de
Okun para Argentina* \[Trabajo de grado\]. Universidad Nacional del Sur.

</div>

<div id="ref-newey1987" class="csl-entry">

Newey, W. K., & West, K. D. (1987). A Simple, Positive Semi-Definite,
Heteroskedasticity and Autocorrelation Consistent Covariance Matrix.
*Econometrica*, *55*(3), 703-708. <https://doi.org/10.2307/1913610>

</div>

<div id="ref-okun1962" class="csl-entry">

Okun, A. M. (1962). Potential GNP: Its Measurement and Significance.
*Proceedings of the Business and Economic Statistics Section of the
American Statistical Association*, 98-104.

</div>

<div id="ref-porrasarena2023_handbook" class="csl-entry">

Porras-Arena, M. S., & Martín-Román, Á. L. (2023a). Okun’s Law: The
Relationship Between Unemployment and Economic Growth. En K. F.
Zimmermann (Ed.), *Handbook of Labor, Human Resources and Population
Economics*. Springer. <https://doi.org/10.1007/978-3-319-57365-6_433-1>

</div>

<div id="ref-porrasarena2023_ilr" class="csl-entry">

Porras-Arena, M. S., & Martín-Román, Á. L. (2023b). The correlation
between unemployment and economic growth in Latin America – Okun’s law
estimates by country. *International Labour Review*, *162*(2), 171-198.
<https://doi.org/10.1111/ilr.12398>

</div>

<div id="ref-porrasarena2023_meta" class="csl-entry">

Porras-Arena, M. S., & Martín-Román, Á. L. (2023c). The heterogeneity of
Okun’s law: A metaregression analysis. *Economic Modelling*, *128*,
106490. <https://doi.org/10.1016/j.econmod.2023.106490>

</div>

<div id="ref-zanin2021" class="csl-entry">

Zanin, L. (2021). On the estimation of Okun’s coefficient in some
countries in Latin America: a comparison between OLS and GME estimators.
*Empirical Economics*, *60*(3), 1575-1592.
<https://doi.org/10.1007/s00181-019-01798-y>

</div>

</div>

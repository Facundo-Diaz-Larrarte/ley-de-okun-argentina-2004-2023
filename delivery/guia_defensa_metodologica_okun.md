# La idea detrás del trabajo: cómo lo hicimos, paso a paso
Facundo Díaz Larrarte, Alexis Eandi, Tomás Reinoso
2026-12-04

Este texto resume en lenguaje directo qué quisimos hacer en el trabajo,
cómo fuimos armando cada parte, qué herramientas usamos, por qué
elegimos esa bibliografía y qué encontramos al final.

## Qué quisimos hacer (la idea)

La idea central fue probar si en Argentina, entre 2004 y 2023, se cumple
la llamada Ley de Okun: ver si cuando la economía crece de un trimestre
al otro, la tasa de desempleo urbano baja, y medir cuánto baja. También
quisimos chequear una segunda pregunta: si el desempleo reacciona igual
cuando la economía cae que cuando crece.

El trabajo venía de un borrador de 2024 que intentaba usar un modelo VAR
y tenía 18 observaciones de corrección de la cátedra. Al revisarlo vimos
que mezclaba períodos distintos, faltaban archivos para reproducir los
números y el propio programa de TIA II (211) no pide un VAR. Por eso
decidimos empezar de cero con un diseño más simple, transparente y fácil
de defender.

## Cómo lo hicimos, paso a paso

1.  **Ordenamos el punto de partida.** Leímos el borrador de 2024, los
    comentarios de la docente y el programa de la materia. Con eso
    definimos responder las dos preguntas mediante regresiones lineales
    directas en lugar de reconstruir un VAR incompleto.
2.  **Limpiamos la bibliografía.** Revisamos los textos originales uno
    por uno. En ese chequeo detectamos un PDF anónimo armado con
    inteligencia artificial que mezclaba fórmulas y citas cruzadas
    falsas, así que lo dejamos afuera y nos quedamos solo con trabajos
    reales y verificables.
3.  **Descargamos y chequeamos los datos oficiales.** Bajamos del INDEC
    y de Datos Abiertos las series trimestrales de 2004 a 2023 (80
    trimestres): el PIB real (original y desestacionalizado) y la tasa
    de desocupación urbana de la EPH Continua. Como la serie histórica
    venía en otro portal, la cruzamos contra el cuadro oficial publicado
    por el INDEC entre 2016 y 2023 y comprobamos que coincidían casi al
    centésimo (la diferencia máxima fue de 0,04 puntos porcentuales, por
    redondeo).
4.  **Respetamos el hueco de la EPH sin inventar datos.** Entre fines de
    2015 y principios de 2016 faltan dos trimestres (2015T4 y 2016T1)
    por la emergencia estadística. En lugar de rellenarlos con promedios
    inventados en la base principal, dejamos ese espacio vacío y
    evitamos restar trimestres que no fueran seguidos. Así nos quedaron
    76 cambios trimestrales reales.
5.  **Armamos los modelos de menor a mayor complejidad.** Empezamos con
    una regresión simple sin controles, que daba casi plana porque el
    PIB original sube y baja fuerte según la época del año. Luego
    agregamos controles por trimestre, después aislamos el golpe
    excepcional de la cuarentena en el segundo trimestre de 2020 y
    finalmente usamos el PIB desestacionalizado para ver el movimiento
    económico real limpio de estacionalidad. Con ese modelo también
    probamos si había asimetría entre subas y bajas del PIB, y si hacía
    falta sumar trimestres anteriores.
6.  **Verificamos que el resultado se sostenga.** Volvimos a correr el
    modelo sacando la pandemia, probando solo el tramo limpio de 2016 a
    2023, replicando el ejercicio exacto de Fleisman (2025) y repitiendo
    todas las cuentas en EViews 12 para asegurarnos de que R y EViews
    dieran los mismos números.

## La metodología, explicada en simple

Para que la relación entre actividad y desempleo sea limpia, tomamos
cuatro decisiones básicas:

- **Trabajar con cambios trimestrales, no con niveles.** En vez de
  comparar el nivel del PIB con el nivel de desempleo, medimos cuánto
  creció el PIB respecto del trimestre anterior (en porcentaje) y cuánto
  cambió la tasa de desempleo (en puntos porcentuales). Si se usan
  niveles acumulados en series que tienen tendencia, es fácil encontrar
  relaciones falsas; al mirar cambios de un trimestre a otro, ese
  problema desaparece.
- **Usar Mínimos Cuadrados Ordinarios (MCO).** Es la regresión estándar
  que busca la línea promedio entre el crecimiento del PIB y el cambio
  del desempleo. Con 76 observaciones reales deja bastante margen
  estadístico para estimar pocos parámetros y permite comparar directo
  nuestro número con el de otros estudios argentinos.
- **Usar PIB desestacionalizado, pero dejar controles por trimestre.**
  La actividad económica argentina tiene saltos muy marcados según la
  estación (por ejemplo, en el segundo trimestre por la cosecha). Si se
  usa el PIB original sin desestacionalizar, ese sube y baja tapa el
  efecto del ciclo económico. Por otro lado, mantenemos controles para
  cada trimestre porque la tasa de desempleo de la EPH sí tiene
  estacionalidad propia (suele subir en el primer trimestre y bajar en
  los siguientes).
- **Separar el segundo trimestre de 2020 y usar errores robustos de
  White:** Durante el aislamiento de 2020 cayeron juntas la actividad y
  la forma presencial de hacer la encuesta del INDEC (que pasó a ser
  telefónica). Poner un indicador específico para ese trimestre evita
  que un evento único distorsione el promedio de 20 años. Además,
  estimamos por Mínimos Cuadrados Ordinarios (OLS) y verificamos los
  errores estándar con la corrección robusta de White (`HC1`) junto con
  el test de heterocedasticidad de White.

## Qué herramientas usamos

- **Portales oficiales del INDEC y Datos Abiertos:** de ahí bajamos las
  planillas y archivos originales de PIB y EPH, que quedaron guardados
  sin tocar como respaldo.
- **R (versión 4.6.2):** fue la herramienta principal para limpiar las
  series, armar la base final, hacer las pruebas estadísticas, estimar
  todos los modelos y dibujar los gráficos. Todo el proceso quedó
  ordenado en scripts numerados (`R/00_setup.R` a
  `R/10_verify_eviews.R`) que se ejecutan en cadena con `run_all.R`.
- **EViews 12:** lo usamos como segundo control independiente
  (`okun_argentina.prg` y `okun_argentina_2004_2023.wf1`) para confirmar
  que las estimaciones coincidieran en el programa que suele usar la
  cátedra.
- **Quarto y LaTeX (MiKTeX):** con esto generamos los PDF finales
  leyendo los resultados directamente desde R, sin copiar números a
  mano.

## Por qué usamos esta bibliografía

Cada autor o documento cumple un papel concreto en el trabajo:

- **Okun (1962)** es el estudio original que plantea esta regularidad
  entre crecimiento y desempleo.
- **Fleisman (2025)** es nuestra referencia principal para Argentina
  porque también trabaja con datos trimestrales y MCO. Nos sirvió para
  replicar su resultado como chequeo y mejorar dos puntos: no inventar
  datos en el hueco de 2015-2016 dentro de la muestra principal y medir
  la asimetría con PIB desestacionalizado.
- **Magariños (2018)** analiza Argentina y muestra que trabajar en
  primeras diferencias funciona mejor estadísticamente que usar filtros
  de tendencia, además de advertir sobre los problemas de medición del
  INDEC entre 2007 y 2015.
- **Zanin (2021)**, **Gulli (s.f.)** y **Fernández & Simes (s.f.)** nos
  dan referencias previas de Argentina y América Latina para comparar
  órdenes de magnitud, teniendo en cuenta que los estudios con datos
  anuales suelen dar coeficientes más grandes porque acumulan ajustes de
  todo el año.
- **Ball et al. (2017)**, **Knotek (2007)** y **Porras-Arena &
  Martín-Román (2023a)** (Porras-Arena & Martín-Román, 2023b) aportan la
  referencia internacional y explican por qué en economías como la
  argentina, con mucha informalidad y autoempleo, el desempleo abierto
  reacciona menos que en países desarrollados.
- **Las notas técnicas del INDEC** (Instituto Nacional de Estadística y
  Censos, 2016, 2019, 2020) respaldan oficialmente cómo tratamos el
  hueco de 2015-2016, los cambios de cobertura de la EPH y la encuesta
  telefónica durante la pandemia.

### Comparación a fondo con nuestros dos antecedentes principales: Fleisman (2025) y Magariños (2018)

**¿Llegan a la misma conclusión?** Sí. En los tres estudios la Ley de
Okun se cumple en Argentina (existe una relación negativa y
estadísticamente significativa entre crecimiento del PIB y cambio del
desempleo), pero con una sensibilidad moderada frente al `-0,40`
habitual de economías desarrolladas.

**Fleisman (2025) (Tesis de Maestría, Universidad Torcuato Di Tella):**

- **Qué hizo y qué encontró:** analizó Argentina en frecuencia
  trimestral (`2005T1-2021T2`, `N = 66`) usando MCO con dummies
  trimestrales y errores robustos de White, además de desagregar por
  ramas de actividad. A nivel agregado encontró `-0,107` (casi idéntico
  a nuestro `-0,109`) y tampoco halló asimetría entre expansiones y
  contracciones.
- **Para qué nos sirvió:** fue nuestra base metodológica de partida y
  nos permitió validar la construcción de datos replicando su ventana
  exacta (`-0,107`).
- **En qué se diferencia y qué mejoramos:**
  1.  **Ventana más larga:** su tesis llega hasta mediados de 2021
      (`N = 66`); nuestro trabajo cubre 20 años completos (`2004-2023`,
      `N = 76` cambios reales).
  2.  **Sin imputación en el modelo principal:** Fleisman rellenó el
      hueco `2015T3-2016T1` con una media móvil; nosotros respetamos el
      hueco oficial `2015T4-2016T1` sin inventar datos y dejamos su
      imputación solo como prueba de sensibilidad.
  3.  **PIB desestacionalizado y `D_COVID` (bajan la colinealidad):**
      ella trabajó con PIB original y sin dummy para `2020T2`. Con PIB
      original el VIF máximo subía a `5,06` en `M2a` y `7,07` en `M2b`,
      porque los saltos estacionales del PIB original se superponían con
      `D_T2` y `D_T3`. Al pasar al PIB desestacionalizado y sumar
      `D_COVID` en `M2b_desest`, **el VIF bajó a `1,63`** y el modelo
      superó el test de heterocedasticidad de White (`p =` `0,178`).
  4.  **Asimetría bien especificada:** en su tabla de asimetría quitó
      las dummies trimestrales (su $R^2$ cayó de `0,527` a `0,024`),
      clasificó recesiones sobre el PIB sin desestacionalizar y no
      reportó un test de Wald. Nosotros mantuvimos las dummies, usamos
      PIB desestacionalizado y aplicamos Wald formal.
  5.  **Alcance agregado:** ella también estimó efectos por sector
      económico; nuestro estudio se concentra en el agregado nacional
      urbano.

**Magariños (2018) (Trabajo de grado, Universidad Nacional del Sur):**

- **Qué hizo y qué encontró:** estudió Argentina en datos semestrales
  (`1980S1-2013S1`, `N = 66`) comparando primeras diferencias, brechas
  (filtro HP) y tendencia con MCO y errores de White. En primeras
  diferencias obtuvo `-0,16` para `1980-1991` y `2003-2013` (y `-0,34`
  durante la convertibilidad `1992-2002`).
- **Para qué nos sirvió:** demostró que solo el modelo en primeras
  diferencias supera la prueba de autocorrelación (las brechas y
  tendencias fallan) y advirtió explícitamente sobre las reservas
  estadísticas del INDEC entre `2007` y `2015`.
- **En qué se diferencia del nuestro:**
  1.  **Frecuencia semestral y período anterior:** trabaja en semestres
      entre `1980` y `2013`; como un semestre acumula más ajustes
      laborales que un trimestre, su `-0,16` es algo mayor en magnitud
      que nuestro `-0,11` trimestral.
  2.  **Empalmes y controles:** tuvo que empalmar la vieja EPH puntual
      con la EPH Continua y usar PIB base 1993 con dummies de crisis
      históricas (`1995`, `1992-2002`, cambio de EPH `2003`), sin
      dummies estacionales ni pandemia. Nosotros trabajamos con series
      homogéneas `2004-2023` (PIB base 2004 y EPH Continua) controlando
      estacionalidad trimestral y `2020T2`.

**En una frase:** llegamos a la misma conclusión que ambos (la Ley de
Okun se cumple en Argentina con una sensibilidad baja), replicamos casi
al milésimo el `-0,107` de Fleisman, tomamos de Magariños el respaldo
para usar primeras diferencias y actualizamos la estimación a
`2004-2023` sin imputar huecos, con PIB desestacionalizado y controlando
la pandemia.

## El resultado

El resultado principal es claro y estable: **en Argentina existe una
relación inversa entre crecimiento y desempleo, pero es moderada.** En
nuestro modelo principal sobre los 76 trimestres reales, por cada 1%
adicional de crecimiento trimestral del PIB desestacionalizado, la tasa
de desocupación baja en promedio unos **0,11 puntos porcentuales**
(exactamente -0,109). Junto con los controles trimestrales y el salto de
la pandemia, el modelo explica alrededor del 65% de las variaciones
trimestrales del desempleo.

Cuando revisamos si el desempleo reacciona distinto en subas que en
caídas del PIB, **no encontramos asimetría**: la pendiente estimada en
expansiones (-0,103) y en contracciones (-0,119) es estadísticamente
indistinguible ($p = 0,77$). Tampoco hizo falta agregar rezagos de
trimestres anteriores porque no mejoran de forma significativa el
ajuste.

Además, el resultado se mantuvo casi idéntico en todos los controles: al
sacar los trimestres de pandemia (-0,111), al mirar solo el período
limpio 2016-2023 (-0,115), al replicar el cálculo exacto de Fleisman
(-0,107) y al correr las mismas regresiones en EViews 12.

En términos económicos, ese `-0,11` es bastante más chico que el `-0,40`
habitual en países desarrollados. Esto tiene sentido en el mercado
laboral argentino: cuando la actividad cae, buena parte del ajuste no
pasa por despidos que vayan directo al desempleo abierto, sino por
trabajo informal, cuentapropismo de refugio, reducción de horas o
personas que dejan de buscar empleo. Como límite honesto del trabajo, la
EPH cubre aglomerados urbanos (no el total rural del país) y la
regresión mide una asociación estadística promedio, no una relación
automática de causa y efecto.

## Guía práctica de EViews: archivos, variables y cómo leer cada test

Esta sección sirve como mapa rápido para abrir la carpeta `eviews/` y
explicar en vivo qué muestra cada archivo, qué variables hay adentro del
workfile y cómo interpretar los números de cada prueba.

### Qué es cada archivo de la carpeta `eviews/`

- **`okun_argentina_2004_2023.wf1`:** es el workfile principal para
  abrir en EViews 12. Adentro ya están cargadas las series, los modelos
  estimados, los tests congelados y los gráficos listos para mostrar.
- **`okun_argentina.prg`:** es el programa con los comandos de EViews
  que construyó el `.wf1` desde cero. Sirve para que cualquiera pueda
  volver a correr todo el análisis con un clic.
- **`okun_argentina_eviews.csv` y `okun_argentina_eviews.xlsx`:** son la
  base limpia de 2004T1 a 2023T4 que importa EViews. El `.csv` es el que
  lee el programa y el `.xlsx` permite revisar los datos cómodamente en
  Excel.
- **`eviews_resultados.csv` y `comparacion_r_vs_eviews.csv` (en
  `delivery/eviews/`):** el primero resume los 11 modelos estimados en
  EViews y el segundo los cruza contra R para confirmar que ambos
  programas arrojan los mismos coeficientes.
- **`eviews_run.log`, `run_eviews_com.ps1` y
  `okun_argentina_2004_2023.~f1`:** son archivos técnicos de ejecución
  automática (el registro de corrida, el lanzador en PowerShell y un
  respaldo temporal de EViews). No hace falta abrirlos para explicar el
  trabajo.

### Qué variables hay adentro del workfile (`.wf1`)

Al abrir `okun_argentina_2004_2023.wf1` aparecen dos grupos de series:

- **Series importadas desde la base limpia:** `pib_real` (PIB original a
  precios de 2004), `pib_desest` (PIB desestacionalizado), `desempleo`
  (tasa de desocupación real de la EPH, con celdas vacías en 2015T4 y
  2016T1), `desempleo_imp` (versión con ese hueco imputado, usada solo
  para replicar exactamente a Fleisman), `d_t2`, `d_t3` y `d_t4`
  (variables indicadoras para los trimestres 2, 3 y 4, dejando el
  trimestre 1 como base), `d_covid` (vale 1 solo en 2020T2) y `d_post16`
  (vale 1 desde 2016T3 para probar si hubo quiebre estructural).
- **Series calculadas dentro de EViews:** `ln_pib_real` y
  `ln_pib_desest` (logaritmos del PIB para probar estacionariedad),
  `g_pib` y `g_pib_desest` (crecimiento porcentual trimestral del PIB),
  `delta_u` y `delta_u_imp` (cambio trimestral de la tasa de desempleo
  en puntos porcentuales), y `g_pos_desest` junto con `g_neg_desest`
  (que separan los trimestres de crecimiento positivo y negativo para
  chequear asimetría).

**Cómo funcionan las dummies (`D_`) y por qué se usan:**

Todas las variables `D_` son binarias: solo valen `1` o `0`.

- **`D_T2`, `D_T3` y `D_T4` (en todos los años de 2004 a 2023):** `D_T2`
  vale `1` en todos los segundos trimestres (`2004Q2`, `2005Q2` hasta
  `2023Q2`) y `0` en el resto; `D_T3` vale `1` en todos los terceros
  trimestres de 2004 a 2023; `D_T4` vale `1` en todos los cuartos
  trimestres de 2004 a 2023. Se repiten todos los años porque capturan
  la estacionalidad fija del desempleo de la EPH (que no viene
  desestacionalizado).
- **Por qué no existe `D_T1`:** cuando `D_T2`, `D_T3` y `D_T4` valen `0`
  al mismo tiempo, el modelo ya identifica al Trimestre 1 (que queda
  absorbido en la constante `C`). Agregar una cuarta dummy `D_T1` junto
  con `C` generaría multicolinealidad perfecta (trampa de las variables
  ficticias) e impediría estimar la regresión.
- **`D_COVID`:** vale `1` únicamente en `2020Q2` y `0` en los otros 79
  trimestres. Se incluye para aislar el golpe único del aislamiento y la
  encuesta telefónica del INDEC sin deformar el promedio de 20 años.
- **`D_POST16` (usada solo en `eq_chow_2016t3`):** vale `1` desde
  `2016Q3` hasta `2023Q4` y `0` entre `2004Q1` y `2016Q2`, para evaluar
  si cambió la relación tras el reinicio de la EPH en 2016.

### Qué modelos (`eq_`) abrir y cómo leer los números

**Mapa corto para no perderse con los nombres:**

- **Los 4 escalones hasta el modelo principal:** `M1` (PIB original sin
  controles, casi plano por la estacionalidad), `M2a` (agrega dummies
  trimestrales y aparece la relación negativa), `M2b` (agrega `D_COVID`
  en 2020T2) y **`M2b_desest` (el modelo principal:** igual que `M2b`
  pero con PIB desestacionalizado; es el más limpio y pasa todos los
  tests).
- **Dos preguntas extra:** `M3` (prueba si cambia la pendiente entre
  subas y caídas: no) y `M4` (prueba si hacen falta rezagos del
  trimestre anterior: no).
- **Tres pruebas de respaldo (el mismo modelo en recortes):** `S1c` (sin
  2020T2-2020T3), `S3b` (solo 2016T3-2023T4) y `Replica_Fleisman`
  (período 2005T1-2021T2 con la imputación de Fleisman).

**Qué diferencia hay entre `_ols` y `_white`:**

En `eq_m2b_desest_ols` y `eq_m2b_desest_white`, la pendiente es
**exactamente la misma** (`-0,109`) y en ambos `Prob.` es menor a
`0,001`. Solo cambia el cálculo del error estándar (`Std. Error`):

- **`_ols` (MCO clásico, `0,0248`):** es la fórmula estándar de
  regresión; supone varianza constante de los errores
  (homocedasticidad).
- **`_white` (`HC1` robusto, `0,0217`):** protege los errores estándar
  frente a posible heterocedasticidad (distinta dispersión de los
  errores entre épocas); coincide exactamente con el ajuste robusto
  usado por Fleisman (2025).

Los demás objetos `eq_` son chequeos de respaldo: `eq_m3_asym_white`
(asimetría entre subas y bajas), `eq_m4_dyn_white` (modelo dinámico con
rezagos), `eq_chow_2016t3` (quiebre desde 2016T3), `eq_s1c_sin_covid`
(muestra sin 2020T2-T3), `eq_s3b_post2016` (solo tramo 2016T3-2023T4) y
`eq_replica_fleisman` (réplica 2005T1-2021T2 con la imputación de
Fleisman). Además, R y EViews 12 coinciden prácticamente exactos tanto
en los coeficientes como en los errores estándar (`OLS` y `White`).

**Lectura fila por fila de `eq_m2b_desest_white` (y
`eq_m2b_desest_ols`):**

- **`C` (constante) = `+0,816` (`Prob. < 0,001`):** valor de referencia
  del Trimestre 1 (sin COVID) cuando el PIB no crece (`0%`). Refleja que
  en un primer trimestre con crecimiento cero el desempleo tiende a
  subir unos `0,82` p.p. por estacionalidad.
- **`G_PIB_DESEST` = `-0,109` (`Prob. < 0,001`):** es el coeficiente de
  Okun. Por cada `1%` adicional de crecimiento trimestral del PIB
  desestacionalizado, el desempleo baja en promedio `0,11` p.p. La regla
  de lectura es directa: si `Prob.` es menor a `0,05`, la relación es
  estadísticamente significativa; si fuera mayor a `0,05`, no se podría
  descartar que el efecto sea cero.
- **`D_T2` = `-1,090` (`Prob. < 0,001`):** en el segundo trimestre, a
  igual crecimiento del PIB, el cambio del desempleo es `1,09` p.p. más
  bajo que en el primero.
- **`D_T3` = `-1,092` (`Prob. < 0,001`):** en el tercer trimestre es
  `1,09` p.p. más bajo que en el primero.
- **`D_T4` = `-1,461` (`Prob. < 0,001`):** en el cuarto trimestre es
  `1,46` p.p. más bajo que en el primero (estacionalmente el más
  favorable para el empleo).
- **`D_COVID` = `+1,402` (`Prob. < 0,001`):** salto extra de `1,40` p.p.
  en `2020Q2` por encima de lo que ya explicaba la caída del PIB.
- **Al pie de la tabla:** `Included observations = 76` (cambios
  trimestrales reales, sin inventar el hueco `2015T4-2016T1`) y
  `Adjusted R-squared` = `0,646` (el modelo explica el `64,6`% de las
  variaciones trimestrales del desempleo).

### Qué mide cada test (`tab_`) y cómo interpretar el resultado

- **Estacionariedad ADF (`tab_adf_lnpib`, `tab_adf_gpib_d`,
  `tab_adf_du_sega`, `tab_adf_du_segb`):** evalúa si la serie tiene una
  tendencia inestable (raíz unitaria) que pueda generar correlaciones
  falsas. Si `Prob.` es mayor a `0,05`, la serie no es estacionaria; si
  es menor a `0,05`, se rechaza la raíz unitaria y es apta para
  regresar. Por eso el PIB en nivel (`tab_adf_lnpib`) da no
  estacionario, mientras que los cambios trimestrales (`g_pib_desest` y
  `delta_u` evaluados por separado antes y después del hueco 2015-2016)
  sí dan estacionarios.
- **Autocorrelación de Breusch-Godfrey (`tab_diag_bg1` a 1 rezago y
  `tab_diag_bg4` a 4 rezagos):** revisa si el error de un trimestre
  queda conectado con el trimestre siguiente o con el mismo trimestre
  del año anterior. Si `Prob.` da menor a `0,05`, hay señal de
  autocorrelación (indicaría que falta estacionalidad o dinámica y los
  errores comunes no serían confiables). Si da mayor a `0,05`, no
  aparece evidencia de autocorrelación. En nuestro modelo principal da
  bien arriba de `0,05` (en R: `p =` `0,25` a 1 rezago y `0,32` a 4
  rezagos).
- **Heterocedasticidad con Test de White (`tab_diag_white`) y
  Breusch-Pagan-Godfrey (`tab_diag_bp`):** comprueban si la dispersión
  de los errores cambia a lo largo de la muestra según el nivel de
  crecimiento o el trimestre. Si `Prob.` da menor a `0,05`, hay
  evidencia de heterocedasticidad: la pendiente estimada sigue
  sirviendo, pero los errores estándar clásicos de MCO pierden precisión
  y corresponde usar errores robustos de White (`HC1`). Si da mayor a
  `0,05`, no hay evidencia de heterocedasticidad. En nuestro modelo
  principal `M2b_desest`, tanto White (`p =` `0,18`) como Breusch-Pagan
  (`p =` `0,17`) dan arriba de `0,05` (sin señal de problema), e igual
  reportamos los errores robustos de White como respaldo. (En cambio,
  cuando usábamos PIB original en `M2b`, el test de White sí alertaba
  heterocedasticidad al 5%: `p = 0,046`).
- **Normalidad de residuos Jarque-Bera (`tab_diag_jb`):** verifica si
  los residuos se distribuyen de forma aproximadamente normal, sin picos
  extremos que distorsionen las pruebas. Si `Probability` es menor a
  `0,05`, hay desvíos fuertes de normalidad (como ocurría en `M1` antes
  de controlar la estacionalidad y la pandemia); si es mayor a `0,05`,
  no hay evidencia contra la normalidad. En nuestro modelo da `p =`
  `0,81`.
- **Especificación lineal RESET (`tab_diag_reset`):** evalúa si falta
  alguna relación no lineal o si la forma recta del modelo está mal
  planteada. Si `Prob.` es menor a `0,05`, habría señal de mala
  especificación; si es mayor a `0,05`, no hay evidencia de error
  funcional. En nuestro modelo da `p =` `0,62`.
- **Multicolinealidad VIF (`tab_diag_vif`):** en la columna
  `Centered VIF` muestra qué tan correlacionadas están entre sí las
  variables explicativas (lo que vuelve imprecisos los coeficientes).
  Valores arriba de `5` o `10` son señal de alerta: cuando usábamos el
  PIB original (`M2b`), el VIF máximo subía a `7,07` porque el salto
  estacional del PIB se solapaba con las dummies trimestrales; al pasar
  al PIB desestacionalizado baja a `1,63`, descartando colinealidad
  problemática.
- **Pruebas de Wald (`tab_wald_asym`, `tab_wald_m4`, `tab_wald_chow`):**
  en todas se mira `Prob.`; si es menor a `0,05` se rechaza la hipótesis
  puesta a prueba, y si es mayor a `0,05` no hay evidencia para
  rechazarla.
  - `tab_wald_asym` (`c(2)=c(3)`): evalúa si la pendiente cuando el PIB
    sube es igual a cuando cae (`p =` `0,77` en R, sin evidencia de
    asimetría).
  - `tab_wald_m4` (`c(3)=0, c(4)=0`): evalúa si los rezagos de PIB y
    desempleo aportan en conjunto (`p =` `0,25` en R, por lo que no hace
    falta complicar el modelo).
  - `tab_wald_chow` (`c(3)=0, c(4)=0`): evalúa si hubo un quiebre
    estructural desde 2016T3 (`p =` `0,67` en R, sin señal de cambio de
    pendiente).
- **Tabla resumen (`tab_comparacion_r`):** concentra en una sola vista
  los 11 modelos estimados dentro del workfile.

### Gráficos (`graf_`) y recorrido rápido para mostrar en vivo

Dentro del workfile también quedaron guardados tres gráficos:
`graf_pib_desest` (evolución del PIB desestacionalizado),
`graf_desempleo` (tasa de desocupación con el corte visible en
2015T4-2016T1) y `graf_dispersion_okun` (nube de puntos entre
crecimiento del PIB y cambio del desempleo con la recta negativa). Para
mostrar lo central en cuatro clics: abrir
`okun_argentina_2004_2023.wf1`, mostrar `graf_dispersion_okun`, abrir
`eq_m2b_desest_white` (y `eq_m2b_desest_ols`), repasar `tab_diag_white`
y los demás `tab_diag_*`, y cerrar con `tab_wald_asym`.

## Referencias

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

Instituto Nacional de Estadística y Censos. (2016). *Consideraciones
sobre la revisión, evaluación y recuperación de la Encuesta Permanente
de Hogares (EPH). Anexo Informe de prensa, segundo trimestre de 2016*.
Instituto Nacional de Estadística y Censos (INDEC).
<https://www.indec.gob.ar/ftp/cuadros/sociedad/anexo_informe_eph_23_08_16.pdf>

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

<div id="ref-zanin2021" class="csl-entry">

Zanin, L. (2021). On the estimation of Okun’s coefficient in some
countries in Latin America: a comparison between OLS and GME estimators.
*Empirical Economics*, *60*(3), 1575-1592.
<https://doi.org/10.1007/s00181-019-01798-y>

</div>

</div>

# Backlog ejecutable y criterios de aceptación
Estado inicial: planificación terminada; ejecución empírica no iniciada. Registrar fecha, evidencia, responsable y estado en `progress.md`. Cada tarea depende de las anteriores salvo indicación.

| ID | Tarea | Dependencia | Criterio verificable |
|---|---|---|---|
| T00 | Inicializar proyecto, inventario, entorno | — | 9 PDFs presentes, R/Quarto verificados, README, log |
| T01 | Recuperar borrador y devoluciones | T00 | Tabla por página: conservar/corregir/descartar, comentarios verificados |
| T02 | Matriz bibliográfica y fuentes adicionales | T00 | Metadatos y páginas comprobados; bib preliminar |
| T03 | Confirmar pregunta, hipótesis, alcance | T01–02 | Protocolo y pendientes de consigna registrados |
| T04 | Descargar PIB y EPH | T00 | Archivos raw y manifiesto de fuentes, sin alteraciones |
| T05 | Auditar cobertura, unidades y revisiones | T04 | Tabla de disponibilidad por trimestre, notas oficiales y faltantes |
| T06 | Fijar muestra, estacionalidad y política de faltantes | T03, T05 | Decisión razonada anterior a estimaciones; si cambio material, consultar usuario |
| T07 | Implementar importación y limpieza | T06 | Calendario único, tipos correctos, pruebas de rango y duplicados |
| T08 | Transformaciones y flags | T07 | CSV final, verificación manual de 3 trimestres y huecos, diccionario |
| T09 | Descriptivos y visualizaciones | T08 | 4 gráficos reales con fuente/unidad y tabla de resumen |
| T10 | Estacionariedad y temporalidad | T08–09 | ADF/KPSS justificados, registro de rezagos y limitaciones |
| T11 | M1, M2a y M2b | T10 | Objetos y tabla reproducible, muestra común y N |
| T12 | Asimetría M3 | T11 | Pendientes e IC, Wald, clasificación del signo defendible |
| T13 | Diagnósticos y robustez | T11–12 | Tabla de pruebas, tratamiento de huecos, sensibilidad, HAC si válido |
| T14 | Dinámica opcional y selección final | T13 | Decisión explícita, no p-hacking; M4 solo si necesario |
| T15 | Interpretación y antecedentes | T14 | Respuesta a hipótesis, magnitud/unidades, no causalidad injustificada |
| T16 | Redactar informe Quarto | T15 | Texto completo en español, figuras/tablas generadas, bibliografía |
| T17 | Anexo técnico y README | T16 | Datos, scripts, versiones, pruebas y comandos documentados |
| T18 | QA independiente | T17 | Reejecución desde raw, coherencia numérica, citas y revisión visual |
| T19 | Entrega | T18 | PDF ~10 páginas, fuentes, código/datos, limitaciones y checklist final |

## Puertas y gestión de bloqueos
G1 (T06): datos verificables, período defendible, consigna revisada. G2 (T14): estimaciones ejecutadas realmente, selección defendible. G3 (T18): reproducibilidad y consistencia editorial. Si falta un archivo oficial, probar repositorios oficiales, registrar enlaces fallidos y no sustituir sin justificar. Si R no está disponible, preparar scripts y mover ejecución a entorno R real; no sustituir resultados por ejemplos. Si VAR obligatorio, replanificar método con muestra y diagnóstico adecuados. Si informe no cabe en 10 páginas, mover tests secundarios a anexos, no borrar limitaciones.

## Checklist final
- [ ] Todas las afirmaciones cuantitativas provienen de archivos o salidas verificadas.
- [ ] Muestras, unidades y fechas coinciden entre título, texto, tablas y código.
- [ ] Datos faltantes, cambios de cobertura, COVID y período de reservas del INDEC se explican.
- [ ] Hipótesis respondidas sin confundir no rechazo con prueba de verdad.
- [ ] Resultados desfavorables y limitaciones preservados.
- [ ] Figuras legibles, con unidades, leyendas y fuente.
- [ ] Referencias cruzadas, bibliografía APA y autoría correcta.
- [ ] PDF renderizado y revisado página por página, ~10 páginas según consigna.
- [ ] Código ejecutado y salida regenerada; README probado.
- [ ] Anexos y paquete de entrega completos; no hay placeholders ni cifras ilustrativas.

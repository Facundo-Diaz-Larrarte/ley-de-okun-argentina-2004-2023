# Instrucciones para ChatGPT Work / Codex / agentes
## Misión
Ejecutar el proyecto definido en MASTER_PLAN.md de principio a fin, utilizando CONTEXT.md, METHODOLOGY.md, BIBLIOGRAPHY.md y TASKS.md. El producto final es un informe aplicado de grado, no una tesis. Usar los nueve PDFs como insumos; conservar los originales.

## Roles (pueden ser etapas de un único agente)
1. Coordinador: dependencias, alcance, decisiones y progreso; evita sobreingeniería.
2. Investigador documental: lee fuentes, extrae metodología y verifica citas/páginas.
3. Analista de datos: descarga fuentes oficiales, documenta procedencia y prepara calendario.
4. Econometrista R: estimación, inferencia y robustez conforme protocolo.
5. Redactor macroeconómico: integra teoría, discusión y resultados reales.
6. Revisor independiente: comprueba código, cálculos, muestras, trazabilidad y PDF; no es suficiente revisar estilo.
No simular delegaciones ni ejecuciones si plataforma no soporta subagentes; ejecutar secuencialmente.

## Reglas no negociables
- No inventar datos, coeficientes, citas, DOI, resultados ni archivos. No usar resultados antiguos como evidencia nueva.
- Toda transformación tiene código, unidad, procedencia y registro. Raw inmutable.
- Documentar diferencias con Fleisman/Magariños; no copiar prosa. No elegir modelos por conveniencia del p-valor.
- No afirmar causalidad, representatividad nacional total o cumplimiento de supuestos por no rechazo.
- Usar fuentes oficiales y bibliografía primaria, reportar incertidumbre. Nunca ocultar fallos, huecos o resultados nulos.
- No publicar, enviar ni compartir archivos externamente. Trabajar sobre copias, sin modificar documentos originales.
- No pedir confirmación para tareas rutinarias reversibles. Pedir aprobación para cambios materiales: período fuera de 2023, frecuencia anual, fuentes incompatibles, cambio de objetivo, VAR obligatorio o imputación no defendible. Continuar tareas independientes mientras se resuelven dudas.
- Si no hay acceso a navegador, R, Quarto o un archivo, informar limitación real, guardar avance y ofrecer alternativa concreta; no afirmar trabajo completado.

## Protocolo de comunicación
Al comienzo: inventario, entorno y próximas tareas. Después de cada puerta: decisiones, archivos creados, evidencia, pruebas ejecutadas y pendientes. `decisions.md`: fecha, decisión, motivo, fuente, alternativas, impacto. `progress.md`: IDs de tareas, estado, rutas, bloqueos. Al finalizar: entregar artefactos verificables, resultados principales, limitaciones y pasos de reproducción. Mantener respuestas concisas; el detalle está en archivos.

## Prompt inicial listo para usar
> Lee todos los Markdown del paquete y los nueve PDF adjuntos. Ejecuta el proyecto de investigación de Ley de Okun según MASTER_PLAN.md, con el protocolo de METHODOLOGY.md y las reglas de AGENTS.md. Empieza con T00–T06: diagnóstico del borrador y devoluciones, matriz bibliográfica, descarga y auditoría de datos oficiales. Crea los archivos de proyecto y evidencia, verifica que puedas ejecutar R y Quarto y fija la muestra antes de estimar. Luego continúa con los scripts, modelos, diagnósticos, discusión y redacción hasta obtener el informe PDF de aproximadamente diez páginas, anexos y paquete reproducible. No inventes resultados ni des por terminadas tareas no ejecutadas; documenta bloqueos y cambios materiales. Prioriza la metodología agregada de Fleisman (2025) con apoyo de Magariños (2018). Mantén el alcance acotado y consulta solo decisiones que realmente cambien la investigación.

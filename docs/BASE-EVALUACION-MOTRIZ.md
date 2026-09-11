# Base de observación motriz y seguimiento educativo

Investigación y decisiones de implementación: 11 de septiembre de 2026.

## Qué incorpora esta versión

La plataforma separa una biblioteca de referencias de cinco fichas originales de observación educativa: motricidad gruesa (6 ítems), motricidad fina (3), equilibrio (3), orientación espacial y lateralidad (3), y coordinación bilateral (3). Son 18 tareas con descriptores seleccionables. **Estas fichas no son adaptaciones validadas de TGMD, MABC ni DCDQ. Están pendientes de revisión profesional y pilotaje.** Su propuesta de uso entre 7 y 13 años no constituye un rango normativo validado.

Cada aplicación conserva estudiante, curso, fecha, docente, contexto, ayudas, resultado por ítem, motivos de no observación, síntesis y seguimiento elegido. Se guarda una copia de los descriptores usados para interpretar el registro aunque cambie el catálogo. Se pueden guardar borradores, retomarlos o iniciar una nueva aplicación. El PDF incluye resultados y limitaciones; no asigna puntajes, edad motriz, diagnósticos ni notas escolares.

## Instrumentos y modelos que aportan valor

| Referencia | Utilidad para el proyecto | Condición de incorporación |
| --- | --- | --- |
| [TGMD-3, información del instrumento](https://www.tgmd3.org/general-information) | Observación de habilidades locomotrices y con pelota, con criterios y aplicación consistente. | No usar sus normas para los mayores del rango publicado. Obtener manual y condiciones de uso; no copiar reactivos ni fingir equivalencia con nuestras fichas. |
| [Movement ABC-3, Pearson](https://www.pearsonassessments.com/en-us/Store/Professional-Assessments/Motor-Sensory/Movement-Assessment-Battery-for-Children-Third-Edition/p/P100051002) | Valoración especializada de ejecución motriz; la edición consultada cubre 3–25 años. | Kit comercial y requisitos de cualificación. Verificar edición, idioma, normas y autorización digital antes de integrarlo. |
| [DCDQ, preguntas frecuentes](https://www.dcdq.ca/faq.html) | Complementar la observación escolar con información familiar sobre coordinación, entre 5 y 15 años. | No es diagnóstico. La respuesta docente no sustituye al informante familiar previsto. Verificar traducción y manual; no automatizar cortes con datos incompletos. |
| [Condiciones del titular DCDQ](https://dcdq.ca/2-uncategorised/) | Posible material familiar adicional. | Permite reproducción íntegra, sin cambios, con atribución y sin cobrar por el material; traducciones requieren permiso. No se han incorporado los ítems. |
| [Move!, Agencia Nacional de Educación de Finlandia](https://www.oph.fi/en/move-0) | Modelo que conecta medición, devolución comprensible y colaboración entre escuela y familia. | Adoptar el circuito de seguimiento, no sus referencias como baremos de La Paz. |
| [Move!: capacidad funcional](https://www.oph.fi/en/education-and-qualifications/physical-functional-capacity-and-move-measurement) | Diferenciar seguimiento físico de calificación curricular. | La agencia indica que los resultados Move! no deben utilizarse como base para la evaluación del alumno. Nuestra observación inicial también se mantiene sin nota. |
| [CanChild: recursos sobre coordinación para escuela y familia](https://canchild.ca/diagnoses/developmental-coordination-disorder/workshops/) | Adaptar tarea, entorno y apoyos; observar participación cotidiana. | Orientación educativa. No atribuir una causa clínica a una ejecución ni sustituir una valoración profesional. |

El catálogo conserva además referencias previas sobre condición física (YFIT) y estudios de campo en altura. Esta ampliación no incorpora pruebas máximas de esfuerzo, baremos externos ni correcciones automáticas por altitud. La revisión de sus protocolos y aplicabilidad local sigue pendiente antes de digitalizarlos como instrumentos administrables.

## Mejor idea para el producto: observar → apoyar → volver a observar

La ficha debe responder qué hizo el estudiante, bajo qué condiciones y qué facilitó su participación. No basta una etiqueta como «bajo». La siguiente actividad puede practicar una tarea pertinente con un apoyo explícito; una nueva observación permite revisar si ese apoyo resultó útil. Actualmente las fichas muestran apoyos posibles por tarea y permiten registrar el seguimiento; no generan automáticamente un programa terapéutico ni modifican el PDC.

«No observado», «no realizado» e «interrumpido» requieren un motivo y nunca equivalen a cero o a déficit. El informe distingue formulario completo de tareas efectivamente observadas. Un cambio de material, consigna o ayuda debe constar: los resultados de condiciones distintas no se deben presentar como una mejora cuantificada equivalente.

No se propone una batería especial por etiqueta de autismo o TDAH. Primero se registran las condiciones de participación y las ayudas que necesita esa persona. Un desempeño motor no identifica esos trastornos ni permite concluir sobre inteligencia, salud mental o aprovechamiento cognitivo. Ante una preocupación persistente, el docente puede documentar ejemplos, conversar con dirección y familia y solicitar orientación profesional. El sistema no envía informes automáticamente.

## Aplicación viable con un docente

Como propuesta organizativa, distribuir observaciones en varias clases, mientras el grupo realiza actividades conocidas y supervisables. No intentar administrar 18 tareas a 40 estudiantes en una sola hora. Demostrar, comprobar comprensión, observar y anotar únicamente lo visto. Mantener ayudas habituales y detener la tarea ante dolor o malestar.

El material básico de las fichas incluye conos, marcas en el suelo, pelota grande blanda, recipientes, objetos grandes, pinzas de poca resistencia y un paño. No hace falta comprar un kit clínico para probar este registro educativo. Revisar accesibilidad y seguridad de cada material y adaptar la propuesta a la actividad posible para cada estudiante.

## Conexión con tres PDC por curso

«Plan del trimestre» consulta los PDC de la cuenta o importa un PDC estructurado en JSON. Se eligen tres planes y sus áreas en orden, se conservan todas sus semanas (incluida una quinta si existe) y se propone una clase cada siete días desde la fecha indicada. El docente revisa fechas por feriados y suspensiones antes de guardar. No se presupone que todo trimestre tenga exactamente doce sesiones.

El guardado local es un lote: no sobrescribe clases existentes ni admite fechas repetidas para un curso. «Actividad» muestra la semana correspondiente a la fecha seleccionada, junto con sus actividades originales. El PDC se conserva como fuente y copia de contenido; editarlo posteriormente no altera silenciosamente las clases. Los momentos en texto libre se muestran íntegros, sin inventar una separación en práctica, teoría, valoración y producción.

Este importador de planes acepta JSON; la extracción y revisión de semanas desde Word/PDF todavía no está implementada aquí. La importación de estudiantes mantiene Excel/CSV/PDF/Word y escaneo. La demostración local está aislada de los PDC de producción.

## Pasos necesarios para ampliar con rigor

1. Revisar las fichas originales con un profesional de desarrollo motor y docentes del contexto local.
2. Pilotar comprensión de consignas, accesibilidad y tiempo real; comparar acuerdo entre observadores antes de presentar niveles como consistentes.
3. Incorporar instrumentos estandarizados únicamente con manual, licencia, formación, idioma y población de referencia documentados.
4. Añadir comparación longitudinal que muestre cambios de apoyos y condiciones; no sumar dominios distintos en un índice de «desarrollo» sin validación.
5. Integrar la propuesta de apoyos con objetivos del PDC mediante revisión docente explícita, sin sustituir los contenidos curriculares ni inferir tratamiento.

Esta es una base inicial investigada, no una búsqueda exhaustiva ni una batería clínica validada para Bolivia.

## Actualización: ruta de apoyos implementada

La evaluación incluye un anillo de porcentaje registrado y una distribución de resultados sobre el total de ítems de la ficha, incluyendo pendientes y motivos de no observación. Son porcentajes redondeados de registro, no índices de capacidad, salud ni calificaciones. En la ruta de apoyos se muestra la proporción de apoyos activos con alguna revisión.

Los 18 ejercicios originales disponen de esquemas vectoriales con flechas y tres pasos. Son orientaciones sin escala que acompañan la consigna escrita, no ilustraciones de pruebas comerciales ni una demostración clínica. Las guías pueden plegarse y se adaptan a celular.

Después de finalizar y guardar una evaluación, aparece «Apoyos para probar en clase». Se generan propuestas únicamente para ítems registrados como «Realiza parte de la tarea» o «Necesita otra propuesta». No se proponen intervenciones a partir de ítems no observados ni se atribuyen diagnósticos.

El docente revisa y modifica objetivo, actividad, apoyo y criterio de observación; elige una clase preparada del mismo curso y periodo y una fecha de revisión. La aprobación guarda un objetivo individual vinculado a esa clase, con copia de la observación de origen, versión, contexto y ayudas. El PDC conserva su contenido. Un cambio posterior en la evaluación no reescribe automáticamente el apoyo aprobado.

En «Actividad» aparecen los apoyos individuales aprobados. La revisión registra resultado, condiciones y observación concreta, sin inferir logro del objetivo ni causalidad. El perfil del estudiante y la hoja «Revisión de apoyos» del cuaderno conservan el historial. Se puede retirar el apoyo desde la evaluación de origen sin borrar sus revisiones.

Los objetivos derivados de esta ruta no se incorporan al informe familiar automático por defecto. No se realizan envíos. La comparación longitudinal entre aplicaciones y la generación de un nuevo PDC personalizado siguen pendientes; esta versión vincula propuestas revisadas con clases existentes.

-- ─────────────────────────────────────────────────────────────────────────────
-- Banco de adaptaciones: elegir la BARRERA, no la etiqueta
-- ─────────────────────────────────────────────────────────────────────────────
--
-- POR QUÉ. Al elegir la necesidad, la app fundía TODO el banco de ese tipo en la
-- adaptación. «Discapacidad» traía visual, auditiva, motora e intelectual juntas:
-- los 4 estudiantes con discapacidad guardados entre julio y septiembre de 2026
-- tenían braille Y lengua de señas en la misma adaptación, y la media de
-- «Dificultad de aprendizaje» era de 1.241 caracteres. La guía 2026 lo marca como
-- el primer error: no se adapta por etiqueta sino frente a una barrera observable.
--
-- La app ahora pide la necesidad, el subtipo y las barreras que se ven en clase.
-- Para eso el banco necesita:
--  1. subtipos escritos de UNA sola forma (había «visual» y «Discapacidad visual»);
--  2. barrera e indicador en TODAS las filas (36 venían del banco viejo sin ellos);
--  3. sin duplicados: 21 filas viejas repetían una nueva más completa. Se retiran;
--     al final de este archivo está, comentado, cómo restaurarlas.
--
-- Los PDC guardados no cambian: guardan el texto, no el id de la fila.

BEGIN;

-- 1. Subtipos canónicos
UPDATE cat_adaptaciones SET subtipo = 'Visual'
 WHERE tipo_nee = 'Discapacidad' AND lower(subtipo) IN ('visual', 'discapacidad visual');
UPDATE cat_adaptaciones SET subtipo = 'Auditiva'
 WHERE tipo_nee = 'Discapacidad' AND lower(subtipo) IN ('auditiva', 'discapacidad auditiva');
UPDATE cat_adaptaciones SET subtipo = 'Física o motora'
 WHERE tipo_nee = 'Discapacidad' AND lower(subtipo) IN ('motora', 'discapacidad física o motora');
UPDATE cat_adaptaciones SET subtipo = 'Intelectual'
 WHERE tipo_nee = 'Discapacidad' AND lower(subtipo) IN ('intelectual', 'discapacidad intelectual');
UPDATE cat_adaptaciones SET subtipo = 'Dislexia'
 WHERE tipo_nee = 'Dificultad de aprendizaje' AND lower(subtipo) = 'dislexia';
UPDATE cat_adaptaciones SET subtipo = 'Discalculia'
 WHERE tipo_nee = 'Dificultad de aprendizaje' AND lower(subtipo) = 'discalculia';
UPDATE cat_adaptaciones SET subtipo = 'Disgrafía'
 WHERE tipo_nee = 'Dificultad de aprendizaje' AND lower(subtipo) IN ('disgrafia', 'disgrafía');
UPDATE cat_adaptaciones SET subtipo = 'Lenguaje'
 WHERE tipo_nee = 'Dificultad de aprendizaje' AND lower(subtipo) = 'dificultad del lenguaje';
UPDATE cat_adaptaciones SET subtipo = 'General'
 WHERE tipo_nee = 'Dificultad de aprendizaje' AND coalesce(subtipo, '') = '';

-- 2. Duplicados retirados
DELETE FROM cat_adaptaciones WHERE id IN (
  '4cbc059f-4187-485e-8c3e-e327394280fb',
  '72165637-f1c8-45ed-ae90-57ac9b73276f',
  'caeaa2e2-c964-4a33-a560-cdb25c39f689',
  'e4754d47-2c7e-4556-8277-d316d4eeded6',
  '69110b69-0b54-4274-9dd2-741152758df2',
  '157ebf2e-b0dc-403e-9bb9-b55d903b27f8',
  'b0f52645-c82d-4f36-be88-54f9e239e2da',
  '9ecc0ed7-e9eb-4e75-90cf-17b32c6c06f9',
  'ffb601ab-9b75-40d8-87a8-df5d7ab35c58',
  '8fb611bb-6ffc-479b-9e93-8a45a51608cc',
  '132b7424-9f46-4e34-895d-401fcdacb366',
  'ce28bf62-c350-4259-a46b-7722ac946b64',
  '6daa3473-6ec1-4203-a461-e8e7817fecd9',
  '54f8a4c7-9333-4a62-b8f6-42cacfc328e9',
  '89f9d841-b81d-4fad-b2a3-dc77133c43e2',
  '16d5f955-821f-4c46-b8cf-dd6358cab7c0',
  '4efe5864-1a55-4d19-92b3-87045c11d4bf',
  '87176c61-37ee-46d4-a46d-8344c8306ac7',
  '49f4100d-1f20-407c-952d-6b9287f89034',
  'a473d088-8652-439c-bd6a-66c2cf0dcf36',
  '37d9bc42-161a-47db-9b5d-4d1d9ac10216'
);

-- 3. Barrera e indicador de las filas viejas que se quedan
UPDATE cat_adaptaciones SET barrera = 'Un solo ritmo de explicación y práctica deja atrás a quien necesita más repeticiones.', indicador = 'Termina las actividades esenciales dentro de la clase con el apoyo previsto.', criterio = 'Logra los aprendizajes esenciales del contenido a su ritmo.'
 WHERE id = '39001357-9247-49ea-99de-9a5399056ac6';
UPDATE cat_adaptaciones SET barrera = 'Una sola forma de presentar y trabajar el contenido deja fuera a parte del grupo.', indicador = 'Todos los estudiantes participan en al menos una de las vías ofrecidas.', etiqueta = 'Diversificación de actividades y recursos (DPA)', adaptacion = 'Diversificamos las actividades y los recursos (visuales, auditivos, manipulativos) para atender los distintos ritmos y formas de aprender del grupo, aplicando el Diseño Plural para los Aprendizajes (DPA).', criterio = 'Accede al contenido y demuestra lo aprendido por más de una vía.'
 WHERE id = 'e3814fa3-91a1-4640-b2c5-a8894fe90c43';
UPDATE cat_adaptaciones SET barrera = 'Quien necesita más apoyo espera la ayuda del docente y se queda sin avanzar.', indicador = 'Las parejas completan la tarea y ambos explican lo que hicieron.', criterio = 'Avanza en la tarea con el acompañamiento de un compañero.'
 WHERE id = '014b9fc1-e2f6-47cf-90ad-6e6c4cfc610a';
UPDATE cat_adaptaciones SET barrera = 'Una explicación única y rápida no le alcanza para comprender el contenido.', indicador = 'Explica con sus palabras lo trabajado después del apoyo.'
 WHERE id = 'b53359d4-8a80-4859-a442-d3a62992ee44';
UPDATE cat_adaptaciones SET barrera = 'La prueba extensa y en un solo formato mide su dificultad y no lo que aprendió.', indicador = 'Responde los ítems esenciales dentro del tiempo previsto.'
 WHERE id = '3540dcf1-d7c3-4cd8-a2be-caa149262b6b';
UPDATE cat_adaptaciones SET barrera = 'Escribir a mano es lento y la letra ilegible oculta sus ideas.', indicador = 'Expresa la idea completa por el medio elegido.'
 WHERE id = '79a9ada4-87f4-4ca1-847a-5594fe09ef1d';
UPDATE cat_adaptaciones SET barrera = 'Asentir no garantiza que comprendió: la duda pasa desapercibida.', indicador = 'Responde bien la pregunta de verificación antes de empezar la tarea.'
 WHERE id = '3d7921d4-dba8-437d-84c1-188681f74361';
UPDATE cat_adaptaciones SET barrera = 'Compararlo con el grupo oculta los avances que sí logra.', indicador = 'Registra avances respecto a su línea de base en cada trimestre.'
 WHERE id = '181c1791-a230-4a84-bf7c-71128bc493ad';
UPDATE cat_adaptaciones SET barrera = 'La prueba escrita a mano mide su motricidad y no su aprendizaje.', indicador = 'Completa la evaluación por el medio alternativo dentro del tiempo ampliado.'
 WHERE id = 'aeb18af9-c91d-4799-b5cb-6e3694d6d133';
UPDATE cat_adaptaciones SET barrera = 'Una única forma de explicar y de responder no se ajusta a cómo aprende.', indicador = 'Participa y entrega evidencias por al menos una de las vías ofrecidas.', etiqueta = 'Principios del Diseño Plural para los Aprendizajes', adaptacion = 'Aplicamos el Diseño Plural para los Aprendizajes (DPA): ofrecemos la información en múltiples formatos, varias formas de participar y distintas maneras de demostrar lo aprendido.'
 WHERE id = '88049368-f3ce-4081-a826-e0d3f3db14dc';
UPDATE cat_adaptaciones SET barrera = 'Trabajando solo se detiene ante la primera dificultad.', indicador = 'Avanza en la tarea con menos llamados de ayuda a lo largo del trimestre.'
 WHERE id = 'fd1dc45c-3922-4776-a1a3-172abc4de5f7';
UPDATE cat_adaptaciones SET barrera = 'Una calificación comparada con el grupo no refleja su progreso real.', indicador = 'Muestra avances registrados respecto a su punto de partida.'
 WHERE id = 'fdec094d-6e49-4b39-a64d-992e5f861c87';
UPDATE cat_adaptaciones SET barrera = 'El contenido del grupo ya lo domina y la clase lo deja sin reto.', indicador = 'Entrega una producción que va más allá de lo trabajado en clase.', categoria = 'enriquecimiento'
 WHERE id = '1c7b0444-fd59-4b07-84c0-48e4d02f46cf';
UPDATE cat_adaptaciones SET barrera = 'Una prueba cerrada no deja ver la profundidad de lo que sabe.', indicador = 'Presenta un producto que evidencia análisis y creatividad.'
 WHERE id = '9e9fb279-7aca-46fd-a726-65b455149aa2';
UPDATE cat_adaptaciones SET barrera = 'Los cambios de actividad sin aviso lo desorganizan y pierde el hilo.', indicador = 'Pasa de una actividad a otra con una sola señal.'
 WHERE id = 'e9296949-07d0-4cb0-80e0-09c00a30999e';

-- 4. Disgrafía tenía una sola fila: se completa con dos barreras más
INSERT INTO cat_adaptaciones (ambito, tipo_nee, subtipo, categoria, orden, etiqueta, adaptacion, criterio, barrera, indicador)
SELECT 'significativa', 'Dificultad de aprendizaje', 'Disgrafía', 'materiales', 66, 'Menos copia de la pizarra', 'Entregamos por escrito o en fotocopia lo que el grupo copia de la pizarra, para que dedique el tiempo a la actividad y no a la copia.', 'Participa en la actividad al mismo ritmo que el grupo.', 'Copiar de la pizarra le consume la clase y no llega a la actividad.', 'Empieza la actividad al mismo tiempo que sus compañeros.'
 WHERE NOT EXISTS (SELECT 1 FROM cat_adaptaciones WHERE etiqueta = 'Menos copia de la pizarra');
INSERT INTO cat_adaptaciones (ambito, tipo_nee, subtipo, categoria, orden, etiqueta, adaptacion, criterio, barrera, indicador)
SELECT 'significativa', 'Dificultad de aprendizaje', 'Disgrafía', 'evaluacion', 67, 'Valorar las ideas, no la letra', 'Evaluamos el contenido de sus respuestas por separado de la caligrafía y la ortografía, y aceptamos respuesta oral cuando la escritura no es lo que se evalúa.', 'Se evalúa el mismo aprendizaje que al resto del curso.', 'La prueba escrita penaliza la letra y no el aprendizaje.', 'Obtiene en el contenido resultados comparables con el criterio común.'
 WHERE NOT EXISTS (SELECT 1 FROM cat_adaptaciones WHERE etiqueta = 'Valorar las ideas, no la letra');

COMMIT;

-- ─── Para restaurar las filas retiradas ───────────────────────────────────────
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('ffb601ab-9b75-40d8-87a8-df5d7ab35c58', 'Discapacidad', 'visual', 'significativa', 'acceso', NULL, '', 'Material en macrotipo, alto contraste o braille', 'Proporcionamos los materiales en letra ampliada (18-24 pt), alto contraste y, cuando sea posible, en braille o formato digital con lector de pantalla. Ubicamos al estudiante cerca del pizarrón y con buena iluminación.', 'Accede a la información del contenido mediante recursos adaptados y participa en las actividades con autonomía creciente.', 1, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('8fb611bb-6ffc-479b-9e93-8a45a51608cc', 'Discapacidad', 'visual', 'significativa', 'metodologia', NULL, '', 'Descripción oral y exploración táctil', 'Acompañamos toda explicación visual con descripción oral detallada y permitimos el reconocimiento táctil de objetos, maquetas y material concreto en relieve.', 'Comprende los conceptos a partir de descripciones verbales y de la exploración táctil del material.', 2, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('132b7424-9f46-4e34-895d-401fcdacb366', 'Discapacidad', 'visual', 'significativa', 'evaluacion', NULL, '', 'Evaluación oral o táctil con tiempo ampliado', 'Evaluamos de forma oral o con material en relieve, ampliamos el tiempo de respuesta y aceptamos producciones en audio o con apoyo de tecnología accesible.', 'Demuestra los aprendizajes del contenido a través de medios orales o táctiles, sin que la presentación visual limite su desempeño.', 3, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('caeaa2e2-c964-4a33-a560-cdb25c39f689', 'Discapacidad', 'auditiva', 'significativa', 'acceso', NULL, '', 'Lectura labial, señas y apoyo visual', 'Nos ubicamos de frente y a su altura para facilitar la lectura labial, apoyamos las consignas con lengua de señas, gestos y material visual (imágenes, esquemas, subtítulos).', 'Recibe y comprende las consignas a través de canales visuales y gestuales.', 4, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('e4754d47-2c7e-4556-8277-d316d4eeded6', 'Discapacidad', 'auditiva', 'significativa', 'evaluacion', NULL, '', 'Instrucciones escritas y respuestas alternativas', 'Damos las instrucciones de evaluación por escrito o con apoyo visual y permitimos respuestas escritas, gráficas o en lengua de señas.', 'Demuestra sus aprendizajes mediante formatos de respuesta acordes a su forma de comunicación.', 6, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('b0f52645-c82d-4f36-be88-54f9e239e2da', 'Discapacidad', 'motora', 'significativa', 'acceso', NULL, '', 'Espacio y mobiliario accesibles', 'Adecuamos el espacio y el mobiliario para el desplazamiento y la postura, ubicamos los materiales a su alcance y aseguramos rutas libres de obstáculos.', 'Se desplaza y participa en el aula con autonomía gracias a las condiciones de acceso garantizadas.', 7, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('9ecc0ed7-e9eb-4e75-90cf-17b32c6c06f9', 'Discapacidad', 'motora', 'significativa', 'metodologia', NULL, '', 'Alternativas a la motricidad fina', 'Ofrecemos alternativas a las tareas que exigen motricidad fina: uso de tablet o teclado, sellos, plantillas, materiales de agarre grueso o trabajo con un compañero de apoyo.', 'Participa en las actividades de producción usando los apoyos motrices o tecnológicos disponibles.', 8, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('69110b69-0b54-4274-9dd2-741152758df2', 'Discapacidad', 'intelectual', 'significativa', 'contenido', NULL, '', 'Priorización de aprendizajes funcionales', 'Priorizamos los aprendizajes funcionales y esenciales del contenido, los desglosamos en pasos pequeños y los vinculamos con situaciones de la vida cotidiana del estudiante.', 'Logra los aprendizajes esenciales del contenido aplicándolos a situaciones concretas y cotidianas.', 10, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('157ebf2e-b0dc-403e-9bb9-b55d903b27f8', 'Discapacidad', 'intelectual', 'significativa', 'metodologia', NULL, '', 'Material concreto y consignas de un paso', 'Trabajamos con material concreto, manipulable y muy visual, damos consignas cortas de un paso a la vez y repasamos lo aprendido con frecuencia.', 'Resuelve actividades sencillas del contenido con apoyo de material concreto y consignas guiadas.', 11, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('ce28bf62-c350-4259-a46b-7722ac946b64', 'Talento extraordinario', '', 'significativa', 'metodologia', NULL, '', 'Liderazgo, tutoría entre pares y proyectos autónomos', 'Asignamos roles de liderazgo y tutoría entre pares, proponemos aprendizaje por proyectos autónomos y damos libertad para explorar caminos propios de solución.', 'Demuestra autonomía e iniciativa, lidera trabajos colaborativos y propone soluciones originales.', 14, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('6daa3473-6ec1-4203-a461-e8e7817fecd9', 'Talento extraordinario', '', 'significativa', 'metodologia', NULL, '', 'Compactación y avance a su ritmo', 'Permitimos avanzar a su ritmo sin esperar al grupo, compactando los contenidos ya dominados para dedicar ese tiempo a la profundización y la investigación.', 'Avanza a un ritmo acorde a sus capacidades, demostrando dominio de los contenidos compactados.', 15, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('54f8a4c7-9333-4a62-b8f6-42cacfc328e9', 'TDAH', '', 'significativa', 'metodologia', NULL, '', 'Tareas en pasos cortos y pausas activas', 'Dividimos las tareas en pasos cortos y damos una consigna a la vez, alternando momentos de actividad con pausas activas para el movimiento.', 'Completa las tareas organizadas en pasos cortos, sosteniendo la atención con los apoyos brindados.', 17, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('89f9d841-b81d-4fad-b2a3-dc77133c43e2', 'TDAH', '', 'significativa', 'acceso', NULL, '', 'Ubicación sin distractores y apoyos de tiempo', 'Ubicamos al estudiante lejos de distractores (ventanas, puertas) y cerca del docente, con apoyos visuales de la rutina y del tiempo (agenda, temporizador).', 'Se organiza y sostiene la atención apoyándose en las ayudas visuales del entorno.', 18, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('16d5f955-821f-4c46-b8cf-dd6358cab7c0', 'TDAH', '', 'significativa', 'evaluacion', NULL, '', 'Evaluación fraccionada con tiempo y descansos', 'Fraccionamos las evaluaciones en partes más cortas, damos tiempo adicional y permitimos descansos; valoramos el avance por encima de la velocidad.', 'Demuestra sus aprendizajes en evaluaciones fraccionadas, sin que el tiempo o la extensión limiten su desempeño.', 20, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('4efe5864-1a55-4d19-92b3-87045c11d4bf', 'TEA', '', 'significativa', 'acceso', NULL, '', 'Estructura visual y rutinas anticipadas', 'Estructuramos y anticipamos la jornada con apoyos visuales (agenda, pictogramas, secuencias) y mantenemos rutinas estables, avisando los cambios con anticipación.', 'Participa en las actividades apoyándose en la estructura visual y las rutinas anticipadas.', 21, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('87176c61-37ee-46d4-a46d-8344c8306ac7', 'TEA', '', 'significativa', 'metodologia', NULL, '', 'Consignas literales y modelado con imágenes', 'Damos consignas claras, literales y concretas, evitando dobles sentidos; acompañamos las instrucciones con imágenes y modelamos lo que se espera.', 'Comprende y ejecuta las consignas presentadas de forma literal y con apoyo visual.', 22, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('49f4100d-1f20-407c-952d-6b9287f89034', 'TEA', '', 'significativa', 'acceso', NULL, '', 'Respeto sensorial y espacio de calma', 'Respetamos el espacio y las particularidades sensoriales del estudiante, ofrecemos un lugar de calma y trabajamos las interacciones con apoyo de un compañero guía.', 'Regula su participación y sus respuestas sensoriales con los apoyos del entorno.', 23, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('a473d088-8652-439c-bd6a-66c2cf0dcf36', 'TEA', '', 'significativa', 'contenido', NULL, '', 'Partir de los intereses específicos', 'Partimos de los intereses específicos del estudiante para introducir y dar sentido a los contenidos nuevos.', 'Relaciona los contenidos con sus intereses y los aplica en actividades concretas.', 24, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('37d9bc42-161a-47db-9b5d-4d1d9ac10216', 'TEA', '', 'significativa', 'evaluacion', NULL, '', 'Entorno predecible y formatos alternativos', 'Evaluamos en un entorno predecible y con consignas visuales, aceptando formas alternativas de respuesta y evitando situaciones de presión o sobrecarga sensorial.', 'Evidencia sus aprendizajes en un entorno estructurado, mediante formatos de respuesta acordes a sus posibilidades.', 25, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('72165637-f1c8-45ed-ae90-57ac9b73276f', 'Dificultad de aprendizaje', 'dislexia', 'significativa', 'acceso', NULL, '', 'Lectura en voz alta y respuestas orales', 'Leemos en voz alta las consignas, ofrecemos textos con letra clara y espaciada, y aceptamos respuestas orales o grabadas; no penalizamos la ortografía al evaluar el contenido.', 'Comprende y responde sobre el contenido sin que las dificultades de lectoescritura limiten la valoración de su aprendizaje.', 27, '', '', '');
-- INSERT INTO cat_adaptaciones (id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden, notas, barrera, indicador) VALUES ('4cbc059f-4187-485e-8c3e-e327394280fb', 'Dificultad de aprendizaje', 'discalculia', 'significativa', 'metodologia', NULL, 'Matemática', 'Material concreto y apoyos de cálculo', 'Permitimos el uso de material concreto, tablas de apoyo y calculadora para las operaciones, centrando la evaluación en el razonamiento y no en el cálculo mecánico.', 'Resuelve situaciones matemáticas razonando el procedimiento con los apoyos permitidos.', 28, '', '', '');

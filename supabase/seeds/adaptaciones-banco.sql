-- ════════════════════════════════════════════════════════════════════
-- Banco de adaptaciones curriculares precargadas — genérico por tipo de NEE
-- ════════════════════════════════════════════════════════════════════
-- Ejecutar DESPUÉS de adaptaciones-schema.sql.
-- Sugerencias editables. Enfoque DUA (Diseño Universal para el Aprendizaje)
-- y educación inclusiva. categoria: acceso | metodologia | contenido | evaluacion.
-- ambito: 'significativa' (por estudiante) | 'general' (bloque general del PDC).
--
-- IDEMPOTENTE: limpia el banco y recarga las 36 sugerencias canónicas. Seguro
-- de re-ejecutar. Si en el panel admin se agregaron adaptaciones personalizadas,
-- vuelve a agregarlas tras correr esto (este script deja solo las canónicas).
-- ════════════════════════════════════════════════════════════════════

BEGIN;

DELETE FROM public.cat_adaptaciones;

INSERT INTO public.cat_adaptaciones
  (tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden)
VALUES

-- ── DISCAPACIDAD · visual ───────────────────────────────────────────
('Discapacidad','visual','significativa','acceso',NULL,'',
 'Material en macrotipo, alto contraste o braille',
 'Proporcionamos los materiales en letra ampliada (18-24 pt), alto contraste y, cuando sea posible, en braille o formato digital con lector de pantalla. Ubicamos al estudiante cerca del pizarrón y con buena iluminación.',
 'Accede a la información del contenido mediante recursos adaptados y participa en las actividades con autonomía creciente.',1),
('Discapacidad','visual','significativa','metodologia',NULL,'',
 'Descripción oral y exploración táctil',
 'Acompañamos toda explicación visual con descripción oral detallada y permitimos el reconocimiento táctil de objetos, maquetas y material concreto en relieve.',
 'Comprende los conceptos a partir de descripciones verbales y de la exploración táctil del material.',2),
('Discapacidad','visual','significativa','evaluacion',NULL,'',
 'Evaluación oral o táctil con tiempo ampliado',
 'Evaluamos de forma oral o con material en relieve, ampliamos el tiempo de respuesta y aceptamos producciones en audio o con apoyo de tecnología accesible.',
 'Demuestra los aprendizajes del contenido a través de medios orales o táctiles, sin que la presentación visual limite su desempeño.',3),

-- ── DISCAPACIDAD · auditiva ─────────────────────────────────────────
('Discapacidad','auditiva','significativa','acceso',NULL,'',
 'Lectura labial, señas y apoyo visual',
 'Nos ubicamos de frente y a su altura para facilitar la lectura labial, apoyamos las consignas con lengua de señas, gestos y material visual (imágenes, esquemas, subtítulos).',
 'Recibe y comprende las consignas a través de canales visuales y gestuales.',4),
('Discapacidad','auditiva','significativa','metodologia',NULL,'',
 'Información visual y verificación de comprensión',
 'Presentamos la información de forma visual (organizadores gráficos, videos subtitulados, tarjetas) y verificamos la comprensión con preguntas concretas antes de avanzar.',
 'Sigue la secuencia de aprendizaje apoyándose en recursos visuales y participa en las actividades del grupo.',5),
('Discapacidad','auditiva','significativa','evaluacion',NULL,'',
 'Instrucciones escritas y respuestas alternativas',
 'Damos las instrucciones de evaluación por escrito o con apoyo visual y permitimos respuestas escritas, gráficas o en lengua de señas.',
 'Demuestra sus aprendizajes mediante formatos de respuesta acordes a su forma de comunicación.',6),

-- ── DISCAPACIDAD · motora / física ──────────────────────────────────
('Discapacidad','motora','significativa','acceso',NULL,'',
 'Espacio y mobiliario accesibles',
 'Adecuamos el espacio y el mobiliario para el desplazamiento y la postura, ubicamos los materiales a su alcance y aseguramos rutas libres de obstáculos.',
 'Se desplaza y participa en el aula con autonomía gracias a las condiciones de acceso garantizadas.',7),
('Discapacidad','motora','significativa','metodologia',NULL,'',
 'Alternativas a la motricidad fina',
 'Ofrecemos alternativas a las tareas que exigen motricidad fina: uso de tablet o teclado, sellos, plantillas, materiales de agarre grueso o trabajo con un compañero de apoyo.',
 'Participa en las actividades de producción usando los apoyos motrices o tecnológicos disponibles.',8),
('Discapacidad','motora','significativa','evaluacion',NULL,'',
 'Respuesta oral o digital con tiempo adicional',
 'Permitimos respuestas orales, digitales o con apoyo de un escriba, y damos tiempo adicional para las tareas que implican escritura o manipulación.',
 'Evidencia sus aprendizajes mediante medios alternativos, sin que la exigencia motriz limite la valoración.',9),

-- ── DISCAPACIDAD · intelectual ──────────────────────────────────────
('Discapacidad','intelectual','significativa','contenido',NULL,'',
 'Priorización de aprendizajes funcionales',
 'Priorizamos los aprendizajes funcionales y esenciales del contenido, los desglosamos en pasos pequeños y los vinculamos con situaciones de la vida cotidiana del estudiante.',
 'Logra los aprendizajes esenciales del contenido aplicándolos a situaciones concretas y cotidianas.',10),
('Discapacidad','intelectual','significativa','metodologia',NULL,'',
 'Material concreto y consignas de un paso',
 'Trabajamos con material concreto, manipulable y muy visual, damos consignas cortas de un paso a la vez y repasamos lo aprendido con frecuencia.',
 'Resuelve actividades sencillas del contenido con apoyo de material concreto y consignas guiadas.',11),
('Discapacidad','intelectual','significativa','evaluacion',NULL,'',
 'Evaluación de proceso desde su punto de partida',
 'Evaluamos los objetivos priorizados con apoyo visual y concreto, valorando el proceso y los avances respecto a su propio punto de partida más que la comparación con el grupo.',
 'Evidencia avances respecto a su línea de base en los aprendizajes priorizados.',12),

-- ── TALENTO EXTRAORDINARIO ──────────────────────────────────────────
('Talento extraordinario','','significativa','contenido',NULL,'',
 'Ampliación y profundización del contenido',
 'Ampliamos y profundizamos el contenido con retos de mayor complejidad, investigaciones y proyectos de extensión que conecten con los intereses del estudiante.',
 'Profundiza el contenido resolviendo retos complejos y elabora producciones que amplían lo trabajado en clase.',13),
('Talento extraordinario','','significativa','metodologia',NULL,'',
 'Liderazgo, tutoría entre pares y proyectos autónomos',
 'Asignamos roles de liderazgo y tutoría entre pares, proponemos aprendizaje por proyectos autónomos y damos libertad para explorar caminos propios de solución.',
 'Demuestra autonomía e iniciativa, lidera trabajos colaborativos y propone soluciones originales.',14),
('Talento extraordinario','','significativa','metodologia',NULL,'',
 'Compactación y avance a su ritmo',
 'Permitimos avanzar a su ritmo sin esperar al grupo, compactando los contenidos ya dominados para dedicar ese tiempo a la profundización y la investigación.',
 'Avanza a un ritmo acorde a sus capacidades, demostrando dominio de los contenidos compactados.',15),
('Talento extraordinario','','significativa','evaluacion',NULL,'',
 'Productos abiertos de mayor exigencia',
 'Evaluamos con productos abiertos y de mayor exigencia (ensayos, proyectos, exposiciones) que permitan evidenciar pensamiento crítico y creatividad.',
 'Produce trabajos de calidad superior que evidencian análisis, síntesis y creatividad.',16),

-- ── TDAH ────────────────────────────────────────────────────────────
('TDAH','','significativa','metodologia',NULL,'',
 'Tareas en pasos cortos y pausas activas',
 'Dividimos las tareas en pasos cortos y damos una consigna a la vez, alternando momentos de actividad con pausas activas para el movimiento.',
 'Completa las tareas organizadas en pasos cortos, sosteniendo la atención con los apoyos brindados.',17),
('TDAH','','significativa','acceso',NULL,'',
 'Ubicación sin distractores y apoyos de tiempo',
 'Ubicamos al estudiante lejos de distractores (ventanas, puertas) y cerca del docente, con apoyos visuales de la rutina y del tiempo (agenda, temporizador).',
 'Se organiza y sostiene la atención apoyándose en las ayudas visuales del entorno.',18),
('TDAH','','significativa','metodologia',NULL,'',
 'Anticipación, señales y refuerzo inmediato',
 'Anticipamos los cambios de actividad, usamos señales y recordatorios, y reforzamos de inmediato los logros y las conductas esperadas.',
 'Sigue la rutina de la clase apoyándose en señales visuales y autorregula su participación con acompañamiento.',19),
('TDAH','','significativa','evaluacion',NULL,'',
 'Evaluación fraccionada con tiempo y descansos',
 'Fraccionamos las evaluaciones en partes más cortas, damos tiempo adicional y permitimos descansos; valoramos el avance por encima de la velocidad.',
 'Demuestra sus aprendizajes en evaluaciones fraccionadas, sin que el tiempo o la extensión limiten su desempeño.',20),

-- ── TEA (Trastorno del Espectro Autista) ────────────────────────────
('TEA','','significativa','acceso',NULL,'',
 'Estructura visual y rutinas anticipadas',
 'Estructuramos y anticipamos la jornada con apoyos visuales (agenda, pictogramas, secuencias) y mantenemos rutinas estables, avisando los cambios con anticipación.',
 'Participa en las actividades apoyándose en la estructura visual y las rutinas anticipadas.',21),
('TEA','','significativa','metodologia',NULL,'',
 'Consignas literales y modelado con imágenes',
 'Damos consignas claras, literales y concretas, evitando dobles sentidos; acompañamos las instrucciones con imágenes y modelamos lo que se espera.',
 'Comprende y ejecuta las consignas presentadas de forma literal y con apoyo visual.',22),
('TEA','','significativa','acceso',NULL,'',
 'Respeto sensorial y espacio de calma',
 'Respetamos el espacio y las particularidades sensoriales del estudiante, ofrecemos un lugar de calma y trabajamos las interacciones con apoyo de un compañero guía.',
 'Regula su participación y sus respuestas sensoriales con los apoyos del entorno.',23),
('TEA','','significativa','contenido',NULL,'',
 'Partir de los intereses específicos',
 'Partimos de los intereses específicos del estudiante para introducir y dar sentido a los contenidos nuevos.',
 'Relaciona los contenidos con sus intereses y los aplica en actividades concretas.',24),
('TEA','','significativa','evaluacion',NULL,'',
 'Entorno predecible y formatos alternativos',
 'Evaluamos en un entorno predecible y con consignas visuales, aceptando formas alternativas de respuesta y evitando situaciones de presión o sobrecarga sensorial.',
 'Evidencia sus aprendizajes en un entorno estructurado, mediante formatos de respuesta acordes a sus posibilidades.',25),

-- ── DIFICULTAD DE APRENDIZAJE ───────────────────────────────────────
('Dificultad de aprendizaje','','significativa','metodologia',NULL,'',
 'Tiempo, repetición y multiformato',
 'Brindamos más tiempo, instrucciones repetidas y apoyo individualizado, presentando la información en varios formatos (oral, visual, manipulativo).',
 'Avanza en los aprendizajes del contenido con los apoyos y el tiempo adicional brindados.',26),
('Dificultad de aprendizaje','dislexia','significativa','acceso',NULL,'',
 'Lectura en voz alta y respuestas orales',
 'Leemos en voz alta las consignas, ofrecemos textos con letra clara y espaciada, y aceptamos respuestas orales o grabadas; no penalizamos la ortografía al evaluar el contenido.',
 'Comprende y responde sobre el contenido sin que las dificultades de lectoescritura limiten la valoración de su aprendizaje.',27),
('Dificultad de aprendizaje','discalculia','significativa','metodologia',NULL,'Matemática',
 'Material concreto y apoyos de cálculo',
 'Permitimos el uso de material concreto, tablas de apoyo y calculadora para las operaciones, centrando la evaluación en el razonamiento y no en el cálculo mecánico.',
 'Resuelve situaciones matemáticas razonando el procedimiento con los apoyos permitidos.',28),
('Dificultad de aprendizaje','disgrafia','significativa','metodologia',NULL,'',
 'Producciones breves y uso de teclado',
 'Aceptamos producciones más breves, el uso de teclado o respuestas orales, y valoramos las ideas por encima de la prolijidad de la letra.',
 'Expresa sus ideas sobre el contenido sin que la escritura manual limite la valoración de su aprendizaje.',29),
('Dificultad de aprendizaje','','significativa','evaluacion',NULL,'',
 'Formato de evaluación adecuado y reducido',
 'Adecuamos el formato de la evaluación (oral, opción múltiple, con apoyos visuales), reducimos el número de ítems y damos tiempo adicional.',
 'Demuestra los aprendizajes priorizados en evaluaciones adecuadas a su forma de aprender.',30),

-- ── OTRO (genéricas, DUA) ───────────────────────────────────────────
('Otro','','significativa','metodologia',NULL,'',
 'Principios del Diseño Universal para el Aprendizaje',
 'Aplicamos los principios del DUA: ofrecemos la información en múltiples formatos, varias formas de participar y distintas maneras de demostrar lo aprendido.',
 'Accede, participa y demuestra sus aprendizajes a través de las múltiples vías ofrecidas.',31),
('Otro','','significativa','acceso',NULL,'',
 'Apoyo individualizado y acompañamiento de pares',
 'Brindamos apoyo individualizado y acompañamiento de pares, ajustando el ritmo y los tiempos a las necesidades del estudiante.',
 'Participa en las actividades con el acompañamiento y los ajustes de ritmo brindados.',32),
('Otro','','significativa','evaluacion',NULL,'',
 'Valoración del progreso desde su línea de base',
 'Valoramos el progreso de cada estudiante respecto a su propio punto de partida, de forma flexible y continua, registrando los avances cualitativos.',
 'Evidencia avances respecto a su línea de base, valorados de forma continua y flexible.',33),

-- ── BLOQUE GENERAL (plantillas para el campo de adaptaciones generales) ──
('Otro','','general','metodologia',NULL,'',
 'Ritmos de aprendizaje más lentos',
 'Para estudiantes con ritmos de aprendizaje más lentos, brindamos tiempo adicional, apoyo individualizado y material complementario, reforzando los contenidos esenciales mediante actividades de refuerzo.','',34),
('Otro','','general','metodologia',NULL,'',
 'Diversificación de actividades y recursos (DUA)',
 'Diversificamos las actividades y los recursos (visuales, auditivos, manipulativos) para atender los distintos estilos y ritmos de aprendizaje del grupo, aplicando los principios del Diseño Universal para el Aprendizaje.','',35),
('Otro','','general','metodologia',NULL,'',
 'Tutoría solidaria entre pares',
 'Organizamos el trabajo entre pares y la tutoría solidaria, de modo que los estudiantes con mayor dominio acompañen a quienes requieren más apoyo.','',36);

COMMIT;

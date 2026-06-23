-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 1d — Inicial · 2° Año de Escolaridad · Trimestre 1
-- Los 4 campos de saberes y conocimientos
-- Base: Planes y Programas de Educación Inicial 2023
-- 2° AÑO (5 años) — enfoque de APRESTAMIENTO a la primaria:
--   identidad/derechos, normas y emociones · conciencia fonológica,
--   grafomotricidad, música y esquema corporal · cuerpo, seres vivos y
--   elementos de la vida · números, clasificación y exploración científica
-- ════════════════════════════════════════════════════════════════════

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ OBJETIVOS DE APRENDIZAJE (2 variantes × 4 campos = 8)          ║
-- ╚════════════════════════════════════════════════════════════════╝

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
-- CAMPO 1: COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', '2°', 1, 1,
 'Fortalece su identidad personal y el conocimiento de sus derechos, construye y respeta normas de convivencia y reconoce y maneja sus emociones con empatía, a través de juegos y dinámicas grupales, para desarrollar la autoestima, la autonomía y la convivencia armónica.',
 1, ARRAY['Educación intracultural e intercultural','Despatriarcalización'],
 'Variante A: enfoque identidad, derechos y normas. 2° Año (5 años).'),
('Inicial', 'Cosmos y Pensamiento', '2°', 1, 1,
 'Reconoce quién es y sus derechos como niño o niña, participa en la construcción de acuerdos de convivencia y expresa y regula sus emociones con empatía hacia los demás, mediante actividades cotidianas y la cosmovisión de los pueblos, para fortalecer los valores sociocomunitarios.',
 2, ARRAY['Educación descolonizadora','Educación comunitaria'],
 'Variante B: enfoque derechos, convivencia democrática y emociones.'),

-- CAMPO 2: COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', '2°', 1, 1,
 'Desarrolla la conciencia fonológica y la oralidad, inicia la grafomotricidad y el trazo, y se expresa con la música y el movimiento corporal, a través del juego y la creación, para fortalecer las capacidades comunicativas y el aprestamiento a la lectura y la escritura.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: enfoque conciencia fonológica y grafomotricidad.'),
('Inicial', 'Comunidad y Sociedad', '2°', 1, 1,
 'Identifica sonidos, sílabas y rimas, realiza trazos y representaciones gráficas con intención, y participa en expresiones musicales y corporales, para fortalecer las capacidades comunicativas, artísticas y motrices con miras a la primaria.',
 2, ARRAY['Educación comunitaria','Educación productiva'],
 'Variante B: enfoque expresión gráfica, musical y corporal.'),

-- CAMPO 3: VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', '2°', 1, 1,
 'Reconoce su cuerpo y los hábitos de salud, identifica los seres vivos de su entorno y valora los elementos de la vida (agua, aire, sol), a través de la observación y la experiencia, para asumir el autocuidado y la convivencia armónica con la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: enfoque cuerpo, seres vivos y elementos de la vida.'),
('Inicial', 'Vida Tierra Territorio', '2°', 1, 1,
 'Practica hábitos de higiene y salud, observa y cuida las plantas y los animales y reconoce la importancia del agua, el aire y el sol para la vida, para fortalecer el cuidado de la salud y el respeto por la naturaleza.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: enfoque salud y cuidado de los seres vivos.'),

-- CAMPO 4: CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', '2°', 1, 1,
 'Reconoce los números y las cantidades, clasifica, ordena y compara objetos y explora su entorno con curiosidad científica, mediante el juego y la manipulación de materiales concretos, para desarrollar el pensamiento lógico-matemático y la resolución de problemas.',
 1, ARRAY['Educación productiva','Educación científica'],
 'Variante A: enfoque números, lógica y exploración.'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 1, 1,
 'Asocia cantidades y numerales, establece relaciones lógicas de clasificación y seriación, y formula preguntas y predicciones sobre el entorno, a través de la exploración, para desarrollar el razonamiento lógico y la curiosidad investigadora.',
 2, ARRAY['Educación productiva','Educación científica'],
 'Variante B: enfoque relaciones lógicas e indagación.');

-- ── CONTENIDOS ──────────────────────────────────────────────────────

-- COSMOS Y PENSAMIENTO (3 contenidos)
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Cosmos y Pensamiento', '2°', 1,
 'Quién soy yo: identidad y derechos',
 'El reconocimiento de sí mismo: nombre completo, edad, características personales y gustos. La historia personal (cómo era de bebé, cómo soy ahora). Los derechos de la niñez (a un nombre, a la familia, a jugar, a la educación, a la salud). El reconocimiento del otro como persona con los mismos derechos.',
 1, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Cosmos y Pensamiento', '2°', 1,
 'Construimos normas para convivir',
 'La convivencia en el aula y la comunidad. La construcción participativa de acuerdos y normas. El respeto de los turnos y de las normas. La responsabilidad y el cumplimiento de los acuerdos. La resolución pacífica de conflictos a través del diálogo.',
 2, 4, 'Educación comunitaria'),
('Inicial', 'Cosmos y Pensamiento', '2°', 1,
 'Reconozco y manejo mis emociones',
 'El reconocimiento y nombramiento de las emociones propias y ajenas. La expresión adecuada de los sentimientos. La empatía: ponerse en el lugar del otro. Las estrategias de autorregulación (respirar, calmarse, pedir ayuda). El cuidado de los sentimientos de los demás.',
 3, 4, 'Despatriarcalización'),

-- COMUNIDAD Y SOCIEDAD (4 contenidos: lenguaje, plástica, música, psicomotricidad)
('Inicial', 'Comunidad y Sociedad', '2°', 1,
 'Los sonidos y las palabras: conciencia fonológica',
 'La conciencia fonológica como aprestamiento a la lectura. El reconocimiento de sonidos iniciales y finales de las palabras. La separación de palabras en sílabas (con palmadas). Las palabras que riman. La escucha atenta y la ampliación del vocabulario. La narración y la descripción oral más elaborada.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe'),
('Inicial', 'Comunidad y Sociedad', '2°', 1,
 'Líneas, trazos y grafomotricidad',
 'El aprestamiento a la escritura. Los trazos básicos: líneas rectas, curvas, onduladas, quebradas, círculos. La coordinación ojo-mano y la prensión del lápiz. El dibujo con intención representativa. El trazo del propio nombre. La direccionalidad (de izquierda a derecha, de arriba a abajo).',
 2, 4, 'Educación productiva'),
('Inicial', 'Comunidad y Sociedad', '2°', 1,
 'Música, ritmo y canto',
 'El canto de canciones y rondas con buena entonación. El ritmo: rápido y lento, fuerte y suave. El acompañamiento con instrumentos sencillos y palmas. La discriminación de sonidos. La expresión de emociones a través de la música. Las canciones de la tradición boliviana.',
 3, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Comunidad y Sociedad', '2°', 1,
 'Mi cuerpo, el espacio y la lateralidad',
 'El esquema corporal: reconocimiento de las partes del cuerpo y su ubicación. La lateralidad (derecha e izquierda). La coordinación dinámica general (correr, saltar, trepar, equilibrarse). La ubicación del cuerpo en el espacio (arriba, abajo, adelante, atrás). Los juegos motrices y los circuitos.',
 4, 4, 'Educación comunitaria'),

-- VIDA TIERRA TERRITORIO (3 contenidos)
('Inicial', 'Vida Tierra Territorio', '2°', 1,
 'Conozco y cuido mi cuerpo',
 'Las partes del cuerpo y algunos órganos internos sencillos (corazón, pulmones, estómago). Los sentidos y su cuidado. Los hábitos de higiene personal (baño, lavado de manos y dientes). La alimentación saludable. El descanso y el ejercicio. El cuidado y el respeto del propio cuerpo.',
 1, 4, 'Educación inclusiva'),
('Inicial', 'Vida Tierra Territorio', '2°', 1,
 'Los seres vivos de mi entorno',
 'Los seres vivos: plantas, animales y personas. Las características de los seres vivos (nacen, crecen, se alimentan). Las plantas y los animales del entorno y sus cuidados. La diferencia entre seres vivos y objetos sin vida. El respeto y el cuidado de la vida.',
 2, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '2°', 1,
 'El agua, el aire y el sol: elementos de la vida',
 'El agua, el aire y el sol como elementos necesarios para la vida. Su importancia para los seres vivos. El cuidado del agua (no desperdiciarla, no contaminarla). El aire limpio y el sol como fuente de luz y calor. La observación de estos elementos en la naturaleza y su valoración.',
 3, 4, 'Educación productiva territorial'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN (3 contenidos)
('Inicial', 'Ciencia Tecnología y Producción', '2°', 1,
 'Los números y las cantidades',
 'El conteo de cantidades hasta el 10 y más. La asociación entre la cantidad y el numeral (cuántos hay y cómo se escribe). El reconocimiento y el trazo de los números. La comparación de cantidades (más, menos, igual). El orden de los números (anterior y siguiente, primero y último).',
 1, 4, 'Educación científica'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 1,
 'Clasifico, ordeno y comparo',
 'La clasificación de objetos según uno o varios atributos (color, forma, tamaño, uso). La seriación: ordenar de pequeño a grande, de corto a largo. Las comparaciones y las relaciones lógicas. Los patrones y secuencias (continuar una serie). La correspondencia uno a uno.',
 2, 4, 'Educación productiva'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 1,
 'Exploro y descubro el entorno',
 'La exploración del entorno natural y tecnológico con curiosidad. La observación cuidadosa y la formulación de preguntas (¿qué es?, ¿por qué?, ¿cómo funciona?). Las predicciones sencillas (¿qué pasará?). Los experimentos simples y la descripción de lo observado. Los objetos tecnológicos y su uso.',
 3, 4, 'Educación científica');

-- ── MOMENTOS DEL PROCESO FORMATIVO (4 por campo = 16) ──────────────

-- COSMOS Y PENSAMIENTO
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Inicial', 'Cosmos y Pensamiento', 'Práctica',
'En ronda, cada niño y niña se presenta diciendo su nombre completo, su edad y algo que le gusta. Jugamos a "Yo tengo derecho a..." con tarjetas de los derechos de la niñez (jugar, estudiar, tener nombre, una familia). Conversamos sobre cómo nos gusta que nos traten y proponemos cómo convivir bien en el aula. (Práctica)',
'30 min', 'Material: tarjetas de los derechos de la niñez, espejo, fotos personales.'),

('Inicial', 'Cosmos y Pensamiento', 'Teoría',
'Con un cuento y títeres conocemos los DERECHOS de la niñez y la importancia de respetarnos. Aprendemos a CONSTRUIR NORMAS entre todos para convivir bien (escuchar, respetar turnos, cuidar los materiales). Conocemos las EMOCIONES y aprendemos la EMPATÍA: darnos cuenta de cómo se sienten los demás. Aprendemos formas de calmarnos cuando sentimos enojo o tristeza. (Teoría)',
'40 min', 'Recursos: títeres, láminas de derechos y de emociones.'),

('Inicial', 'Cosmos y Pensamiento', 'Producción',
'Construimos entre todos el "Acuerdo de convivencia" del aula, eligiendo y dibujando las normas más importantes y firmándolo con nuestra huella. Cada niño elabora su "carné de identidad" con su nombre, edad, dibujo de sí mismo y un derecho que valora. Hacemos el "rincón de la calma" con caritas de emociones y objetos para tranquilizarse. (Producción)',
'60 min', 'Material: cartulina, marcadores, caritas de emociones, almohadones para el rincón de la calma.'),

('Inicial', 'Cosmos y Pensamiento', 'Valoración',
'Reflexionamos en círculo: ¿Qué aprendí sobre quién soy y mis derechos? ¿Qué normas acordamos para convivir mejor? ¿Cómo me di cuenta de lo que sentía un compañero? ¿Qué hago cuando me siento enojado? Expresamos cómo nos sentimos al final del día con las caritas de emociones. (Valoración)',
'20 min', 'OBLIGATORIO. Cumple Art. 4 del PDC (valoración metacognitiva).'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'Práctica',
'Jugamos a "¿Con qué sonido empieza?" diciendo palabras y descubriendo su sonido inicial. Damos palmadas separando en sílabas nuestros nombres y palabras. Buscamos palabras que riman. Trazamos líneas en el aire y en la arena. Cantamos una canción marcando el ritmo con palmas. (Práctica)',
'30 min', 'Material: tarjetas de imágenes, bandeja con arena o sémola para trazar.'),

('Inicial', 'Comunidad y Sociedad', 'Teoría',
'Aprendemos a reconocer los SONIDOS INICIALES y FINALES de las palabras, a separarlas en SÍLABAS y a encontrar RIMAS (aprestamiento a la lectura). Conocemos los TRAZOS básicos (líneas rectas, curvas, círculos) y la forma correcta de tomar el lápiz (aprestamiento a la escritura). Aprendemos a cantar siguiendo el RITMO y a reconocer las partes del cuerpo y la LATERALIDAD (derecha e izquierda). (Teoría)',
'40 min', 'Recursos: tarjetas de sonidos y sílabas, fichas de trazos, instrumentos sencillos.'),

('Inicial', 'Comunidad y Sociedad', 'Producción',
'Cada niño completa fichas de trazos (líneas y curvas) y traza su nombre. Jugamos a clasificar imágenes según su sonido inicial. Creamos un dibujo con intención y le ponemos su nombre. Aprendemos y cantamos una canción con instrumentos caseros marcando el ritmo. Realizamos un circuito psicomotor reconociendo derecha e izquierda. (Producción)',
'60 min', 'Material: fichas de trazos, lápices, tarjetas de imágenes, instrumentos caseros, material para el circuito.'),

('Inicial', 'Comunidad y Sociedad', 'Valoración',
'Reflexionamos juntos: ¿Qué sonidos y rimas descubrí hoy? ¿Pude trazar mi nombre? ¿Qué canción y ritmo aprendí? ¿Reconozco mi derecha y mi izquierda? ¿Qué se me hizo difícil? Mostramos nuestros trabajos y aplaudimos a todos. (Valoración)',
'15 min', 'OBLIGATORIO.'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'Práctica',
'Cantamos una canción tocando las partes del cuerpo y, frente al espejo, identificamos nuestros sentidos. Conversamos sobre cómo cuidamos nuestro cuerpo. Observamos plantas y animales (reales o en imágenes) y los comparamos con objetos sin vida. Sentimos el sol, el aire y el agua y hablamos de su importancia. (Práctica)',
'30 min', 'Material: espejo, imágenes de plantas y animales, una planta real, agua.'),

('Inicial', 'Vida Tierra Territorio', 'Teoría',
'Conocemos las partes del cuerpo y algunos ÓRGANOS internos (corazón, pulmones, estómago) y los HÁBITOS de higiene y salud. Aprendemos las características de los SERES VIVOS (nacen, crecen, se alimentan) y los diferenciamos de los objetos sin vida. Conocemos el AGUA, el AIRE y el SOL como elementos necesarios para la vida y aprendemos a cuidarlos. (Teoría)',
'40 min', 'Recursos: lámina del cuerpo humano, imágenes de seres vivos, secuencia de lavado de manos.'),

('Inicial', 'Vida Tierra Territorio', 'Producción',
'Dibujamos la silueta de nuestro cuerpo y señalamos sus partes y los sentidos. Elaboramos un "plato saludable" con recortes de alimentos. Sembramos una semilla y la cuidamos. Clasificamos imágenes en "seres vivos" y "sin vida". Hacemos un cartel sobre cómo cuidar el agua. (Producción)',
'60 min', 'Material: papelógrafo, recortes de alimentos, semillas, vasitos, tierra, imágenes para clasificar.'),

('Inicial', 'Vida Tierra Territorio', 'Valoración',
'Reflexionamos: ¿Qué aprendí sobre mi cuerpo y cómo cuidarlo? ¿Qué seres vivos conozco? ¿Por qué son importantes el agua, el aire y el sol? ¿Qué hago para cuidar el agua? Compartimos en círculo lo que más nos gustó. (Valoración)',
'20 min', 'OBLIGATORIO.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'Práctica',
'Contamos elementos naturales (semillas, piedritas) y los asociamos con su numeral en tarjetas. Jugamos a "¿quién tiene más?" comparando grupos. Clasificamos objetos por color, forma y tamaño. Ordenamos objetos del más pequeño al más grande. Exploramos un objeto del aula y formulamos preguntas sobre él. (Práctica)',
'30 min', 'Material: elementos naturales, tarjetas de números, objetos para clasificar y ordenar.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Teoría',
'Aprendemos los NÚMEROS hasta el 10 (y más) y los asociamos con CANTIDADES, reconociendo y trazando los numerales. Aprendemos "más", "menos" e "igual" y el orden (anterior y siguiente). Aprendemos a CLASIFICAR (por atributos) y a SERIAR (ordenar por tamaño) y a continuar PATRONES. Aprendemos a EXPLORAR: observar, preguntar y predecir qué pasará. (Teoría)',
'40 min', 'Recursos: tarjetas de números y cantidades, objetos para clasificar, secuencias de patrones.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Producción',
'Elaboramos un "libro de los números" donde cada página tiene un numeral y la cantidad de elementos correspondiente. Clasificamos objetos en cajas según sus atributos y los ordenamos por tamaño. Continuamos patrones con cuentas o figuras. Hacemos un experimento sencillo (qué flota y qué se hunde) y predecimos y comprobamos. (Producción)',
'60 min', 'Material: cartulina, elementos para contar, cajas para clasificar, cuentas, recipiente con agua y objetos.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Valoración',
'Reflexionamos en círculo: ¿Hasta qué número puedo contar y escribir? ¿Cómo clasifiqué y ordené los objetos? ¿Pude seguir el patrón? ¿Qué descubrí al explorar? ¿Qué se me hizo difícil? Mostramos nuestros trabajos y contamos lo que hicimos. (Valoración)',
'15 min', 'OBLIGATORIO.');

-- ── CRITERIOS DE EVALUACIÓN (3 por campo = 12) ─────────────────────

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
-- COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', 'SER',
 'Demuestra autoestima, respeto por sus derechos y los de los demás y empatía en las interacciones cotidianas del aula.',
 'actitudinal'),
('Inicial', 'Cosmos y Pensamiento', 'SABER',
 'Reconoce su identidad y sus derechos, las normas de convivencia construidas y las emociones propias y ajenas.',
 'conceptual'),
('Inicial', 'Cosmos y Pensamiento', 'HACER',
 'Participa en la construcción de acuerdos, expresa y regula sus emociones y actúa con empatía hacia sus compañeros.',
 'procedimental'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'SER',
 'Asume actitudes de escucha, respeto a los turnos y disfrute por la expresión oral, gráfica, musical y corporal.',
 'actitudinal'),
('Inicial', 'Comunidad y Sociedad', 'SABER',
 'Reconoce sonidos, sílabas y rimas, los trazos básicos y la lateralidad, y diferencia ritmos musicales.',
 'conceptual'),
('Inicial', 'Comunidad y Sociedad', 'HACER',
 'Identifica sonidos y rimas, realiza trazos y escribe su nombre, y coordina movimientos con la música y el espacio.',
 'procedimental'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'SER',
 'Demuestra autocuidado, hábitos de higiene y respeto por los seres vivos y los elementos de la naturaleza.',
 'actitudinal'),
('Inicial', 'Vida Tierra Territorio', 'SABER',
 'Identifica las partes del cuerpo y su cuidado, las características de los seres vivos y la importancia del agua, el aire y el sol.',
 'conceptual'),
('Inicial', 'Vida Tierra Territorio', 'HACER',
 'Practica hábitos de higiene, cuida una planta, clasifica seres vivos y objetos sin vida y propone acciones de cuidado del agua.',
 'procedimental'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'SER',
 'Demuestra curiosidad, autonomía y perseverancia al contar, clasificar y explorar su entorno.',
 'actitudinal'),
('Inicial', 'Ciencia Tecnología y Producción', 'SABER',
 'Reconoce los números y cantidades hasta el 10, los criterios de clasificación y seriación y las nociones de la exploración científica.',
 'conceptual'),
('Inicial', 'Ciencia Tecnología y Producción', 'HACER',
 'Cuenta y asocia cantidades con numerales, clasifica, seria y continúa patrones, y formula preguntas y predicciones sobre el entorno.',
 'procedimental');

-- ── RECURSOS DIDÁCTICOS (2 por campo = 8) ──────────────────────────

INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
-- COSMOS Y PENSAMIENTO
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Tarjetas de los derechos de la niñez',
 'Tarjetas ilustradas con los derechos de la niñez (nombre, familia, juego, educación, salud, protección) para trabajar la identidad y los derechos en 2° año.'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Rincón de la calma y caritas de emociones',
 'Almohadones, objetos suaves y caritas de emociones para el rincón de la calma, donde los niños regulan sus emociones y practican la autorregulación.'),

-- COMUNIDAD Y SOCIEDAD
('Comunidad y Sociedad', 'Inicial', 'material',
 'Fichas de trazos y grafomotricidad',
 'Fichas con trazos básicos (líneas rectas, curvas, onduladas, círculos) y tarjetas con los nombres de los niños para el aprestamiento a la escritura.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Tarjetas de sonidos, sílabas e imágenes',
 'Tarjetas con imágenes para reconocer sonidos iniciales y finales, separar en sílabas y encontrar rimas, en el aprestamiento a la lectura.'),

-- VIDA TIERRA TERRITORIO
('Vida Tierra Territorio', 'Inicial', 'material',
 'Lámina del cuerpo humano y la higiene',
 'Lámina del cuerpo humano con sus partes y órganos internos sencillos, y la secuencia ilustrada del lavado de manos y los hábitos de higiene.'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Imágenes de seres vivos y elementos de la vida',
 'Imágenes de plantas, animales y objetos sin vida para clasificar, y láminas del agua, el aire y el sol y su importancia para la vida.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Tarjetas de números y cantidades',
 'Tarjetas con los numerales del 1 al 10 (y más) asociados a cantidades, para el conteo, la comparación y el trazo de los números.'),
('Ciencia Tecnología y Producción', 'Inicial', 'recurso_natural',
 'Elementos naturales para lógica y conteo',
 'Semillas, piedritas, hojas y palitos para contar, clasificar, seriar y continuar patrones, y materiales para experimentos sencillos de exploración.');

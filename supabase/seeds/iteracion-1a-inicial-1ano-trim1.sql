-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 1a — Inicial · 1° Año de Escolaridad · Trimestre 1
-- Los 4 campos de saberes y conocimientos
-- Base: Planes y Programas de Educación Inicial 2023 + PDC lleno real
-- ════════════════════════════════════════════════════════════════════

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ CAMPO 1: COSMOS Y PENSAMIENTO                                  ║
-- ╚════════════════════════════════════════════════════════════════╝

-- OBJETIVOS DE APRENDIZAJE (2 variantes)
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Inicial', 'Cosmos y Pensamiento', '1°', 1, 1,
 'Fortalece su identidad personal, familiar y comunitaria reconociendo su nombre, su grupo familiar y los valores sociocomunitarios de respeto, solidaridad y empatía, a través de actividades lúdicas y dinámicas grupales en el aula, para desarrollar la autoestima y la convivencia armónica.',
 1, ARRAY['Educación intracultural e intercultural','Despatriarcalización'],
 'Variante A: enfoque identidad y autoestima.'),
('Inicial', 'Cosmos y Pensamiento', '1°', 1, 1,
 'Practica valores sociocomunitarios y principios de convivencia inclusiva mediante juegos, rondas y actividades cotidianas de la familia y la escuela, para asumir actitudes de respeto, autonomía y toma de decisiones en armonía con la comunidad.',
 2, ARRAY['Educación descolonizadora','Educación comunitaria'],
 'Variante B: enfoque valores y convivencia.'),

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ CAMPO 2: COMUNIDAD Y SOCIEDAD                                  ║
-- ╚════════════════════════════════════════════════════════════════╝
('Inicial', 'Comunidad y Sociedad', '1°', 1, 1,
 'Desarrolla la expresión oral, gestual y corporal mediante saludos, despedidas, frases de cortesía, canciones y rondas, comprendiendo relatos y mensajes a partir de la escucha atenta en lengua originaria o castellana, para comunicarse de manera respetuosa en distintas situaciones cotidianas.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: enfoque comunicación oral.'),
('Inicial', 'Comunidad y Sociedad', '1°', 1, 1,
 'Manifiesta sus ideas, sentimientos y necesidades a través del lenguaje oral, las representaciones plásticas espontáneas (líneas, garabatos, dibujos) y las expresiones musicales y corporales, para fortalecer la creatividad y las capacidades comunicativas en el aula.',
 2, ARRAY['Educación comunitaria','Educación productiva'],
 'Variante B: enfoque expresión creativa.'),

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ CAMPO 3: VIDA TIERRA TERRITORIO                                ║
-- ╚════════════════════════════════════════════════════════════════╝
('Inicial', 'Vida Tierra Territorio', '1°', 1, 1,
 'Reconoce las partes de su cuerpo, los sentidos y los hábitos de higiene personal (lavado de manos, higiene bucodental, cortado de uñas) en la familia, la escuela y la comunidad, para asumir el cuidado de su salud integral en armonía con la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: enfoque cuerpo y salud.'),
('Inicial', 'Vida Tierra Territorio', '1°', 1, 1,
 'Practica una alimentación saludable, nutritiva y culturalmente apropiada, reconociendo los alimentos producidos en la comunidad y la importancia del cuidado del agua de ríos, lagos y ojos de agua, para fortalecer hábitos sostenibles desde la familia y la escuela.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: enfoque alimentación y agua.'),

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ CAMPO 4: CIENCIA TECNOLOGÍA Y PRODUCCIÓN                       ║
-- ╚════════════════════════════════════════════════════════════════╝
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1, 1,
 'Explora atributos de objetos del entorno (color, forma, tamaño, textura) realizando conteos sencillos con elementos naturales y comparaciones de cantidades, mediante juegos y manipulación de materiales concretos, para desarrollar el pensamiento lógico-matemático y la resolución de problemas cotidianos.',
 1, ARRAY['Educación productiva','Educación científica'],
 'Variante A: enfoque pensamiento lógico-matemático.'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1, 1,
 'Reconoce los elementos tecnológicos de su entorno y formula preguntas a través de la observación, exploración y descripción de fenómenos naturales y objetos cotidianos, para desarrollar la curiosidad investigadora y el aprendizaje autónomo en el aula.',
 2, ARRAY['Educación productiva','Educación científica'],
 'Variante B: enfoque exploración tecnológica.');

-- ── CONTENIDOS ──────────────────────────────────────────────────────

-- COSMOS Y PENSAMIENTO (3 contenidos)
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Cosmos y Pensamiento', '1°', 1,
 'Mi derecho a la identidad: mi nombre, mi familia y mi autoestima',
 'Reconocimiento del propio nombre y apellido. Identificación de los miembros de la familia. Autoestima: soy especial y diferente. Reconocimiento del otro como persona única.',
 1, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Cosmos y Pensamiento', '1°', 1,
 'Relaciones interpersonales y valores sociocomunitarios',
 'Respeto, solidaridad, honestidad, empatía, amistad e inclusión. Expresión de ideas y opiniones en el aula. Práctica de los valores sociocomunitarios en la familia y la escuela.',
 2, 4, 'Educación comunitaria'),
('Inicial', 'Cosmos y Pensamiento', '1°', 1,
 'Convivencia armónica y autonomía',
 'Derecho a una vida armónica y pacífica en corresponsabilidad con la familia y la comunidad, libre de violencia. Autonomía en actividades cotidianas y toma de decisiones. Normas y pautas de convivencia inclusiva en el aula.',
 3, 4, 'Despatriarcalización'),

-- COMUNIDAD Y SOCIEDAD (4 contenidos: lenguaje, plástica, música, psicomotricidad)
('Inicial', 'Comunidad y Sociedad', '1°', 1,
 'Formas naturales y espontáneas del lenguaje oral',
 'Saludos y despedidas. Frases de cortesía. Comunicación de necesidades. Expresión espontánea. Lenguaje oral, gestual y corporal en la expresión de emociones, sentimientos, necesidades y temores (incluye lengua de señas).',
 1, 4, 'Educación intracultural, intercultural y plurilingüe'),
('Inicial', 'Comunidad y Sociedad', '1°', 1,
 'Representaciones plásticas espontáneas',
 'Diversidad de colores en el entorno familiar, natural y cultural. Colores primarios (amarillo, rojo, azul). Expresión creativa con diversas técnicas plásticas: pintado, rasgado, collage, arrugado, modelado. Líneas, garabatos y dibujos como manifestaciones personales de escritura.',
 2, 4, 'Educación productiva'),
('Inicial', 'Comunidad y Sociedad', '1°', 1,
 'Canciones, rondas y expresiones musicales',
 'Vocalización de canciones, rondas y expresiones culturales no estereotipadas. Sonidos y expresiones corporales con diferentes ritmos. Intensidades sonoras (fuerte-débil). Ritmo musical con el cuerpo y con diversos instrumentos.',
 3, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Comunidad y Sociedad', '1°', 1,
 'Movimiento corporal y desplazamientos',
 'Movimientos corporales libres, espontáneos y ejercicios de respiración. Desplazamientos: reptar, caminar, marchar, trotar, saltar. Orientación del cuerpo en el espacio y en relación con objetos y personas.',
 4, 4, 'Educación comunitaria'),

-- VIDA TIERRA TERRITORIO (3 contenidos)
('Inicial', 'Vida Tierra Territorio', '1°', 1,
 'Cuerpo humano, cuidado e higiene personal',
 'Partes del cuerpo humano, características, funciones, cuidado y protección (uso correcto de los nombres de las partes íntimas). Materiales y hábitos de higiene personal: aseo del cuerpo, lavado de manos, cortado de uñas, higiene bucodental, sonar la nariz. Los sentidos: su cuidado, protección e higiene.',
 1, 4, 'Educación inclusiva'),
('Inicial', 'Vida Tierra Territorio', '1°', 1,
 'Alimentación saludable y nutritiva',
 'Alimentación saludable, nutritiva y culturalmente apropiada en la familia, escuela y comunidad. Hábitos alimentarios saludables y consumo equilibrado. Producción de alimentos naturales (frutas y verduras) según el ciclo agrícola en la comunidad y la región.',
 2, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '1°', 1,
 'Cuidado del agua y de la Madre Tierra',
 'Cuidado y protección del agua de los ríos, lagos y ojos de agua dulce necesaria para la vida de los seres vivos. Salud integral: física, emocional y social en interacción con el ambiente. Vínculos de cuidado y armonía con la Madre Tierra.',
 3, 4, 'Educación productiva territorial'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN (3 contenidos)
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1,
 'Atributos de objetos del entorno',
 'Comparaciones entre elementos que varían en sus atributos: color, forma, tamaño, textura, longitud, volumen, temperatura y peso. Identificación de semejanzas y diferencias. Clasificación y seriación de objetos.',
 1, 4, 'Educación productiva'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1,
 'Conteo y cantidad con elementos del entorno',
 'Conteo de diferentes cantidades con elementos naturales (semillas, piedritas, hojas). Relación entre cantidad y numeral en situaciones cotidianas. Resolución de problemas simples del día a día buscando diferentes alternativas.',
 2, 4, 'Educación científica'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1,
 'Exploración del entorno tecnológico y natural',
 'Reconocimiento de los elementos tecnológicos del entorno, su importancia y uso adecuado. Exploración del entorno formulando preguntas: observación, exploración y descripción. Expresiones temporales para explicar la sucesión de acontecimientos.',
 3, 4, 'Educación productiva');

-- ── MOMENTOS DEL PROCESO FORMATIVO ─────────────────────────────────

-- COSMOS Y PENSAMIENTO
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Inicial', 'Cosmos y Pensamiento', 'Práctica',
'Nos organizamos en ronda y jugamos a "Hola, hola, hola, ¿cómo estás?" invitando a cada niño y niña a saludarse por su nombre con gestos y movimientos del cuerpo. Jugamos a "Simón pide" (juego simbólico): "pido ayuda", "pido agua", "pido ir al baño". Caminamos por el aula y al escuchar nuestro nombre levantamos las manos y decimos "¡Aquí estoy!" reforzando nuestra identidad personal y el reconocimiento del otro. (Práctica)',
'30 min', 'Material: tarjetas con nombres con letra clara y legible, espejo pequeño.'),

('Inicial', 'Cosmos y Pensamiento', 'Teoría',
'Conocemos, mediante un cuento y dramatización con títeres, las normas de convivencia armónica en el aula y la unidad educativa: saludar y despedirse, usar palabras amables, expresar lo que sentimos y necesitamos. Aprendemos con imágenes a identificar acciones que favorecen la convivencia (compartir, ayudar, escuchar) y acciones que la dificultan (gritar, pegar, no respetar). Observamos un video corto que muestre respeto, orden y cumplimiento de normas en el aula. (Teoría)',
'40 min', 'Recursos: títeres caseros, láminas con imágenes, video corto.'),

('Inicial', 'Cosmos y Pensamiento', 'Producción',
'Elaboramos en grupos un "Cuadro del comportamiento" del aula con dibujos y caritas de emociones (alegría, tristeza, enojo, calma, sorpresa). Cada niño y niña pega su foto o dibujo de sí mismo en una cartulina y agrega una característica especial que lo hace único. Construimos colectivamente el "Acuerdo de convivencia" del curso, eligiendo 3 normas con dibujos para colocar en la pared del aula. (Producción)',
'60 min', 'Material: cartulina grande, marcadores, caritas de emociones recortadas, cinta adhesiva.'),

('Inicial', 'Cosmos y Pensamiento', 'Valoración',
'Reflexionamos en círculo y respondemos con ayuda de la maestra: ¿Qué aprendí sobre mi nombre y mi familia? ¿Cómo me sentí al saludar a mis compañeros? ¿Qué hice hoy para cuidar a mis amigos del aula? ¿Qué dificultades tuve al compartir con los demás? Expresamos cómo nos sentimos al final del día utilizando las caritas de emociones. (Valoración)',
'20 min', 'OBLIGATORIO. Cumple Art. 4 del PDC.'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'Práctica',
'Cantamos y realizamos movimientos con la canción del saludo, acompañando con gestos corporales (manos, brazos, desplazamientos). Sentados cómodamente, escuchamos el cuento del personaje X, quien tiene nombre, familia y características propias. Expresamos verbalmente respuestas a preguntas guiadas: ¿Qué hacemos antes de jugar? ¿Cómo pedimos ayuda? ¿Qué hacemos cuando algo no nos gusta? (Práctica)',
'30 min', 'Variar canciones según contexto regional.'),

('Inicial', 'Comunidad y Sociedad', 'Teoría',
'Conocemos la forma correcta de cantar y repetir canciones, comprendiendo la importancia de escuchar, no gritar, respetar turnos y seguir indicaciones. Aprendemos los colores primarios (amarillo, rojo, azul) observando elementos del aula, el aguayo, las frutas y las flores. Identificamos los movimientos del cuerpo: caminar lento, caminar rápido, correr, saltar, parar. (Teoría)',
'40 min', ''),

('Inicial', 'Comunidad y Sociedad', 'Producción',
'Elaboramos un dibujo libre representando a nuestra familia usando los colores primarios, aplicando técnicas plásticas: pintado con los dedos, rasgado de papel, collage con elementos naturales (hojas, semillas). Inventamos y cantamos una pequeña ronda con el nombre de cada compañero del curso. Realizamos un circuito psicomotor sencillo: caminamos sobre una línea, saltamos con los dos pies, gateamos por un túnel. (Producción)',
'60 min', 'Material: papeles de colores, témperas, hojas y semillas, conos o sillas para el circuito.'),

('Inicial', 'Comunidad y Sociedad', 'Valoración',
'Reflexionamos juntos respondiendo: ¿Qué canción aprendí hoy y cuál me gustó más? ¿Cómo usé mis manos para crear mi dibujo? ¿Qué movimientos hice con mi cuerpo? ¿Qué se me hizo difícil? Mostramos a nuestros compañeros lo que hicimos y aplaudimos el trabajo de cada uno. (Valoración)',
'15 min', 'OBLIGATORIO.'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'Práctica',
'Cantamos la canción "Mi cuerpo se mueve así" tocando y nombrando las partes de nuestro cuerpo: cabeza, brazos, piernas, manos, pies. Frente al espejo, identificamos nuestros sentidos (ojos para ver, oídos para escuchar, nariz para oler, lengua para saborear, piel para tocar). Exploramos diferentes texturas con materiales del aula (suave, áspero, frío, caliente) y compartimos qué sentimos. (Práctica)',
'30 min', 'Material: espejo de aula, materiales variados con distintas texturas.'),

('Inicial', 'Vida Tierra Territorio', 'Teoría',
'Conocemos los pasos correctos para el lavado de manos a través de una secuencia ilustrada: mojar las manos, aplicar jabón, frotar, enjuagar, secar. Aprendemos por qué es importante mantener limpios los dientes y cómo cepillarlos. Observamos imágenes de alimentos saludables y los clasificamos en frutas, verduras y cereales propios de nuestra comunidad. (Teoría)',
'40 min', 'Recursos: lámina secuencial de lavado de manos, modelo dental, imágenes de alimentos.'),

('Inicial', 'Vida Tierra Territorio', 'Producción',
'Elaboramos un "plato saludable" en plato de cartón pegando recortes de alimentos nutritivos de la comunidad: papa, choclo, quinua, frutas de la región. Practicamos el lavado de manos en el lavamanos del aula o con un balde y un jarrón. Plantamos una semilla pequeña (haba, frejol o lechuga) en un vasito con tierra y la cuidamos durante las próximas semanas observando su crecimiento. (Producción)',
'60 min', 'Material: platos de cartón, recortes de alimentos, semillas, vasitos, tierra, jarrón con agua, jabón.'),

('Inicial', 'Vida Tierra Territorio', 'Valoración',
'Reflexionamos con preguntas sencillas: ¿Qué partes de mi cuerpo aprendí a cuidar? ¿Cómo lavo mis manos antes de comer? ¿Qué alimentos sanos comeré en casa? ¿Por qué tengo que cuidar el agua? Compartimos en círculo lo que más nos gustó hacer y qué nos cuesta más. (Valoración)',
'20 min', 'OBLIGATORIO.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'Práctica',
'Salimos al patio y recogemos elementos naturales (hojas, piedritas, semillas, ramitas). Volvemos al aula y los agrupamos según su color, tamaño y forma. Contamos juntos cuántos elementos tenemos de cada grupo. Jugamos a "El más grande, el más pequeño" comparando objetos del aula y haciendo filas según su tamaño. Observamos elementos tecnológicos del aula (foco, ventilador, computadora) y dialogamos sobre para qué sirven. (Práctica)',
'30 min', 'Material: elementos naturales recogidos, objetos del aula de distintos tamaños.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Teoría',
'Conocemos los números del 1 al 10 con canciones, dedos y elementos concretos. Aprendemos qué significa "más", "menos" e "igual" comparando grupos de objetos. Identificamos las formas básicas (círculo, cuadrado, triángulo) buscándolas en el aula y en el contexto. Observamos un video corto sobre elementos de la naturaleza: ¿qué es el agua, el sol, las plantas, los animales? (Teoría)',
'40 min', 'Recursos: tarjetas con números y dibujos, formas geométricas en papel, video.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Producción',
'Elaboramos en grupos un "collar de la naturaleza" enhebrando semillas, fideos o pasta de colores en un hilo, agrupando por color (3 rojos, 3 amarillos, 3 azules) y contando los elementos. Construimos torres con bloques o vasos descartables siguiendo una secuencia: del más grande al más pequeño. Dibujamos en hojas blancas un elemento natural que nos guste y le agregamos su número de partes (ej. una flor con 5 pétalos). (Producción)',
'60 min', 'Material: semillas, fideos, hilo, bloques o vasos descartables, hojas, lápices de colores.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Valoración',
'Reflexionamos en círculo: ¿Cuántas semillas conté hoy? ¿Cuál fue mi color favorito al hacer el collar? ¿Qué objeto del aula me llamó la atención? ¿Qué se me hizo difícil al contar o agrupar? Mostramos nuestros trabajos y contamos a nuestros compañeros qué hicimos. (Valoración)',
'15 min', 'OBLIGATORIO.');

-- ── CRITERIOS DE EVALUACIÓN ────────────────────────────────────────

-- COSMOS Y PENSAMIENTO
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
('Inicial', 'Cosmos y Pensamiento', 'SER',
 'Demuestra respeto, solidaridad y empatía en las interacciones con sus compañeros, participando activamente en las actividades grupales del aula.',
 'actitudinal'),
('Inicial', 'Cosmos y Pensamiento', 'SABER',
 'Reconoce su nombre, los miembros de su familia y las normas de convivencia armónica en el aula y la unidad educativa.',
 'conceptual'),
('Inicial', 'Cosmos y Pensamiento', 'HACER',
 'Practica acciones de saludo, despedida y cuidado del otro en situaciones cotidianas, expresando sus emociones de manera adecuada.',
 'procedimental'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'SER',
 'Asume actitudes de escucha atenta, respeto a los turnos para hablar y aprecio por las expresiones culturales de sus compañeros.',
 'actitudinal'),
('Inicial', 'Comunidad y Sociedad', 'SABER',
 'Comprende relatos y mensajes breves a través de la escucha atenta, identifica los colores primarios y diferencia los movimientos corporales básicos.',
 'conceptual'),
('Inicial', 'Comunidad y Sociedad', 'HACER',
 'Expresa ideas, emociones y necesidades a través del lenguaje oral, las representaciones plásticas, las canciones y los movimientos corporales coordinados.',
 'procedimental'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'SER',
 'Demuestra hábitos de higiene personal y cuidado del entorno natural en las actividades cotidianas de la familia, la escuela y la comunidad.',
 'actitudinal'),
('Inicial', 'Vida Tierra Territorio', 'SABER',
 'Identifica las partes del cuerpo humano, los sentidos y los alimentos saludables propios de su comunidad.',
 'conceptual'),
('Inicial', 'Vida Tierra Territorio', 'HACER',
 'Practica el lavado correcto de manos, el cepillado bucal y el consumo de alimentos nutritivos en su rutina diaria.',
 'procedimental'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'SER',
 'Demuestra curiosidad, autonomía e iniciativa al explorar elementos del entorno y resolver pequeños problemas.',
 'actitudinal'),
('Inicial', 'Ciencia Tecnología y Producción', 'SABER',
 'Identifica atributos de objetos (color, forma, tamaño), reconoce cantidades del 1 al 10 y nombra elementos tecnológicos del entorno.',
 'conceptual'),
('Inicial', 'Ciencia Tecnología y Producción', 'HACER',
 'Realiza conteos sencillos con elementos del entorno, clasifica y seria objetos según sus atributos y formula preguntas exploratorias sobre el entorno natural.',
 'procedimental');

-- ── RECURSOS DIDÁCTICOS ────────────────────────────────────────────

INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
-- COSMOS Y PENSAMIENTO
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Tarjetas con nombres y fotografías',
 'Tarjetas con los nombres de los niños y niñas escritos con letra clara y legible, acompañadas de su fotografía o un dibujo propio.'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Caritas de emociones',
 'Cartulinas con caritas dibujadas que representen alegría, tristeza, enojo, calma y sorpresa. Pueden usarse con velcro o imanes para colocar en el cuadro del aula.'),

-- COMUNIDAD Y SOCIEDAD
('Comunidad y Sociedad', 'Inicial', 'material',
 'Aguayo o tela tradicional',
 'Aguayo o tela tradicional para identificar colores primarios y diversidad cultural, así como para actividades de ronda y juego.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Instrumentos musicales sencillos',
 'Instrumentos elaborados con materiales reciclados o tradicionales: maracas con semillas, claves de madera, tambores de lata, panderetas caseras.'),

-- VIDA TIERRA TERRITORIO
('Vida Tierra Territorio', 'Inicial', 'material',
 'Lámina secuencial de lavado de manos',
 'Lámina ilustrada con los 5 pasos del lavado de manos: mojar, jabonar, frotar, enjuagar, secar. Usada como guía visual.'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Vasitos con semillas para plantar',
 'Vasitos descartables o reciclados con tierra para sembrar habas, frejoles o lechugas. Permite observar el crecimiento durante el trimestre.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Ciencia Tecnología y Producción', 'Inicial', 'recurso_natural',
 'Elementos naturales del entorno',
 'Semillas (maíz, haba, frejol), piedritas pequeñas, hojas secas, ramitas, conchas. Recolectados del patio o entorno comunitario para actividades de conteo, clasificación y seriación.'),
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Tarjetas de números y formas',
 'Tarjetas con los números del 1 al 10 y figuras geométricas básicas (círculo, cuadrado, triángulo) para asociar con cantidades y objetos del entorno.');

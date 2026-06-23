-- ════════════════════════════════════════════════════════════════════
-- BUNDLE: Inicial (1° y 2° año)
-- Generado automáticamente. EJECUTAR UNA SOLA VEZ en el SQL Editor de Supabase.
-- PRERREQUISITO: las tablas del catálogo ya existen (schema-v2.sql aplicado).
-- Si lo corres dos veces se duplican los datos (no hay ON CONFLICT).
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-1a-inicial-1ano-trim1.sql ───────────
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


-- ─────────── iteracion-1b-inicial-1ano-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 1b — Inicial · 1° Año de Escolaridad · Trimestre 2
-- Los 4 campos de saberes y conocimientos
-- Base: Planes y Programas de Educación Inicial 2023
-- Progresión desde T1: emociones, familia/comunidad y espiritualidad ·
--   cuentos, colores secundarios, instrumentos y motricidad ·
--   animales, plantas y clima · nociones espacio-temporales, conteo y formas
-- ════════════════════════════════════════════════════════════════════

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ OBJETIVOS DE APRENDIZAJE (2 variantes × 4 campos = 8)          ║
-- ╚════════════════════════════════════════════════════════════════╝

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
-- CAMPO 1: COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', '1°', 2, 1,
 'Reconoce y expresa sus emociones y las de los demás, fortalece los vínculos con su familia y su comunidad, y practica valores de gratitud y respeto a la Madre Tierra, a través de juegos, relatos y actividades cotidianas, para desarrollar la inteligencia emocional y la convivencia armónica.',
 1, ARRAY['Educación intracultural e intercultural','Despatriarcalización'],
 'Variante A: enfoque emociones e identidad comunitaria.'),
('Inicial', 'Cosmos y Pensamiento', '1°', 2, 1,
 'Manifiesta sus sentimientos con respeto, valora los roles de los miembros de su familia y comunidad y demuestra gratitud hacia la naturaleza y las personas mayores, mediante dinámicas grupales y la cosmovisión de los pueblos, para fortalecer la espiritualidad y los valores sociocomunitarios.',
 2, ARRAY['Educación descolonizadora','Educación comunitaria'],
 'Variante B: enfoque valores, gratitud y espiritualidad.'),

-- CAMPO 2: COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', '1°', 2, 1,
 'Desarrolla la comprensión y expresión oral a través de cuentos, narraciones y descripciones, enriquece su lenguaje plástico con la mezcla de colores y nuevas técnicas, y coordina movimientos finos y gruesos con la música y el cuerpo, para fortalecer la comunicación y la creatividad.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: enfoque comprensión y expresión creativa.'),
('Inicial', 'Comunidad y Sociedad', '1°', 2, 1,
 'Comprende relatos sencillos y narra con sus palabras, explora la mezcla de colores y los ritmos musicales con instrumentos, y desarrolla la motricidad fina y gruesa mediante el juego, para fortalecer las capacidades comunicativas, artísticas y corporales en el aula.',
 2, ARRAY['Educación comunitaria','Educación productiva'],
 'Variante B: enfoque expresión artística y corporal.'),

-- CAMPO 3: VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', '1°', 2, 1,
 'Reconoce y cuida los animales y las plantas de su entorno, identifica los cambios del clima y los fenómenos naturales, a través de la observación y el cuidado de seres vivos, para desarrollar el amor y el respeto por la vida y la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: enfoque seres vivos y naturaleza.'),
('Inicial', 'Vida Tierra Territorio', '1°', 2, 1,
 'Observa y describe los animales, las plantas y los fenómenos del clima de su comunidad, y participa en el cuidado de seres vivos y del entorno, para fortalecer hábitos de respeto y convivencia armónica con la naturaleza.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: enfoque observación y cuidado del entorno.'),

-- CAMPO 4: CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2, 1,
 'Reconoce nociones espaciales y temporales, cuenta y asocia cantidades hasta el 10 e identifica figuras y formas del entorno, mediante juegos y la manipulación de materiales concretos, para desarrollar el pensamiento lógico-matemático y la resolución de problemas cotidianos.',
 1, ARRAY['Educación productiva','Educación científica'],
 'Variante A: enfoque nociones, conteo y formas.'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2, 1,
 'Ubica objetos en el espacio y el tiempo, establece relaciones de cantidad y reconoce figuras geométricas en su entorno, a través de la exploración y el juego, para desarrollar el razonamiento lógico y la curiosidad investigadora.',
 2, ARRAY['Educación productiva','Educación científica'],
 'Variante B: enfoque relaciones lógicas y exploración.');

-- ── CONTENIDOS ──────────────────────────────────────────────────────

-- COSMOS Y PENSAMIENTO (3 contenidos)
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Cosmos y Pensamiento', '1°', 2,
 'Mis emociones y cómo las expreso',
 'Reconocimiento y nombramiento de las emociones básicas: alegría, tristeza, enojo, miedo, calma. Expresión adecuada de los sentimientos. Reconocimiento de las emociones en los demás. Estrategias sencillas para calmarse (respirar, pedir ayuda, abrazar).',
 1, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Cosmos y Pensamiento', '1°', 2,
 'Mi familia y mi comunidad',
 'Los miembros de la familia y sus roles. La familia ampliada (abuelos, tíos, primos). La comunidad como conjunto de familias. Las personas que cuidan y ayudan en la comunidad. El respeto y el cariño en la convivencia familiar y comunitaria.',
 2, 4, 'Educación comunitaria'),
('Inicial', 'Cosmos y Pensamiento', '1°', 2,
 'Gratitud y respeto a la Madre Tierra',
 'La gratitud hacia las personas y la naturaleza. El respeto a los mayores y a los seres vivos. La Pachamama (Madre Tierra) en la cosmovisión de los pueblos. Pequeños gestos de agradecimiento y cuidado. La espiritualidad y la armonía con todo lo que nos rodea.',
 3, 4, 'Educación descolonizadora'),

-- COMUNIDAD Y SOCIEDAD (4 contenidos: lenguaje, plástica, música, psicomotricidad)
('Inicial', 'Comunidad y Sociedad', '1°', 2,
 'Cuentos, narraciones y descripciones',
 'Escucha atenta de cuentos y relatos de la tradición oral boliviana. Comprensión de la secuencia (qué pasó primero, después y al final). Narración con palabras propias. Descripción sencilla de personajes, animales y objetos. Ampliación del vocabulario. La pregunta y la respuesta.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe'),
('Inicial', 'Comunidad y Sociedad', '1°', 2,
 'La magia de los colores: mezclas y técnicas',
 'Los colores secundarios (verde, naranja, morado) a partir de la mezcla de los primarios. Nuevas técnicas plásticas: estampado, soplado, dáctilo-pintura, modelado con masa. La expresión creativa libre. La representación de la familia, los animales y la naturaleza con color.',
 2, 4, 'Educación productiva'),
('Inicial', 'Comunidad y Sociedad', '1°', 2,
 'Instrumentos, sonidos y ritmos',
 'Los sonidos del entorno (naturales y artificiales). Los instrumentos musicales sencillos y tradicionales. El ritmo: rápido y lento, fuerte y suave. El acompañamiento de canciones con instrumentos caseros. La expresión corporal al ritmo de la música y las danzas sencillas.',
 3, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Comunidad y Sociedad', '1°', 2,
 'Mi cuerpo se coordina: motricidad fina y gruesa',
 'La motricidad fina: ensartar, enhebrar, rasgar, abrochar, modelar, trazar. La motricidad gruesa: correr, saltar, lanzar, atrapar, mantener el equilibrio. La coordinación ojo-mano y ojo-pie. Los juegos motrices y los circuitos. La lateralidad y el control del propio cuerpo.',
 4, 4, 'Educación comunitaria'),

-- VIDA TIERRA TERRITORIO (3 contenidos)
('Inicial', 'Vida Tierra Territorio', '1°', 2,
 'Los animales de mi entorno',
 'Los animales domésticos y silvestres de la comunidad. Sus características (cómo son, qué comen, dónde viven, qué sonidos hacen). Los animales que nos dan alimento y compañía. El cuidado y el respeto por los animales. Los animales propios de las regiones de Bolivia.',
 1, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '1°', 2,
 'Las plantas y el cuidado de la vida',
 'Las plantas del entorno: árboles, flores, hortalizas. Lo que necesitan para vivir: agua, luz y tierra. La siembra y el cuidado de una planta. Las plantas que nos dan alimento. El respeto y el cuidado de las plantas como seres vivos de la Madre Tierra.',
 2, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '1°', 2,
 'El clima y los fenómenos naturales',
 'El día y la noche. El sol, las nubes, la lluvia y el viento. Los cambios del clima (soleado, nublado, lluvioso, frío, caluroso). La ropa adecuada según el clima. La observación del cielo y del tiempo. El respeto y la admiración por los fenómenos de la naturaleza.',
 3, 4, 'Educación productiva territorial'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN (3 contenidos)
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2,
 'Nociones de espacio y tiempo',
 'Nociones espaciales: arriba/abajo, dentro/fuera, cerca/lejos, delante/detrás, encima/debajo. Nociones temporales: día/noche, antes/después, ayer/hoy/mañana, rápido/lento. La ubicación del propio cuerpo y de los objetos en el espacio. La sucesión de las actividades del día.',
 1, 4, 'Educación productiva'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2,
 'Contamos hasta 10',
 'Conteo de cantidades hasta el 10 con elementos naturales y concretos. La correspondencia entre la cantidad y el numeral (cuántos hay). La comparación de cantidades: más, menos, igual. El agregar y el quitar de forma sencilla. La resolución de problemas cotidianos simples con cantidades.',
 2, 4, 'Educación científica'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2,
 'Figuras, formas y patrones',
 'Las figuras geométricas básicas: círculo, cuadrado y triángulo, en objetos del entorno. La clasificación de objetos por forma, color y tamaño. La seriación (ordenar de pequeño a grande). Los patrones sencillos: continuar una secuencia (rojo-azul-rojo-azul). El reconocimiento de formas en la naturaleza y la cultura.',
 3, 4, 'Educación productiva');

-- ── MOMENTOS DEL PROCESO FORMATIVO (4 por campo = 16) ──────────────

-- COSMOS Y PENSAMIENTO
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Inicial', 'Cosmos y Pensamiento', 'Práctica',
'Nos sentamos en ronda y jugamos al "Dado de las emociones": cada niño y niña lanza un dado con caritas (alegría, tristeza, enojo, miedo, calma) y muestra con su cara y su cuerpo esa emoción y cuenta cuándo se siente así. Cantamos "Si estás contento aplaude así" haciendo gestos. Conversamos sobre quiénes forman nuestra familia y quiénes nos cuidan en la comunidad. (Práctica)',
'30 min', 'Material: dado de emociones, espejo, fotos de la familia que traen de casa.'),

('Inicial', 'Cosmos y Pensamiento', 'Teoría',
'Con un cuento y títeres conocemos las EMOCIONES básicas (alegría, tristeza, enojo, miedo, calma) y aprendemos que todas son normales y que podemos expresarlas con respeto. Aprendemos pequeñas formas de calmarnos: respirar profundo, pedir ayuda, dar un abrazo. Con láminas conocemos los miembros de la familia y sus roles, y aprendemos a dar las GRACIAS y a respetar a los mayores y a la Madre Tierra (Pachamama). (Teoría)',
'40 min', 'Recursos: títeres, láminas de la familia y de la Pachamama.'),

('Inicial', 'Cosmos y Pensamiento', 'Producción',
'Elaboramos el "termómetro de las emociones" del aula con caritas, para que cada niño señale cómo se siente. Cada uno dibuja a su familia y dice algo que agradece de ella. En grupo creamos un mural de la gratitud con dibujos de las cosas y personas que agradecemos (la familia, los amigos, la Madre Tierra, los alimentos). (Producción)',
'60 min', 'Material: cartulina, caritas de emociones, marcadores, hojas, cinta adhesiva.'),

('Inicial', 'Cosmos y Pensamiento', 'Valoración',
'Reflexionamos en círculo con ayuda de la maestra: ¿Qué emociones aprendí a reconocer hoy? ¿Cómo me sentí al hablar de mi familia? ¿Qué hago cuando me siento triste o enojado? ¿A quién o a qué le doy las gracias hoy? Expresamos cómo terminamos el día con las caritas de emociones. (Valoración)',
'20 min', 'OBLIGATORIO. Cumple Art. 4 del PDC (valoración metacognitiva).'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'Práctica',
'Escuchamos con atención un cuento de la tradición boliviana narrado por la maestra con voces y gestos. Conversamos: ¿quiénes salían?, ¿qué pasó primero?, ¿cómo terminó? Jugamos a describir un animal o un objeto para que los demás lo adivinen. Exploramos qué pasa cuando mezclamos dos colores (amarillo y azul) con témperas en un plato. (Práctica)',
'30 min', 'Material: cuento ilustrado, témperas de colores primarios, platos.'),

('Inicial', 'Comunidad y Sociedad', 'Teoría',
'Aprendemos a escuchar y a narrar siguiendo el orden de un cuento (inicio, qué pasó y final) con tarjetas de secuencia. Descubrimos los COLORES SECUNDARIOS: amarillo + azul = verde, rojo + amarillo = naranja, rojo + azul = morado. Conocemos nuevas técnicas plásticas (estampado, soplado, modelado). Identificamos sonidos fuertes y suaves, rápidos y lentos, y los movimientos finos (de las manos) y gruesos (de todo el cuerpo). (Teoría)',
'40 min', 'Recursos: tarjetas de secuencia, círculo cromático sencillo, instrumentos caseros.'),

('Inicial', 'Comunidad y Sociedad', 'Producción',
'Creamos una obra plástica mezclando colores con la técnica que elijamos (estampado con esponjas, soplado con sorbete, dáctilo-pintura). Inventamos entre todos un final distinto para el cuento escuchado y lo dramatizamos. Acompañamos una canción con instrumentos caseros (maracas, tambores) marcando el ritmo rápido y lento. Hacemos un circuito de motricidad: ensartar cuentas, rasgar papel y luego saltar y mantener el equilibrio. (Producción)',
'60 min', 'Material: esponjas, sorbetes, témperas, instrumentos caseros, cuentas e hilo, papel.'),

('Inicial', 'Comunidad y Sociedad', 'Valoración',
'Reflexionamos juntos: ¿Qué cuento me gustó más y por qué? ¿Qué color nuevo descubrí al mezclar? ¿Qué instrumento toqué y qué ritmo seguí? ¿Qué movimientos me costaron más? Mostramos nuestras obras y aplaudimos el trabajo de cada uno. (Valoración)',
'15 min', 'OBLIGATORIO.'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'Práctica',
'Imitamos los sonidos y movimientos de animales que conocemos (la vaca, el perro, la gallina, la llama) y adivinamos cuál es. Observamos imágenes o, si es posible, animales y plantas reales del entorno. Salimos a mirar el cielo y describimos cómo está el tiempo hoy (soleado, nublado, con viento). Conversamos sobre qué animales y plantas hay cerca de nuestra casa. (Práctica)',
'30 min', 'Material: imágenes de animales y plantas, lupa, una planta real si es posible.'),

('Inicial', 'Vida Tierra Territorio', 'Teoría',
'Conocemos los ANIMALES domésticos y silvestres: cómo son, qué comen, dónde viven y qué nos dan. Aprendemos las partes de una PLANTA (raíz, tallo, hojas, flor) y lo que necesita para vivir (agua, luz, tierra). Conocemos el DÍA y la NOCHE y los estados del CLIMA (sol, lluvia, nubes, viento) y cómo nos vestimos según el tiempo. Aprendemos a cuidar y respetar a los animales y las plantas. (Teoría)',
'40 min', 'Recursos: láminas de animales, plantas y del clima; calendario del tiempo.'),

('Inicial', 'Vida Tierra Territorio', 'Producción',
'Sembramos una semilla (haba o frejol) en un vasito con tierra y la cuidamos para ver cómo crece. Elaboramos un "libro de los animales" donde cada niño dibuja su animal favorito y dice qué come y dónde vive. Armamos un "calendario del clima" donde cada día dibujamos cómo está el tiempo con símbolos (sol, nube, lluvia). (Producción)',
'60 min', 'Material: vasitos, tierra, semillas, hojas, lápices de colores, cartulina para el calendario.'),

('Inicial', 'Vida Tierra Territorio', 'Valoración',
'Reflexionamos con preguntas sencillas: ¿Qué animal aprendí a conocer hoy? ¿Cómo cuido mi plantita? ¿Cómo está el clima hoy y qué ropa me pongo? ¿Por qué debo cuidar a los animales y las plantas? Compartimos en círculo lo que más nos gustó. (Valoración)',
'20 min', 'OBLIGATORIO.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'Práctica',
'Jugamos a ubicarnos en el espacio: "ponte arriba de la silla", "escóndete debajo de la mesa", "ponte cerca de la puerta". Cantamos una canción de números contando con los dedos hasta 10. Agrupamos elementos naturales (semillas, piedritas) y los contamos. Jugamos a "¿quién tiene más?" comparando dos grupos de objetos. (Práctica)',
'30 min', 'Material: elementos naturales para contar, objetos del aula.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Teoría',
'Aprendemos las NOCIONES de espacio (arriba/abajo, dentro/fuera, cerca/lejos) y de tiempo (día/noche, antes/después, ayer/hoy/mañana) con juegos y canciones. Conocemos los NÚMEROS del 1 al 10 y los asociamos con cantidades (cuántos hay). Aprendemos "más", "menos" e "igual". Identificamos las FIGURAS (círculo, cuadrado, triángulo) buscándolas en el aula. (Teoría)',
'40 min', 'Recursos: tarjetas de números y cantidades, figuras geométricas, láminas de nociones.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Producción',
'Elaboramos un "tren de los números" pegando del 1 al 5 (o 10) la cantidad de elementos que corresponde a cada vagón. Hacemos collares siguiendo un patrón de colores o formas (círculo-cuadrado-círculo-cuadrado). Clasificamos objetos por forma y tamaño en cajas y los ordenamos de pequeño a grande. Dibujamos las figuras geométricas que encontramos en el aula. (Producción)',
'60 min', 'Material: cartulina, elementos para contar, cuentas o figuras de colores, hilo, cajas para clasificar.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Valoración',
'Reflexionamos en círculo: ¿Hasta qué número puedo contar ahora? ¿Qué figuras encontré en el aula? ¿Pude seguir el patrón de mi collar? ¿Qué se me hizo difícil al contar o clasificar? Mostramos nuestros trabajos y contamos a los compañeros qué hicimos. (Valoración)',
'15 min', 'OBLIGATORIO.');

-- ── CRITERIOS DE EVALUACIÓN (3 por campo = 12) ─────────────────────

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
-- COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', 'SER',
 'Demuestra respeto, gratitud y empatía hacia su familia, sus compañeros y la Madre Tierra en las actividades cotidianas del aula.',
 'actitudinal'),
('Inicial', 'Cosmos y Pensamiento', 'SABER',
 'Reconoce y nombra las emociones básicas, los miembros de su familia y comunidad y el valor de la gratitud y el respeto.',
 'conceptual'),
('Inicial', 'Cosmos y Pensamiento', 'HACER',
 'Expresa sus emociones de manera adecuada, practica gestos de gratitud y cariño y aplica estrategias sencillas para calmarse.',
 'procedimental'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'SER',
 'Asume actitudes de escucha atenta, respeto a los turnos y aprecio por las expresiones artísticas y culturales de sus compañeros.',
 'actitudinal'),
('Inicial', 'Comunidad y Sociedad', 'SABER',
 'Comprende la secuencia de un cuento, reconoce los colores secundarios y los ritmos musicales y diferencia los movimientos finos y gruesos.',
 'conceptual'),
('Inicial', 'Comunidad y Sociedad', 'HACER',
 'Narra cuentos con sus palabras, crea obras plásticas mezclando colores y coordina movimientos finos y gruesos con la música y el juego.',
 'procedimental'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'SER',
 'Demuestra amor, respeto y cuidado por los animales, las plantas y los fenómenos de la naturaleza en su entorno cotidiano.',
 'actitudinal'),
('Inicial', 'Vida Tierra Territorio', 'SABER',
 'Identifica los animales y plantas de su entorno, sus características y los cambios del clima y los fenómenos naturales.',
 'conceptual'),
('Inicial', 'Vida Tierra Territorio', 'HACER',
 'Cuida una planta, observa y describe animales y registra el clima diario participando en el cuidado del entorno.',
 'procedimental'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'SER',
 'Demuestra curiosidad, autonomía e iniciativa al explorar el espacio, las cantidades y las formas de su entorno.',
 'actitudinal'),
('Inicial', 'Ciencia Tecnología y Producción', 'SABER',
 'Reconoce las nociones de espacio y tiempo, cuenta y asocia cantidades hasta el 10 e identifica las figuras geométricas básicas.',
 'conceptual'),
('Inicial', 'Ciencia Tecnología y Producción', 'HACER',
 'Ubica objetos en el espacio y el tiempo, realiza conteos hasta el 10 y clasifica, seria y continúa patrones con objetos del entorno.',
 'procedimental');

-- ── RECURSOS DIDÁCTICOS (2 por campo = 8) ──────────────────────────

INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
-- COSMOS Y PENSAMIENTO
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Dado y tarjetas de emociones',
 'Un dado grande con caritas de emociones (alegría, tristeza, enojo, miedo, calma) y tarjetas con las mismas caritas para el termómetro de las emociones del aula.'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Láminas de la familia y la Pachamama',
 'Láminas e imágenes de distintos tipos de familia y de la Madre Tierra (Pachamama) para trabajar la identidad, la gratitud y la cosmovisión de los pueblos.'),

-- COMUNIDAD Y SOCIEDAD
('Comunidad y Sociedad', 'Inicial', 'material',
 'Tarjetas de secuencia de cuentos',
 'Juegos de tarjetas con imágenes para ordenar la secuencia de un cuento (inicio, desarrollo y final) y favorecer la comprensión y la narración.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Témperas y materiales para mezcla de colores',
 'Témperas de colores primarios, esponjas, sorbetes, platos y masa para modelar, para descubrir los colores secundarios y aplicar diversas técnicas plásticas.'),

-- VIDA TIERRA TERRITORIO
('Vida Tierra Territorio', 'Inicial', 'material',
 'Láminas de animales, plantas y clima',
 'Imágenes de animales domésticos y silvestres y de plantas de las regiones de Bolivia, y un calendario del clima con símbolos (sol, nube, lluvia, viento).'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Vasitos y semillas para sembrar',
 'Vasitos descartables o reciclados con tierra y semillas (haba, frejol) para sembrar y observar el crecimiento de una planta durante el trimestre.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Ciencia Tecnología y Producción', 'Inicial', 'recurso_natural',
 'Elementos naturales para contar',
 'Semillas, piedritas, hojas y conchas recolectadas del entorno para actividades de conteo, comparación de cantidades, clasificación y seriación.'),
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Tarjetas de números, formas y patrones',
 'Tarjetas con los números del 1 al 10 asociados a cantidades, figuras geométricas básicas (círculo, cuadrado, triángulo) y secuencias para continuar patrones.');


-- ─────────── iteracion-1c-inicial-1ano-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 1c — Inicial · 1° Año de Escolaridad · Trimestre 3
-- Los 4 campos de saberes y conocimientos
-- Base: Planes y Programas de Educación Inicial 2023
-- CIERRE DEL 1° AÑO — progresión desde T1 y T2:
--   autonomía, cooperación e identidad cultural · primeras letras, arte con
--   reciclaje, danzas de Bolivia y juegos tradicionales · salud/seguridad,
--   paisajes y cuidado de la Madre Tierra · problemas con números, medida
--   y la tecnología que me ayuda
-- ════════════════════════════════════════════════════════════════════

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ OBJETIVOS DE APRENDIZAJE (2 variantes × 4 campos = 8)          ║
-- ╚════════════════════════════════════════════════════════════════╝

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
-- CAMPO 1: COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', '1°', 3, 1,
 'Desarrolla su autonomía y responsabilidad en las actividades cotidianas, coopera y convive con sus compañeros y reconoce su identidad cultural y la diversidad de su comunidad, a través del juego y la participación, para fortalecer la autoestima y la convivencia armónica.',
 1, ARRAY['Educación intracultural e intercultural','Despatriarcalización'],
 'Variante A: enfoque autonomía e identidad cultural.'),
('Inicial', 'Cosmos y Pensamiento', '1°', 3, 1,
 'Asume pequeñas responsabilidades con autonomía, practica la cooperación y el trabajo en equipo y valora las tradiciones de su pueblo y la diversidad de Bolivia, mediante dinámicas grupales y la cosmovisión de los pueblos, para fortalecer los valores sociocomunitarios y la identidad.',
 2, ARRAY['Educación descolonizadora','Educación comunitaria'],
 'Variante B: enfoque cooperación y valores comunitarios.'),

-- CAMPO 2: COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', '1°', 3, 1,
 'Se aproxima a la lectura y la escritura reconociendo letras y su nombre, expresa su creatividad con el arte de la naturaleza y el reciclaje, y desarrolla la expresión corporal con danzas y juegos tradicionales, para fortalecer la comunicación, la creatividad y la identidad cultural.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: enfoque aproximación a la lectoescritura y expresión cultural.'),
('Inicial', 'Comunidad y Sociedad', '1°', 3, 1,
 'Reconoce y traza letras y su propio nombre, crea con materiales naturales y reciclados, y participa en danzas, música y juegos tradicionales de Bolivia, para fortalecer las capacidades comunicativas, artísticas y corporales con identidad.',
 2, ARRAY['Educación comunitaria','Educación productiva'],
 'Variante B: enfoque escritura inicial y expresión artística y corporal.'),

-- CAMPO 3: VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', '1°', 3, 1,
 'Practica hábitos de salud y seguridad, reconoce los paisajes de su comunidad y de Bolivia, y participa en acciones de cuidado de la Madre Tierra, a través de la observación y la experiencia, para asumir el autocuidado y el respeto por la naturaleza.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: enfoque salud, seguridad y paisajes.'),
('Inicial', 'Vida Tierra Territorio', '1°', 3, 1,
 'Asume el cuidado de su salud y su seguridad, observa y valora los paisajes y seres de su entorno y practica el reciclaje y el cuidado del ambiente, para fortalecer hábitos de autocuidado y armonía con la Madre Tierra.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: enfoque autocuidado y cuidado ambiental.'),

-- CAMPO 4: CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', '1°', 3, 1,
 'Resuelve problemas sencillos con cantidades, compara y mide objetos del entorno y reconoce la tecnología que le ayuda en la vida diaria, mediante el juego y la manipulación de materiales, para desarrollar el pensamiento lógico-matemático y la resolución de problemas cotidianos.',
 1, ARRAY['Educación productiva','Educación científica'],
 'Variante A: enfoque resolución de problemas y medida.'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 3, 1,
 'Junta y quita cantidades para resolver situaciones, mide y compara magnitudes y reconoce y usa con cuidado los objetos tecnológicos de su entorno, a través de la exploración y el juego, para desarrollar el razonamiento lógico y la curiosidad investigadora.',
 2, ARRAY['Educación productiva','Educación científica'],
 'Variante B: enfoque cálculo, medida y tecnología.');

-- ── CONTENIDOS ──────────────────────────────────────────────────────

-- COSMOS Y PENSAMIENTO (3 contenidos)
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Cosmos y Pensamiento', '1°', 3,
 'Soy autónomo y responsable',
 'La autonomía en las actividades cotidianas: vestirse, guardar los juguetes, asearse. Las pequeñas responsabilidades en el aula y la casa. El esfuerzo y la perseverancia (intentar de nuevo). La toma de decisiones sencillas. La confianza en las propias capacidades: "yo puedo".',
 1, 4, 'Despatriarcalización'),
('Inicial', 'Cosmos y Pensamiento', '1°', 3,
 'Convivimos y cooperamos',
 'El trabajo en equipo y la cooperación. La ayuda mutua (el ayni) en la familia y el aula. Las normas de convivencia y el respeto de los turnos. La resolución pacífica de pequeños conflictos: dialogar y compartir. La amistad y el cuidado de los compañeros.',
 2, 4, 'Educación comunitaria'),
('Inicial', 'Cosmos y Pensamiento', '1°', 3,
 'Mi identidad y mi cultura',
 'Mis raíces: de dónde vengo, mi pueblo y mi comunidad. Las tradiciones, fiestas y costumbres de mi familia y mi región. La diversidad de Bolivia: somos distintos y eso es lindo. El respeto a las diferencias. El orgullo y el cariño por mi identidad cultural.',
 3, 4, 'Educación intracultural e intercultural'),

-- COMUNIDAD Y SOCIEDAD (4 contenidos: lenguaje, plástica, música, psicomotricidad)
('Inicial', 'Comunidad y Sociedad', '1°', 3,
 'Mis primeras letras',
 'La aproximación a la lectura y la escritura. El reconocimiento de las letras de mi nombre. El trazo del propio nombre. Las vocales y algunas letras significativas. La relación entre la imagen, la palabra y el sonido. El interés y el gusto por leer y escribir. La lectura de imágenes y pictogramas.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe'),
('Inicial', 'Comunidad y Sociedad', '1°', 3,
 'Arte con la naturaleza y el reciclaje',
 'La creación artística con elementos naturales (hojas, semillas, flores, piedras) y materiales reciclados (botellas, cartones, tapas). Las técnicas: collage, construcción, estampado natural. La transformación creativa de materiales. El cuidado del ambiente a través del arte. La expresión libre y la imaginación.',
 2, 4, 'Educación productiva'),
('Inicial', 'Comunidad y Sociedad', '1°', 3,
 'Danzas y música de Bolivia',
 'Las danzas y la música tradicional de Bolivia (caporales, morenada, tinku, taquirari y danzas de la región). La expresión corporal al ritmo de la música. Los movimientos y pasos sencillos. El vestuario y los colores de las danzas. La valoración de la música y la danza como parte de nuestra identidad cultural.',
 3, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Comunidad y Sociedad', '1°', 3,
 'Juegos tradicionales y movimiento',
 'Los juegos tradicionales de Bolivia (la rayuela, las canicas, el trompo, la cuerda, las rondas). La coordinación, el equilibrio y la agilidad. El respeto de las reglas del juego. El juego cooperativo y el juego en grupo. La actividad física y el disfrute del movimiento al aire libre.',
 4, 4, 'Educación comunitaria'),

-- VIDA TIERRA TERRITORIO (3 contenidos)
('Inicial', 'Vida Tierra Territorio', '1°', 3,
 'Cuido mi salud y mi seguridad',
 'El autocuidado del cuerpo y la salud. La prevención de accidentes en la casa, la escuela y la calle. Los lugares y objetos peligrosos (fuego, electricidad, objetos cortantes). Las normas de seguridad sencillas. A quién pedir ayuda en caso de necesidad. El cuidado de uno mismo y de los demás.',
 1, 4, 'Educación inclusiva'),
('Inicial', 'Vida Tierra Territorio', '1°', 3,
 'Los paisajes de mi Bolivia',
 'Los paisajes del entorno y de Bolivia: el campo y la ciudad, las montañas, los ríos, los lagos y los valles. Los lugares de mi comunidad. Las diferencias entre los paisajes. La observación y el cuidado de los lugares naturales. El cariño por el lugar donde vivo.',
 2, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '1°', 3,
 'Cuidamos la Madre Tierra',
 'El cuidado del medio ambiente: no botar basura, cuidar el agua, las plantas y los animales. El reciclaje y la reutilización de materiales de forma sencilla. La separación de residuos en el aula. Las acciones cotidianas para cuidar la naturaleza. El amor y el respeto por la Madre Tierra (Pachamama).',
 3, 4, 'Educación productiva territorial'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN (3 contenidos)
('Inicial', 'Ciencia Tecnología y Producción', '1°', 3,
 'Resolvemos problemas con números',
 'El conteo y la cantidad hasta el 10 (repaso y afianzamiento). El juntar (agregar) y el quitar (sacar) con elementos concretos. La resolución de problemas sencillos de la vida cotidiana con cantidades. La correspondencia entre cantidad y numeral. El registro de cantidades con dibujos y símbolos propios.',
 1, 4, 'Educación científica'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 3,
 'Medimos nuestro mundo',
 'La comparación y la medición de objetos del entorno: largo/corto, alto/bajo, pesado/liviano, lleno/vacío. La medición con unidades no convencionales (palmos, pasos, vasos). El orden de objetos por su tamaño (seriación). Las nociones de capacidad y peso. La estimación sencilla (más que, menos que).',
 2, 4, 'Educación productiva'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 3,
 'La tecnología que me ayuda',
 'Los objetos tecnológicos del entorno (foco, radio, celular, refrigerador, herramientas) y para qué sirven. El uso adecuado y el cuidado de los objetos tecnológicos. La tecnología que facilita el trabajo en la casa y la comunidad. La exploración y las preguntas sobre cómo funcionan las cosas. La curiosidad investigadora.',
 3, 4, 'Educación productiva');

-- ── MOMENTOS DEL PROCESO FORMATIVO (4 por campo = 16) ──────────────

-- COSMOS Y PENSAMIENTO
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Inicial', 'Cosmos y Pensamiento', 'Práctica',
'En ronda, jugamos a "Yo puedo solito": cada niño y niña muestra algo que ya hace solo (ponerse el mandil, guardar los juguetes, lavarse las manos). Jugamos a un reto cooperativo donde debemos lograr algo entre todos (cruzar un río imaginario ayudándonos). Conversamos sobre las tradiciones y fiestas de nuestra familia y comunidad. (Práctica)',
'30 min', 'Material: objetos para los retos de autonomía, imágenes de fiestas y tradiciones.'),

('Inicial', 'Cosmos y Pensamiento', 'Teoría',
'Con un cuento y títeres conocemos el valor de la AUTONOMÍA (hacer las cosas por uno mismo) y de la RESPONSABILIDAD (cuidar mis cosas y cumplir tareas). Aprendemos la COOPERACIÓN y la ayuda mutua (el ayni) y cómo resolver los problemas dialogando y compartiendo. Con imágenes conocemos las tradiciones de los pueblos de Bolivia y aprendemos a respetar las diferencias. (Teoría)',
'40 min', 'Recursos: títeres, láminas de tradiciones y de la diversidad de Bolivia.'),

('Inicial', 'Cosmos y Pensamiento', 'Producción',
'Elaboramos el "cuadro de responsabilidades" del aula, donde cada niño tiene una tarea (repartir materiales, cuidar las plantas, ordenar). Hacemos un trabajo en equipo (un mural, una construcción) cooperando entre todos. Cada niño dibuja una tradición de su familia o comunidad y la comparte, armando el mural "Somos diversos". (Producción)',
'60 min', 'Material: cartulina, marcadores, imágenes, materiales para el trabajo en equipo.'),

('Inicial', 'Cosmos y Pensamiento', 'Valoración',
'Reflexionamos en círculo: ¿Qué cosas aprendí a hacer solito? ¿Cómo ayudé a mis compañeros hoy? ¿Qué tradición de mi familia me gusta más? ¿Qué fue lo más difícil de trabajar en equipo? Expresamos cómo nos sentimos al final del día con las caritas de emociones. (Valoración)',
'20 min', 'OBLIGATORIO. Cumple Art. 4 del PDC (valoración metacognitiva).'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'Práctica',
'Buscamos las letras de nuestro nombre en tarjetas y las reconocemos. Jugamos a "la caja de las letras" sacando letras y diciendo palabras que empiezan con ellas. Exploramos materiales naturales y reciclados (hojas, tapas, cartones) y conversamos qué podemos crear con ellos. Escuchamos y nos movemos con una música tradicional boliviana. (Práctica)',
'30 min', 'Material: tarjetas de letras y nombres, materiales naturales y reciclados, música tradicional.'),

('Inicial', 'Comunidad y Sociedad', 'Teoría',
'Conocemos las LETRAS de nuestro nombre y las VOCALES, y practicamos su trazo en el aire y en la arena. Relacionamos imágenes con palabras (lectura de pictogramas). Aprendemos que con materiales NATURALES y RECICLADOS podemos crear arte y cuidar el ambiente. Conocemos algunas DANZAS de Bolivia (caporales, morenada, tinku) y sus movimientos, y juegos TRADICIONALES y sus reglas. (Teoría)',
'40 min', 'Recursos: tarjetas de letras, pictogramas, imágenes de danzas, materiales para arte.'),

('Inicial', 'Comunidad y Sociedad', 'Producción',
'Cada niño escribe (traza) su nombre y lo decora. Creamos una obra de arte con elementos naturales y reciclados (un collage, una construcción). Aprendemos los pasos sencillos de una danza boliviana y la bailamos en grupo con alegría. Jugamos a un juego tradicional (la rayuela o la cuerda) respetando las reglas y los turnos. (Producción)',
'60 min', 'Material: hojas, materiales naturales y reciclados, pegamento, tiza para la rayuela, cuerda.'),

('Inicial', 'Comunidad y Sociedad', 'Valoración',
'Reflexionamos juntos: ¿Pude reconocer y escribir mi nombre? ¿Qué creé con la naturaleza y el reciclaje? ¿Qué danza aprendí y cómo me sentí bailando? ¿Qué juego tradicional me gustó más? Mostramos nuestros trabajos y aplaudimos a todos. (Valoración)',
'15 min', 'OBLIGATORIO.'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'Práctica',
'Jugamos a "¿Es seguro o peligroso?" mostrando imágenes de situaciones (jugar con fuego, tocar enchufes, lavarse las manos) y decidimos juntos. Observamos imágenes de paisajes de Bolivia (montañas, ríos, ciudad, campo) y conversamos sobre cómo es nuestro entorno. Recogemos basura del patio para hablar de su cuidado. (Práctica)',
'30 min', 'Material: imágenes de situaciones de seguridad y de paisajes de Bolivia.'),

('Inicial', 'Vida Tierra Territorio', 'Teoría',
'Aprendemos a CUIDAR nuestra salud y a estar SEGUROS: reconocer los peligros (fuego, electricidad, objetos cortantes), las normas de seguridad y a quién pedir ayuda. Conocemos los PAISAJES de Bolivia (el campo, la ciudad, las montañas, los ríos) y los del entorno. Aprendemos a CUIDAR LA MADRE TIERRA: no botar basura, cuidar el agua, reciclar y separar los residuos. (Teoría)',
'40 min', 'Recursos: láminas de seguridad, paisajes de Bolivia, cajas para reciclaje.'),

('Inicial', 'Vida Tierra Territorio', 'Producción',
'Elaboramos un cartel de "Reglas de seguridad" del aula con dibujos. Dibujamos el paisaje del lugar donde vivimos. Montamos la "estación de reciclaje" del aula decorando cajas para separar la basura (papel, plástico, orgánico) y cada niño reutiliza un material para crear algo útil. (Producción)',
'60 min', 'Material: cartulina, marcadores, cajas para reciclaje, materiales reutilizables.'),

('Inicial', 'Vida Tierra Territorio', 'Valoración',
'Reflexionamos con preguntas sencillas: ¿Qué aprendí para cuidarme y estar seguro? ¿Cómo es el paisaje donde vivo? ¿Qué hago para cuidar la Madre Tierra? ¿Por qué debo separar la basura? Compartimos en círculo lo que más nos gustó. (Valoración)',
'20 min', 'OBLIGATORIO.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'Práctica',
'Resolvemos juntos pequeños problemas con semillas: "Tengo 3 y me dan 2, ¿cuántas tengo?" y "Tengo 5 y regalo 1, ¿cuántas quedan?". Comparamos objetos: ¿cuál es más largo?, ¿cuál más pesado? Medimos la mesa con palmos. Exploramos objetos tecnológicos del aula (foco, radio) y conversamos para qué sirven. (Práctica)',
'30 min', 'Material: semillas para contar, objetos de distinto tamaño y peso, objetos tecnológicos del aula.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Teoría',
'Afianzamos el CONTEO hasta el 10 y aprendemos a JUNTAR (agregar) y QUITAR (sacar) con elementos concretos para resolver problemas sencillos. Aprendemos a COMPARAR y MEDIR con palmos y pasos (largo/corto, pesado/liviano, lleno/vacío) y a ordenar por tamaño. Conocemos los OBJETOS TECNOLÓGICOS del entorno, para qué sirven y cómo cuidarlos. (Teoría)',
'40 min', 'Recursos: tarjetas de números, objetos para medir, imágenes de objetos tecnológicos.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Producción',
'Jugamos a la "tiendita" donde juntamos y quitamos elementos para resolver problemas de cantidad. Medimos objetos del aula con palmos y los ordenamos del más corto al más largo, y comparamos cuál pesa más. Cada niño dibuja un objeto tecnológico que ayuda en su casa y dice para qué sirve y cómo se cuida. (Producción)',
'60 min', 'Material: elementos para contar y la tiendita, objetos para medir, hojas y lápices.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Valoración',
'Reflexionamos en círculo cerrando el año: ¿Pude resolver problemas juntando y quitando? ¿Qué medí y comparé hoy? ¿Qué objeto tecnológico me ayuda en casa? ¿Qué fue lo más difícil? Mostramos nuestros trabajos y contamos a los compañeros lo que aprendimos. (Valoración)',
'15 min', 'OBLIGATORIO.');

-- ── CRITERIOS DE EVALUACIÓN (3 por campo = 12) ─────────────────────

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
-- COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', 'SER',
 'Demuestra autonomía, responsabilidad, cooperación y respeto por la diversidad cultural en las actividades cotidianas del aula.',
 'actitudinal'),
('Inicial', 'Cosmos y Pensamiento', 'SABER',
 'Reconoce sus responsabilidades, el valor de la cooperación y la ayuda mutua y las tradiciones de su pueblo y la diversidad de Bolivia.',
 'conceptual'),
('Inicial', 'Cosmos y Pensamiento', 'HACER',
 'Realiza con autonomía actividades cotidianas, coopera en el trabajo en equipo y comparte una tradición de su familia o comunidad.',
 'procedimental'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'SER',
 'Asume actitudes de respeto, disfrute y aprecio por la lectura, el arte, las danzas y los juegos tradicionales de su cultura.',
 'actitudinal'),
('Inicial', 'Comunidad y Sociedad', 'SABER',
 'Reconoce las letras de su nombre, las técnicas de arte con reciclaje y las danzas y juegos tradicionales de Bolivia.',
 'conceptual'),
('Inicial', 'Comunidad y Sociedad', 'HACER',
 'Traza su nombre, crea arte con materiales naturales y reciclados y participa en danzas y juegos tradicionales con coordinación.',
 'procedimental'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'SER',
 'Demuestra autocuidado, prudencia ante los peligros y respeto y cuidado por los paisajes y la Madre Tierra.',
 'actitudinal'),
('Inicial', 'Vida Tierra Territorio', 'SABER',
 'Identifica las normas de seguridad, los paisajes de su entorno y de Bolivia y las acciones de cuidado del medio ambiente y el reciclaje.',
 'conceptual'),
('Inicial', 'Vida Tierra Territorio', 'HACER',
 'Aplica normas de seguridad sencillas, representa los paisajes de su entorno y participa en la separación de residuos y el reciclaje.',
 'procedimental'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'SER',
 'Demuestra curiosidad, autonomía y perseverancia al resolver problemas, medir y explorar la tecnología de su entorno.',
 'actitudinal'),
('Inicial', 'Ciencia Tecnología y Producción', 'SABER',
 'Reconoce el conteo hasta el 10, las nociones de medida y comparación y los objetos tecnológicos del entorno y su uso.',
 'conceptual'),
('Inicial', 'Ciencia Tecnología y Producción', 'HACER',
 'Resuelve problemas sencillos juntando y quitando, mide y compara objetos y usa con cuidado los objetos tecnológicos.',
 'procedimental');

-- ── RECURSOS DIDÁCTICOS (2 por campo = 8) ──────────────────────────

INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
-- COSMOS Y PENSAMIENTO
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Cuadro de responsabilidades del aula',
 'Cartulina con los nombres y fotos de los niños y dibujos de las tareas del aula (repartir materiales, cuidar las plantas, ordenar) para fomentar la autonomía y la responsabilidad.'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Imágenes de tradiciones y diversidad de Bolivia',
 'Láminas e imágenes de fiestas, danzas, vestimentas y pueblos de las distintas regiones de Bolivia para valorar la identidad y la diversidad cultural.'),

-- COMUNIDAD Y SOCIEDAD
('Comunidad y Sociedad', 'Inicial', 'material',
 'Tarjetas de letras, nombres y pictogramas',
 'Tarjetas con las letras del abecedario, los nombres de los niños y pictogramas para la aproximación a la lectura y la escritura.'),
('Comunidad y Sociedad', 'Inicial', 'recurso_natural',
 'Materiales naturales y reciclados para arte',
 'Hojas, semillas, flores, piedras, botellas, cartones y tapas para crear arte y construcciones cuidando el medio ambiente.'),

-- VIDA TIERRA TERRITORIO
('Vida Tierra Territorio', 'Inicial', 'material',
 'Láminas de seguridad y paisajes de Bolivia',
 'Imágenes de situaciones seguras y peligrosas para la prevención de accidentes, y de los paisajes de Bolivia (campo, ciudad, montañas, ríos).'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Cajas para la estación de reciclaje',
 'Cajas decoradas y rotuladas para separar los residuos (papel, plástico, orgánico) y materiales reutilizables para crear objetos en el aula.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Ciencia Tecnología y Producción', 'Inicial', 'recurso_natural',
 'Elementos naturales para contar y medir',
 'Semillas, piedritas y palitos para el conteo, el juntar y quitar, y para medir y comparar longitudes, pesos y cantidades.'),
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Imágenes de objetos tecnológicos',
 'Tarjetas e imágenes de objetos tecnológicos del entorno (foco, radio, celular, refrigerador, herramientas) para reconocer su uso y cuidado.');


-- ─────────── iteracion-1d-inicial-2ano-trim1.sql ───────────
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


-- ─────────── iteracion-1e-inicial-2ano-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 1e — Inicial · 2° Año de Escolaridad · Trimestre 2
-- Los 4 campos de saberes y conocimientos
-- Base: Planes y Programas de Educación Inicial 2023
-- 2° AÑO (5 años) — aprestamiento, progresión desde T1:
--   familia/comunidad, espiritualidad y autonomía · sílabas y primeras
--   palabras, colores y formas, danza y motricidad fina · el cuerpo por
--   dentro, las plantas y los animales · números hasta 20, medida y tiempo,
--   exploración y tecnología
-- ════════════════════════════════════════════════════════════════════

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ OBJETIVOS DE APRENDIZAJE (2 variantes × 4 campos = 8)          ║
-- ╚════════════════════════════════════════════════════════════════╝

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
-- CAMPO 1: COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', '2°', 2, 1,
 'Valora a su familia y su comunidad, practica la gratitud y la espiritualidad hacia la Madre Tierra y desarrolla su autonomía y responsabilidad, a través de juegos, relatos y actividades cotidianas, para fortalecer la identidad, los valores sociocomunitarios y la convivencia armónica.',
 1, ARRAY['Educación intracultural e intercultural','Despatriarcalización'],
 'Variante A: enfoque familia, espiritualidad y autonomía. 2° Año (5 años).'),
('Inicial', 'Cosmos y Pensamiento', '2°', 2, 1,
 'Reconoce los roles de su familia y comunidad, demuestra gratitud y respeto hacia la naturaleza y asume pequeñas responsabilidades con autonomía, mediante dinámicas grupales y la cosmovisión de los pueblos, para fortalecer la espiritualidad y los valores comunitarios.',
 2, ARRAY['Educación descolonizadora','Educación comunitaria'],
 'Variante B: enfoque valores, gratitud y responsabilidad.'),

-- CAMPO 2: COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', '2°', 2, 1,
 'Avanza en la lectura de sílabas y primeras palabras, enriquece su expresión plástica con colores y formas, y desarrolla la motricidad fina y la expresión corporal con la danza, a través del juego y la creación, para fortalecer el aprestamiento a la lectoescritura y la expresión artística.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: enfoque lectura de sílabas y expresión artística.'),
('Inicial', 'Comunidad y Sociedad', '2°', 2, 1,
 'Lee y forma sílabas y palabras sencillas, representa con colores y formas y participa en danzas y actividades de motricidad fina, para fortalecer las capacidades comunicativas, artísticas y motrices con miras a la primaria.',
 2, ARRAY['Educación comunitaria','Educación productiva'],
 'Variante B: enfoque formación de palabras y motricidad fina.'),

-- CAMPO 3: VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', '2°', 2, 1,
 'Conoce el funcionamiento básico de su cuerpo, identifica las partes y necesidades de las plantas y las características de los animales, a través de la observación y el cuidado de seres vivos, para desarrollar el autocuidado y el respeto por la vida y la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: enfoque cuerpo, plantas y animales.'),
('Inicial', 'Vida Tierra Territorio', '2°', 2, 1,
 'Reconoce cómo funciona su cuerpo y sus cuidados, observa y cuida las plantas y los animales de su entorno, para fortalecer hábitos de salud y convivencia armónica con la naturaleza.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: enfoque salud y cuidado de los seres vivos.'),

-- CAMPO 4: CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', '2°', 2, 1,
 'Reconoce y cuenta cantidades hasta el 20, mide y compara objetos y ubica acontecimientos en el tiempo, mediante el juego y la manipulación de materiales, para desarrollar el pensamiento lógico-matemático y la resolución de problemas cotidianos.',
 1, ARRAY['Educación productiva','Educación científica'],
 'Variante A: enfoque números hasta 20, medida y tiempo.'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 2, 1,
 'Cuenta y compara cantidades hasta el 20, mide con unidades no convencionales y reconoce nociones temporales y la tecnología del entorno, a través de la exploración y el juego, para desarrollar el razonamiento lógico y la curiosidad investigadora.',
 2, ARRAY['Educación productiva','Educación científica'],
 'Variante B: enfoque medida, tiempo y exploración.');

-- ── CONTENIDOS ──────────────────────────────────────────────────────

-- COSMOS Y PENSAMIENTO (3 contenidos)
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Cosmos y Pensamiento', '2°', 2,
 'Mi familia y mi comunidad',
 'Los miembros de la familia y sus roles. La familia ampliada y la comunidad. Las personas que trabajan y ayudan en la comunidad. La historia familiar y las costumbres del hogar. El respeto, el cariño y la colaboración en la familia y la comunidad.',
 1, 4, 'Educación comunitaria'),
('Inicial', 'Cosmos y Pensamiento', '2°', 2,
 'Gratitud y espiritualidad con la Madre Tierra',
 'La gratitud hacia las personas, los alimentos y la naturaleza. El respeto a los mayores y a los seres vivos. La Pachamama (Madre Tierra) y la espiritualidad de los pueblos. Los rituales sencillos de agradecimiento (challa, ofrendas). La armonía y el cuidado de todo lo que nos rodea.',
 2, 4, 'Educación descolonizadora'),
('Inicial', 'Cosmos y Pensamiento', '2°', 2,
 'Soy autónomo y responsable',
 'La autonomía en las actividades cotidianas (vestirse, asearse, ordenar). Las responsabilidades en el aula y la casa. El esfuerzo y la perseverancia. La toma de decisiones y la confianza en uno mismo. El cumplimiento de los compromisos.',
 3, 4, 'Despatriarcalización'),

-- COMUNIDAD Y SOCIEDAD (4 contenidos: lenguaje, plástica, música, psicomotricidad)
('Inicial', 'Comunidad y Sociedad', '2°', 2,
 'Sílabas y primeras palabras',
 'La formación y lectura de sílabas a partir de las vocales y consonantes. La unión de sílabas para formar palabras sencillas y significativas (mamá, papá, mi nombre). La relación entre la letra, el sonido y la imagen. La lectura de palabras del entorno. El interés por leer y escribir.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe'),
('Inicial', 'Comunidad y Sociedad', '2°', 2,
 'Colores, formas y creatividad',
 'Los colores primarios y secundarios y sus mezclas. Las formas y figuras en las creaciones plásticas. Las técnicas: pintura, collage, modelado, estampado. La representación de la familia, la comunidad y la naturaleza. La expresión creativa libre y el cuidado del trabajo propio y ajeno.',
 2, 4, 'Educación productiva'),
('Inicial', 'Comunidad y Sociedad', '2°', 2,
 'Danza y expresión corporal',
 'Las danzas y la música tradicional de Bolivia. La expresión corporal al ritmo de la música. Los movimientos y pasos sencillos de danzas regionales. La coordinación y el ritmo. El disfrute de la danza como parte de la identidad cultural.',
 3, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Comunidad y Sociedad', '2°', 2,
 'Motricidad fina y coordinación',
 'La motricidad fina: recortar con tijera, ensartar, abrochar, modelar, puntear, trazar dentro de límites. La coordinación ojo-mano. La precisión y el control del movimiento. La prensión correcta de los útiles. Las actividades de pinza para el aprestamiento a la escritura.',
 4, 4, 'Educación comunitaria'),

-- VIDA TIERRA TERRITORIO (3 contenidos)
('Inicial', 'Vida Tierra Territorio', '2°', 2,
 'Mi cuerpo por dentro y su cuidado',
 'Algunos órganos internos y sus funciones sencillas (corazón late, pulmones respiran, estómago digiere). Los huesos y los músculos que nos permiten movernos. La importancia de la alimentación, el ejercicio, el descanso y la higiene. El cuidado del cuerpo para crecer sanos.',
 1, 4, 'Educación inclusiva'),
('Inicial', 'Vida Tierra Territorio', '2°', 2,
 'Las plantas: partes, necesidades y cuidado',
 'Las partes de la planta (raíz, tallo, hojas, flor, fruto) y sus funciones sencillas. Lo que la planta necesita para vivir: agua, luz, aire y tierra. El ciclo de la planta (de la semilla a la planta). Las plantas útiles de la comunidad (alimento, medicina). El cuidado y el respeto por las plantas.',
 2, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '2°', 2,
 'Los animales y sus características',
 'Los animales domésticos y silvestres. Sus características (cómo son, qué comen, dónde viven, cómo nacen, cómo se desplazan). La clasificación sencilla de los animales. Los animales de las regiones de Bolivia. El cuidado, el respeto y la protección de los animales.',
 3, 4, 'Educación productiva territorial'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN (3 contenidos)
('Inicial', 'Ciencia Tecnología y Producción', '2°', 2,
 'Contamos hasta 20',
 'El conteo de cantidades hasta el 20. La asociación entre cantidad y numeral. El reconocimiento y el trazo de los números. La comparación de cantidades (más, menos, igual). El agregar y el quitar de forma sencilla. La resolución de problemas cotidianos con cantidades.',
 1, 4, 'Educación científica'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 2,
 'Medimos, comparamos y el tiempo',
 'La medición y comparación de objetos: largo/corto, alto/bajo, pesado/liviano, lleno/vacío. La medición con unidades no convencionales (palmos, pasos, vasos). Las nociones temporales: día/noche, días de la semana, antes/después, las rutinas. La sucesión de acontecimientos.',
 2, 4, 'Educación productiva'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 2,
 'Exploro y uso la tecnología',
 'La exploración del entorno con curiosidad e indagación. Los experimentos sencillos (mezclas, flotar y hundir). Los objetos tecnológicos del entorno y su uso adecuado y cuidado. La formulación de preguntas y predicciones. La descripción de lo observado y el registro con dibujos.',
 3, 4, 'Educación científica');

-- ── MOMENTOS DEL PROCESO FORMATIVO (4 por campo = 16) ──────────────

-- COSMOS Y PENSAMIENTO
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Inicial', 'Cosmos y Pensamiento', 'Práctica',
'En ronda, cada niño cuenta quiénes forman su familia y qué hacen juntos. Jugamos a representar oficios de la comunidad (el panadero, la médica, el agricultor). Conversamos sobre cómo agradecemos los alimentos y a la Madre Tierra. Mostramos qué cosas ya hacemos solos en casa. (Práctica)',
'30 min', 'Material: fotos de la familia, imágenes de oficios de la comunidad.'),

('Inicial', 'Cosmos y Pensamiento', 'Teoría',
'Con un cuento y láminas conocemos los ROLES de la familia y la comunidad y cómo nos ayudamos. Aprendemos la GRATITUD y el respeto a la Madre Tierra (Pachamama) y conocemos rituales sencillos de agradecimiento (la challa). Aprendemos el valor de la AUTONOMÍA y la RESPONSABILIDAD: hacer las cosas por uno mismo y cumplir nuestros compromisos. (Teoría)',
'40 min', 'Recursos: cuento, láminas de la familia, la comunidad y la Pachamama.'),

('Inicial', 'Cosmos y Pensamiento', 'Producción',
'Cada niño elabora el "árbol de mi familia" con dibujos de sus miembros. Hacemos un "mural de la gratitud" con lo que agradecemos a la familia, los alimentos y la naturaleza. Armamos el "cuadro de responsabilidades" del aula y cada niño elige una tarea para cumplir con autonomía durante la semana. (Producción)',
'60 min', 'Material: cartulina, marcadores, fotos, dibujos.'),

('Inicial', 'Cosmos y Pensamiento', 'Valoración',
'Reflexionamos en círculo: ¿Qué aprendí sobre mi familia y mi comunidad? ¿A qué o a quién le doy las gracias hoy? ¿Qué responsabilidad cumplí solo? ¿Qué fue lo más difícil? Expresamos cómo nos sentimos al final del día con las caritas de emociones. (Valoración)',
'20 min', 'OBLIGATORIO. Cumple Art. 4 del PDC (valoración metacognitiva).'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'Práctica',
'Jugamos a formar sílabas uniendo consonantes y vocales (ma, me, mi, mo, mu) y leemos palabras sencillas con imágenes. Mezclamos colores y observamos qué formas podemos crear. Escuchamos una música tradicional boliviana y nos movemos al ritmo. Recortamos con tijera siguiendo líneas. (Práctica)',
'30 min', 'Material: tarjetas de sílabas, témperas, música tradicional, tijeras, papel.'),

('Inicial', 'Comunidad y Sociedad', 'Teoría',
'Aprendemos a formar SÍLABAS y a unirlas para leer PALABRAS sencillas y significativas (mi nombre, mamá, papá), relacionando letra, sonido e imagen. Repasamos los COLORES y las FORMAS en nuestras creaciones. Conocemos algunas DANZAS de Bolivia y sus pasos. Aprendemos a usar las manos con precisión (MOTRICIDAD FINA): recortar, ensartar, puntear. (Teoría)',
'40 min', 'Recursos: tarjetas de sílabas y palabras, imágenes de danzas, materiales de motricidad fina.'),

('Inicial', 'Comunidad y Sociedad', 'Producción',
'Cada niño forma y lee sílabas y palabras con tarjetas y arma su nombre. Crea una obra plástica con colores y formas. Aprende los pasos de una danza boliviana y la baila en grupo. Realiza una actividad de motricidad fina: recortar una figura, ensartar cuentas o puntear el contorno de un dibujo. (Producción)',
'60 min', 'Material: tarjetas de sílabas, témperas, cuentas e hilo, tijeras, fichas de punteado.'),

('Inicial', 'Comunidad y Sociedad', 'Valoración',
'Reflexionamos juntos: ¿Qué sílabas y palabras pude leer? ¿Qué creé con los colores y las formas? ¿Qué danza aprendí? ¿Pude recortar y ensartar con cuidado? ¿Qué se me hizo difícil? Mostramos nuestros trabajos y aplaudimos a todos. (Valoración)',
'15 min', 'OBLIGATORIO.'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'Práctica',
'Ponemos la mano en el pecho para sentir el corazón y respiramos hondo para sentir los pulmones. Conversamos sobre cómo cuidamos nuestro cuerpo. Observamos una planta con lupa e identificamos sus partes. Miramos imágenes de animales y conversamos sobre dónde viven y qué comen. (Práctica)',
'30 min', 'Material: lupa, una planta real, imágenes de animales.'),

('Inicial', 'Vida Tierra Territorio', 'Teoría',
'Conocemos cómo funciona nuestro CUERPO por dentro de forma sencilla (el corazón late, los pulmones respiran, el estómago digiere) y cómo cuidarlo. Aprendemos las PARTES de la planta y lo que necesita para vivir, y el ciclo de la semilla a la planta. Conocemos las características de los ANIMALES (qué comen, dónde viven, cómo nacen) y aprendemos a clasificarlos y cuidarlos. (Teoría)',
'40 min', 'Recursos: lámina del cuerpo, lámina de la planta y su ciclo, imágenes de animales.'),

('Inicial', 'Vida Tierra Territorio', 'Producción',
'Dibujamos nuestro cuerpo y señalamos un órgano que aprendimos. Sembramos una semilla y dibujamos su ciclo (semilla, brote, planta). Elaboramos un "álbum de animales" donde cada niño dibuja un animal y dice qué come y dónde vive, y los clasificamos (domésticos/silvestres). (Producción)',
'60 min', 'Material: hojas, lápices, semillas, vasitos, tierra, imágenes de animales.'),

('Inicial', 'Vida Tierra Territorio', 'Valoración',
'Reflexionamos: ¿Qué aprendí sobre mi cuerpo por dentro? ¿Cómo cuido mi plantita y qué necesita? ¿Qué animal conocí mejor? ¿Cómo cuido a los animales y las plantas? Compartimos en círculo lo que más nos gustó. (Valoración)',
'20 min', 'OBLIGATORIO.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'Práctica',
'Contamos elementos hasta 20 y los asociamos con su numeral. Jugamos a juntar y quitar grupos de objetos. Medimos la mesa y la puerta con palmos y comparamos. Conversamos sobre qué hacemos en la mañana, la tarde y la noche, y los días de la semana. (Práctica)',
'30 min', 'Material: elementos para contar, tarjetas de números, objetos para medir.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Teoría',
'Aprendemos a contar y asociar cantidades hasta el 20 y a trazar los números, comparando (más, menos, igual). Aprendemos a MEDIR y COMPARAR con palmos y pasos (largo, pesado, lleno). Conocemos las NOCIONES de TIEMPO (día/noche, días de la semana, antes/después) y la sucesión de las rutinas. Conocemos cómo EXPLORAR: observar, preguntar y predecir. (Teoría)',
'40 min', 'Recursos: tarjetas de números, objetos para medir, calendario semanal.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Producción',
'Elaboramos un "tren de los números" hasta el 20 con la cantidad correspondiente. Medimos objetos del aula con palmos y los ordenamos. Armamos un "calendario de la semana" con las rutinas del día. Hacemos un experimento sencillo (qué flota y qué se hunde) prediciendo y comprobando, y lo registramos con dibujos. (Producción)',
'60 min', 'Material: cartulina, elementos para contar, objetos para medir, recipiente con agua y objetos.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Valoración',
'Reflexionamos en círculo: ¿Hasta qué número puedo contar ahora? ¿Qué medí y comparé? ¿Qué hago en cada momento del día? ¿Qué descubrí en el experimento? ¿Qué se me hizo difícil? Mostramos nuestros trabajos y contamos lo que aprendimos. (Valoración)',
'15 min', 'OBLIGATORIO.');

-- ── CRITERIOS DE EVALUACIÓN (3 por campo = 12) ─────────────────────

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
-- COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', 'SER',
 'Demuestra cariño y respeto por su familia y comunidad, gratitud hacia la Madre Tierra y autonomía y responsabilidad en sus actividades.',
 'actitudinal'),
('Inicial', 'Cosmos y Pensamiento', 'SABER',
 'Reconoce los roles de la familia y la comunidad, el valor de la gratitud y la espiritualidad y sus responsabilidades cotidianas.',
 'conceptual'),
('Inicial', 'Cosmos y Pensamiento', 'HACER',
 'Representa a su familia y comunidad, expresa gestos de gratitud y cumple con autonomía pequeñas responsabilidades.',
 'procedimental'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'SER',
 'Asume actitudes de escucha, disfrute y aprecio por la lectura, el arte, la danza y el trabajo cuidadoso con las manos.',
 'actitudinal'),
('Inicial', 'Comunidad y Sociedad', 'SABER',
 'Reconoce las sílabas y palabras sencillas, los colores y formas y los pasos de danzas tradicionales de Bolivia.',
 'conceptual'),
('Inicial', 'Comunidad y Sociedad', 'HACER',
 'Forma y lee sílabas y palabras, crea obras plásticas, participa en danzas y realiza actividades de motricidad fina con precisión.',
 'procedimental'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'SER',
 'Demuestra autocuidado del cuerpo y amor y respeto por las plantas y los animales de su entorno.',
 'actitudinal'),
('Inicial', 'Vida Tierra Territorio', 'SABER',
 'Reconoce el funcionamiento básico de su cuerpo, las partes y necesidades de las plantas y las características de los animales.',
 'conceptual'),
('Inicial', 'Vida Tierra Territorio', 'HACER',
 'Practica hábitos de cuidado del cuerpo, cuida una planta observando su ciclo y clasifica y describe animales de su entorno.',
 'procedimental'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'SER',
 'Demuestra curiosidad, autonomía y perseverancia al contar, medir y explorar su entorno.',
 'actitudinal'),
('Inicial', 'Ciencia Tecnología y Producción', 'SABER',
 'Reconoce los números y cantidades hasta el 20, las nociones de medida y tiempo y los objetos tecnológicos del entorno.',
 'conceptual'),
('Inicial', 'Ciencia Tecnología y Producción', 'HACER',
 'Cuenta y asocia cantidades hasta el 20, mide y compara objetos, ubica acontecimientos en el tiempo y explora con experimentos sencillos.',
 'procedimental');

-- ── RECURSOS DIDÁCTICOS (2 por campo = 8) ──────────────────────────

INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
-- COSMOS Y PENSAMIENTO
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Láminas de la familia, oficios y la Pachamama',
 'Imágenes de distintos tipos de familia, oficios de la comunidad y de la Madre Tierra (Pachamama) para trabajar los roles, la gratitud y la espiritualidad.'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Cuadro de responsabilidades del aula',
 'Cartulina con los nombres y fotos de los niños y dibujos de las tareas del aula para fomentar la autonomía y la responsabilidad en 2° año.'),

-- COMUNIDAD Y SOCIEDAD
('Comunidad y Sociedad', 'Inicial', 'material',
 'Tarjetas de sílabas y palabras',
 'Tarjetas con sílabas (combinaciones de consonantes y vocales) e imágenes para formar y leer palabras sencillas en el aprestamiento a la lectura.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Materiales de motricidad fina y danza',
 'Tijeras de punta roma, cuentas, hilos, fichas de punteado, témperas, e imágenes de danzas tradicionales de Bolivia para la expresión corporal.'),

-- VIDA TIERRA TERRITORIO
('Vida Tierra Territorio', 'Inicial', 'material',
 'Láminas del cuerpo, las plantas y los animales',
 'Lámina del cuerpo humano con órganos sencillos, lámina del ciclo de la planta e imágenes de animales domésticos y silvestres de Bolivia.'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Vasitos y semillas para el ciclo de la planta',
 'Vasitos con tierra y semillas (haba, frejol) para sembrar y observar el ciclo de la planta de la semilla a la planta durante el trimestre.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Tarjetas de números hasta 20 y calendario',
 'Tarjetas con los numerales hasta el 20 asociados a cantidades y un calendario semanal con las rutinas del día para las nociones temporales.'),
('Ciencia Tecnología y Producción', 'Inicial', 'recurso_natural',
 'Elementos naturales para contar y medir',
 'Semillas, piedritas y palitos para contar hasta 20, comparar, medir y para experimentos sencillos de flotar y hundir en la exploración del entorno.');


-- ─────────── iteracion-1f-inicial-2ano-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 1f — Inicial · 2° Año de Escolaridad · Trimestre 3
-- Los 4 campos de saberes y conocimientos
-- Base: Planes y Programas de Educación Inicial 2023
-- CIERRE DEL NIVEL INICIAL — listos para la primaria:
--   convivencia democrática, identidad cultural y proyecto del "ya soy grande" ·
--   lectura de palabras y oraciones, escritura del nombre, arte y juegos ·
--   salud y seguridad, ecosistemas y cuidado de la Madre Tierra ·
--   sumar y quitar, geometría y medida, ciencia y tecnología
-- ════════════════════════════════════════════════════════════════════

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ OBJETIVOS DE APRENDIZAJE (2 variantes × 4 campos = 8)          ║
-- ╚════════════════════════════════════════════════════════════════╝

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
-- CAMPO 1: COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', '2°', 3, 1,
 'Practica la convivencia democrática y la cooperación, valora su identidad cultural y la diversidad de Bolivia y se reconoce capaz y listo para nuevos retos, a través del juego y la participación, para fortalecer la autoestima, los valores sociocomunitarios y el paso a la primaria.',
 1, ARRAY['Educación intracultural e intercultural','Despatriarcalización'],
 'Variante A: enfoque convivencia, identidad cultural y autoestima. Cierre del nivel.'),
('Inicial', 'Cosmos y Pensamiento', '2°', 3, 1,
 'Convive cooperando y respetando acuerdos, reconoce y valora las tradiciones de su pueblo y la diversidad, y muestra confianza en sus capacidades para iniciar la primaria, mediante dinámicas grupales y la cosmovisión de los pueblos, para fortalecer la identidad y la convivencia armónica.',
 2, ARRAY['Educación descolonizadora','Educación comunitaria'],
 'Variante B: enfoque cooperación, identidad y confianza.'),

-- CAMPO 2: COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', '2°', 3, 1,
 'Lee palabras y oraciones cortas, escribe su nombre y palabras significativas, y expresa su creatividad con el arte y los juegos tradicionales, a través de la creación y el juego, para consolidar el aprestamiento a la lectoescritura y la expresión cultural al concluir el nivel inicial.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: enfoque lectura de oraciones y escritura del nombre.'),
('Inicial', 'Comunidad y Sociedad', '2°', 3, 1,
 'Comprende y lee palabras y oraciones sencillas, escribe su nombre y crea con el arte, la música y los juegos tradicionales, para consolidar las capacidades comunicativas, artísticas y motrices con miras a la primaria.',
 2, ARRAY['Educación comunitaria','Educación productiva'],
 'Variante B: enfoque consolidación de la lectoescritura y expresión.'),

-- CAMPO 3: VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', '2°', 3, 1,
 'Practica hábitos de salud y seguridad, reconoce los ecosistemas y paisajes de su entorno y participa en el cuidado de la Madre Tierra, a través de la observación y la experiencia, para asumir el autocuidado y el respeto por la naturaleza.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: enfoque salud-seguridad, ecosistemas y cuidado ambiental.'),
('Inicial', 'Vida Tierra Territorio', '2°', 3, 1,
 'Asume el cuidado de su salud y seguridad, observa y valora los ecosistemas y paisajes de Bolivia y practica el reciclaje y el cuidado del ambiente, para fortalecer hábitos de autocuidado y armonía con la Madre Tierra.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: enfoque autocuidado y cuidado de la naturaleza.'),

-- CAMPO 4: CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', '2°', 3, 1,
 'Resuelve problemas sencillos de agregar y quitar, reconoce figuras geométricas y medidas y explora la ciencia y la tecnología del entorno, mediante el juego y la manipulación de materiales, para desarrollar el pensamiento lógico-matemático y la resolución de problemas al concluir el nivel inicial.',
 1, ARRAY['Educación productiva','Educación científica'],
 'Variante A: enfoque sumar/quitar, geometría y exploración.'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 3, 1,
 'Junta y quita cantidades para resolver situaciones, reconoce figuras y mide objetos del entorno y explora fenómenos y tecnología, a través de la indagación y el juego, para desarrollar el razonamiento lógico y la curiosidad investigadora con miras a la primaria.',
 2, ARRAY['Educación productiva','Educación científica'],
 'Variante B: enfoque cálculo, geometría y ciencia.');

-- ── CONTENIDOS ──────────────────────────────────────────────────────

-- COSMOS Y PENSAMIENTO (3 contenidos)
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Cosmos y Pensamiento', '2°', 3,
 'Convivimos y cooperamos en democracia',
 'La convivencia democrática en el aula. El trabajo en equipo y la cooperación (el ayni). La toma de decisiones en grupo (votar, ponerse de acuerdo). El respeto de los acuerdos y la resolución pacífica de conflictos. La participación y la ayuda mutua en la comunidad.',
 1, 4, 'Educación comunitaria'),
('Inicial', 'Cosmos y Pensamiento', '2°', 3,
 'Mi identidad y la diversidad de Bolivia',
 'Mis raíces, mi pueblo y mis tradiciones familiares. La diversidad de pueblos, idiomas y culturas de Bolivia. El respeto a las diferencias y la interculturalidad. Las fiestas, danzas y costumbres de las regiones. El orgullo por la identidad propia y la riqueza cultural del país.',
 2, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Cosmos y Pensamiento', '2°', 3,
 'Ya soy grande: listo para nuevos retos',
 'El reconocimiento de los propios logros y capacidades ("ya puedo"). La confianza y la autoestima. Las expectativas y emociones ante el paso a la primaria. Las metas sencillas y los sueños. La valentía para enfrentar nuevos retos con esperanza.',
 3, 4, 'Despatriarcalización'),

-- COMUNIDAD Y SOCIEDAD (4 contenidos: lenguaje, plástica, música, psicomotricidad)
('Inicial', 'Comunidad y Sociedad', '2°', 3,
 'Leo palabras y oraciones',
 'La lectura de palabras y oraciones cortas con apoyo de imágenes. La unión de sílabas y palabras con sentido. La escritura del propio nombre y de palabras significativas. La comprensión de lo que se lee. La relación entre el habla, el dibujo y la escritura. El gusto por leer y escribir al iniciar la primaria.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe'),
('Inicial', 'Comunidad y Sociedad', '2°', 3,
 'Creo y me expreso con el arte',
 'La expresión plástica con diversas técnicas (pintura, collage, modelado, reciclaje). La representación creativa de la familia, la comunidad y la naturaleza. El uso de colores, formas y texturas. La apreciación de las obras propias y ajenas. El arte como forma de expresar ideas y emociones.',
 2, 4, 'Educación productiva'),
('Inicial', 'Comunidad y Sociedad', '2°', 3,
 'Música, danza y juegos tradicionales',
 'Las canciones, danzas y juegos tradicionales de Bolivia. El ritmo, la melodía y la expresión corporal. Los instrumentos y sonidos. Los juegos tradicionales (la rayuela, la cuerda, las rondas) y sus reglas. El disfrute y la valoración de la cultura a través de la música, la danza y el juego.',
 3, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Comunidad y Sociedad', '2°', 3,
 'Mi cuerpo coordinado y seguro',
 'La coordinación dinámica general (correr, saltar, lanzar, atrapar, trepar, equilibrarse). La motricidad fina consolidada (recortar, trazar, abrochar). La lateralidad y la ubicación en el espacio. Los juegos y circuitos motrices. La seguridad y el cuidado del cuerpo en el movimiento.',
 4, 4, 'Educación comunitaria'),

-- VIDA TIERRA TERRITORIO (3 contenidos)
('Inicial', 'Vida Tierra Territorio', '2°', 3,
 'Cuido mi salud y mi seguridad',
 'El autocuidado de la salud (alimentación, higiene, ejercicio, descanso). La prevención de accidentes en la casa, la escuela y la calle. Los peligros y las normas de seguridad. A quién pedir ayuda. El cuidado de uno mismo y de los demás al iniciar una etapa de mayor autonomía.',
 1, 4, 'Educación inclusiva'),
('Inicial', 'Vida Tierra Territorio', '2°', 3,
 'Los ecosistemas y paisajes de Bolivia',
 'Los ecosistemas y paisajes de Bolivia (altiplano, valles, llanos, selva) de forma sencilla. Las plantas y animales que viven en cada paisaje. Las relaciones entre los seres vivos y su entorno. La observación de la naturaleza. El cariño y el cuidado por los paisajes y la vida de nuestra tierra.',
 2, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '2°', 3,
 'Cuidamos la Madre Tierra',
 'El cuidado del medio ambiente: el agua, el aire, el suelo, las plantas y los animales. Los problemas (basura, contaminación) y las soluciones. El reciclaje y la reutilización (las 3R de forma sencilla). La separación de residuos. Las acciones cotidianas para cuidar la Madre Tierra y compromisos de cuidado.',
 3, 4, 'Educación productiva territorial'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN (3 contenidos)
('Inicial', 'Ciencia Tecnología y Producción', '2°', 3,
 'Sumamos y quitamos',
 'La resolución de problemas sencillos de agregar (sumar) y quitar (restar) con cantidades hasta el 20, usando elementos concretos. La correspondencia entre cantidad y numeral. El registro de las operaciones con dibujos y símbolos. La resolución de problemas cotidianos buscando soluciones.',
 1, 4, 'Educación científica'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 3,
 'Figuras, formas y medidas',
 'Las figuras geométricas (círculo, cuadrado, triángulo, rectángulo) en el entorno. Los cuerpos geométricos sencillos (pelota, caja). La clasificación, seriación y los patrones. La medición y comparación de longitud, peso y capacidad con unidades no convencionales. Las nociones espaciales.',
 2, 4, 'Educación productiva'),
('Inicial', 'Ciencia Tecnología y Producción', '2°', 3,
 'Ciencia y tecnología en mi vida',
 'La exploración científica del entorno: observar, preguntar, experimentar y concluir. Los experimentos sencillos (mezclas, cambios, flotar y hundir). Los objetos tecnológicos y su uso adecuado y cuidado. La tecnología que ayuda en la casa y la comunidad. La curiosidad investigadora y el cuidado al usar la tecnología.',
 3, 4, 'Educación científica');

-- ── MOMENTOS DEL PROCESO FORMATIVO (4 por campo = 16) ──────────────

-- COSMOS Y PENSAMIENTO
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Inicial', 'Cosmos y Pensamiento', 'Práctica',
'En ronda, proponemos una decisión del curso (elegir un juego o el nombre de la mascota del aula) y la tomamos votando o poniéndonos de acuerdo. Jugamos a un reto cooperativo donde ganamos solo si nos ayudamos. Conversamos sobre las tradiciones de nuestra familia y sobre cómo nos sentimos al pasar pronto a la primaria. (Práctica)',
'30 min', 'Material: imágenes de tradiciones, objetos para el reto cooperativo.'),

('Inicial', 'Cosmos y Pensamiento', 'Teoría',
'Con un cuento y títeres conocemos la CONVIVENCIA DEMOCRÁTICA: ponernos de acuerdo, votar, cooperar (ayni) y resolver los conflictos dialogando. Conocemos la DIVERSIDAD de pueblos, idiomas y culturas de Bolivia y aprendemos a respetar las diferencias. Reflexionamos sobre todo lo que YA PODEMOS HACER y conversamos con alegría y confianza sobre el paso a la PRIMARIA. (Teoría)',
'40 min', 'Recursos: títeres, láminas de la diversidad de Bolivia.'),

('Inicial', 'Cosmos y Pensamiento', 'Producción',
'Construimos juntos los "acuerdos de convivencia" y tomamos una decisión del curso votando. Cada niño elabora su "mural de la diversidad" con un elemento de una cultura de Bolivia. Hacemos el proyecto "Ya soy grande": cada niño dibuja algo que aprendió a hacer en el nivel inicial y un sueño para la primaria. (Producción)',
'60 min', 'Material: cartulina, marcadores, imágenes culturales, urna sencilla para votar.'),

('Inicial', 'Cosmos y Pensamiento', 'Valoración',
'Reflexionamos en círculo, cerrando el nivel inicial: ¿Cómo nos pusimos de acuerdo hoy? ¿Qué me gusta de la diversidad de Bolivia? ¿Qué aprendí a hacer y de qué estoy orgulloso? ¿Cómo me siento de pasar a la primaria? Expresamos nuestras emociones con las caritas. (Valoración)',
'20 min', 'OBLIGATORIO. Cumple Art. 4 del PDC (valoración metacognitiva).'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'Práctica',
'Leemos juntos palabras y oraciones cortas acompañadas de imágenes. Cada niño busca y arma su nombre con letras móviles. Exploramos materiales de arte y conversamos qué queremos crear. Cantamos y bailamos una danza tradicional y jugamos a un juego tradicional en el patio. (Práctica)',
'30 min', 'Material: tarjetas de palabras y oraciones, letras móviles, materiales de arte, música.'),

('Inicial', 'Comunidad y Sociedad', 'Teoría',
'Aprendemos a LEER palabras y oraciones cortas uniendo sílabas y a comprender lo que leemos, y a ESCRIBIR nuestro nombre y palabras significativas. Conocemos diversas TÉCNICAS de arte para expresarnos. Conocemos canciones, DANZAS y JUEGOS TRADICIONALES de Bolivia y sus reglas, y repasamos la COORDINACIÓN del cuerpo y el cuidado al movernos. (Teoría)',
'40 min', 'Recursos: tarjetas de palabras y oraciones, letras móviles, imágenes de danzas y juegos.'),

('Inicial', 'Comunidad y Sociedad', 'Producción',
'Cada niño lee y copia una oración corta y escribe su nombre completo. Crea una obra de arte libre con la técnica que elija. Aprende y baila una danza boliviana y participa en un juego tradicional respetando las reglas. Realizamos un circuito motor combinando correr, saltar y equilibrarse. (Producción)',
'60 min', 'Material: tarjetas de oraciones, hojas, materiales de arte, tiza para juegos, material del circuito.'),

('Inicial', 'Comunidad y Sociedad', 'Valoración',
'Reflexionamos juntos: ¿Qué palabras y oraciones pude leer? ¿Pude escribir mi nombre completo? ¿Qué creé con el arte? ¿Qué danza o juego tradicional disfruté? Mostramos nuestros trabajos y aplaudimos a todos por todo lo aprendido. (Valoración)',
'15 min', 'OBLIGATORIO.'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'Práctica',
'Jugamos a "¿Es seguro o peligroso?" con imágenes de situaciones de la casa y la calle. Conversamos sobre cómo cuidamos nuestra salud. Observamos imágenes de los paisajes de Bolivia (altiplano, valle, llano, selva) y los animales que viven en cada uno. Recogemos basura del patio para hablar de su cuidado. (Práctica)',
'30 min', 'Material: imágenes de seguridad y de los ecosistemas de Bolivia.'),

('Inicial', 'Vida Tierra Territorio', 'Teoría',
'Aprendemos a CUIDAR nuestra salud y a estar SEGUROS (prevenir accidentes, reconocer peligros, pedir ayuda). Conocemos los ECOSISTEMAS y PAISAJES de Bolivia (altiplano, valles, llanos, selva) y las plantas y animales de cada uno. Aprendemos a CUIDAR LA MADRE TIERRA: cuidar el agua, no contaminar, reciclar y separar los residuos (3R). (Teoría)',
'40 min', 'Recursos: láminas de seguridad, mapa con los ecosistemas de Bolivia, cajas de reciclaje.'),

('Inicial', 'Vida Tierra Territorio', 'Producción',
'Elaboramos un cartel de "Reglas de seguridad". Hacemos un "mapa vivo" de Bolivia ubicando plantas y animales en cada paisaje (altiplano, valle, llano, selva). Montamos la estación de reciclaje del aula y cada niño reutiliza un material para crear algo, asumiendo un compromiso de cuidado de la Madre Tierra. (Producción)',
'60 min', 'Material: cartulina, imágenes de plantas y animales, cajas de reciclaje, materiales reutilizables.'),

('Inicial', 'Vida Tierra Territorio', 'Valoración',
'Reflexionamos: ¿Qué aprendí para cuidarme y estar seguro? ¿Qué paisajes y animales de Bolivia conozco? ¿Qué hago para cuidar la Madre Tierra? ¿Qué compromiso asumo? Compartimos en círculo lo que más nos gustó. (Valoración)',
'20 min', 'OBLIGATORIO.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'Práctica',
'Resolvemos con semillas problemas de agregar y quitar: "Tengo 8 y me dan 4, ¿cuántas tengo?", "Tengo 12 y regalo 3, ¿cuántas quedan?". Buscamos figuras geométricas en el aula. Medimos y comparamos objetos. Hacemos un experimento: mezclamos agua con distintos elementos y observamos qué pasa. (Práctica)',
'30 min', 'Material: semillas, figuras geométricas, objetos para medir, agua y elementos para mezclar.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Teoría',
'Aprendemos a SUMAR (agregar) y QUITAR (sacar) con cantidades hasta el 20 para resolver problemas. Conocemos las FIGURAS geométricas y los cuerpos sencillos en el entorno, y repasamos la clasificación, la seriación y la MEDIDA. Aprendemos a hacer CIENCIA: observar, preguntar, experimentar y concluir, y conocemos la TECNOLOGÍA que usamos y cómo cuidarla. (Teoría)',
'40 min', 'Recursos: tarjetas de números, figuras geométricas, materiales para experimentos.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Producción',
'Jugamos a la "tiendita" resolviendo problemas de agregar y quitar con monedas y productos. Buscamos y dibujamos figuras geométricas del aula y medimos objetos con palmos. Hacemos un experimento sencillo (mezclas o flotar y hundir), predecimos, comprobamos y lo registramos con dibujos. (Producción)',
'60 min', 'Material: elementos para la tiendita, figuras geométricas, objetos para medir, recipiente con agua.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Valoración',
'Reflexionamos en círculo, cerrando el nivel inicial: ¿Pude resolver problemas sumando y quitando? ¿Qué figuras y medidas reconocí? ¿Qué descubrí en el experimento? ¿Qué tecnología uso y cómo la cuido? Mostramos nuestros trabajos y celebramos todo lo aprendido. (Valoración)',
'15 min', 'OBLIGATORIO.');

-- ── CRITERIOS DE EVALUACIÓN (3 por campo = 12) ─────────────────────

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
-- COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', 'SER',
 'Demuestra cooperación, respeto por la diversidad y confianza en sus capacidades en las actividades del aula y la comunidad.',
 'actitudinal'),
('Inicial', 'Cosmos y Pensamiento', 'SABER',
 'Reconoce las formas de convivencia democrática, la diversidad cultural de Bolivia y sus propios logros y capacidades.',
 'conceptual'),
('Inicial', 'Cosmos y Pensamiento', 'HACER',
 'Participa en decisiones de grupo, comparte una tradición cultural y expresa sus logros y metas para la primaria.',
 'procedimental'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'SER',
 'Asume actitudes de disfrute y aprecio por la lectura, la escritura, el arte, la danza y los juegos tradicionales.',
 'actitudinal'),
('Inicial', 'Comunidad y Sociedad', 'SABER',
 'Reconoce palabras y oraciones cortas, la escritura de su nombre y las danzas y juegos tradicionales de Bolivia.',
 'conceptual'),
('Inicial', 'Comunidad y Sociedad', 'HACER',
 'Lee palabras y oraciones, escribe su nombre, crea con el arte y participa en danzas y juegos con coordinación.',
 'procedimental'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'SER',
 'Demuestra autocuidado, prudencia ante los peligros y respeto y cuidado por los ecosistemas y la Madre Tierra.',
 'actitudinal'),
('Inicial', 'Vida Tierra Territorio', 'SABER',
 'Identifica las normas de seguridad, los ecosistemas y paisajes de Bolivia y las acciones de cuidado del ambiente y el reciclaje.',
 'conceptual'),
('Inicial', 'Vida Tierra Territorio', 'HACER',
 'Aplica normas de seguridad, ubica plantas y animales en los paisajes de Bolivia y participa en el reciclaje y el cuidado ambiental.',
 'procedimental'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'SER',
 'Demuestra curiosidad, autonomía y perseverancia al resolver problemas, medir y explorar la ciencia y la tecnología.',
 'actitudinal'),
('Inicial', 'Ciencia Tecnología y Producción', 'SABER',
 'Reconoce las operaciones de agregar y quitar hasta el 20, las figuras y medidas y las nociones de ciencia y tecnología.',
 'conceptual'),
('Inicial', 'Ciencia Tecnología y Producción', 'HACER',
 'Resuelve problemas de sumar y quitar, reconoce y mide figuras y objetos y realiza experimentos sencillos de exploración.',
 'procedimental');

-- ── RECURSOS DIDÁCTICOS (2 por campo = 8) ──────────────────────────

INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
-- COSMOS Y PENSAMIENTO
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Urna y material para decisiones de grupo',
 'Una caja decorada como urna, papeletas con imágenes y material para que los niños tomen decisiones de grupo votando y poniéndose de acuerdo (convivencia democrática).'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Imágenes de la diversidad cultural de Bolivia',
 'Láminas e imágenes de los pueblos, idiomas, danzas y vestimentas de las distintas regiones de Bolivia para valorar la identidad y la diversidad cultural.'),

-- COMUNIDAD Y SOCIEDAD
('Comunidad y Sociedad', 'Inicial', 'material',
 'Letras móviles y tarjetas de palabras y oraciones',
 'Letras móviles para armar palabras y el nombre, y tarjetas con palabras y oraciones cortas acompañadas de imágenes para la lectura inicial.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Materiales de arte, danza y juegos tradicionales',
 'Témperas, papeles, materiales reciclados, imágenes de danzas y elementos para juegos tradicionales (tiza para la rayuela, cuerda) para la expresión cultural.'),

-- VIDA TIERRA TERRITORIO
('Vida Tierra Territorio', 'Inicial', 'material',
 'Mapa de los ecosistemas de Bolivia',
 'Mapa o lámina de Bolivia con sus ecosistemas y paisajes (altiplano, valles, llanos, selva) e imágenes de las plantas y animales de cada uno para el mapa vivo.'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Cajas de reciclaje y láminas de seguridad',
 'Cajas decoradas para separar residuos, materiales reutilizables y láminas de situaciones de seguridad para la prevención de accidentes.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Ciencia Tecnología y Producción', 'Inicial', 'recurso_natural',
 'Elementos naturales para sumar, quitar y medir',
 'Semillas, piedritas y palitos para resolver problemas de agregar y quitar hasta el 20, contar, medir y para experimentos sencillos de exploración.'),
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Figuras geométricas y material de experimentos',
 'Figuras y cuerpos geométricos, recipientes con agua y objetos para flotar y hundir, y elementos para mezclas, en la exploración científica del entorno.');


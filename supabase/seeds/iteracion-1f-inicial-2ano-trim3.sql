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

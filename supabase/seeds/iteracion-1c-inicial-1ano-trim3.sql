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

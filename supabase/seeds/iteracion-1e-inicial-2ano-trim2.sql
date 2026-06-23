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

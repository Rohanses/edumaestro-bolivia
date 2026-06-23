-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2H · CATÁLOGO SEP · PRIMARIA 3° · TRIMESTRE 3
-- Consolidado de 4 áreas core: Comunicación y Lenguajes, Matemática,
-- Ciencias Naturales y Ciencias Sociales.
-- 4 áreas × 3 contenidos × 3 secuencias = 36 secuencias + 144 momentos
-- Alineado a RM N°0001/2026. Patrón DO $seed$ (pool compartido por área).
-- Ejecutar DESPUÉS de schema-v2.sql.
-- Consolidado desde scripts/ (mismo enfoque que iteracion-2c/2g).
-- Cs. Sociales T3 generado desde cero (no existía script previo).
-- ════════════════════════════════════════════════════════════════════

-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Comunicación y Lenguajes · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_papel uuid; v_rec_libros uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3, 1,
     'Desarrollamos el uso correcto de la ortografía y los signos de puntuación, el disfrute y la creación de poesía y textos líricos, y el reconocimiento de palabras de nuestras lenguas originarias, mediante la escritura cuidada, la expresión artística y el diálogo intercultural, para fortalecer la comunicación y la identidad plurilingüe.',
     1, ARRAY['Educación intracultural, intercultural y plurilingüe']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3, 1,
     'Aplicamos reglas básicas de ortografía y los signos de puntuación, creamos poemas, rimas y adivinanzas, y valoramos las lenguas originarias de Bolivia incorporando palabras de uso cotidiano, a través de juegos, recitales y producción escrita, fortaleciendo la riqueza expresiva de la comunicación.',
     2, ARRAY['Educación para la producción']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'SER',
     'Valora la escritura cuidada como muestra de respeto al lector, disfruta de la expresión poética y aprecia las lenguas originarias como parte de la identidad plurinacional.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'SABER',
     'Conoce reglas básicas de ortografía y el uso de los signos de puntuación, las características del texto poético (rima, verso) y palabras de uso común en una lengua originaria de Bolivia.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'HACER',
     'Escribe textos aplicando ortografía y signos de puntuación, crea poemas, rimas y adivinanzas, y emplea palabras de una lengua originaria en situaciones comunicativas sencillas.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Texto de aprendizaje de Comunicación y Lenguajes - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos de ortografía, poesía y lenguas originarias.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'material',
     'Materiales para escritura y recitales',
     'Hojas, cartulinas, marcadores de colores, tarjetas, un micrófono de juguete o de cartón para el recital, masking tape para exponer los poemas.') RETURNING id INTO v_rec_papel;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'material',
     'Poemas, rimas y palabras en lenguas originarias',
     'Selección de poemas y rimas infantiles, adivinanzas bolivianas, y un listado de palabras de uso cotidiano en quechua, aymara o guaraní según la región.') RETURNING id INTO v_rec_libros;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_papel, v_rec_libros];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3,
     'Ortografía y signos de puntuación',
     'Uso de mayúsculas. El punto, la coma y los signos de interrogación y exclamación. Reglas básicas: uso de la "r" y "rr", "c" y "qu", "g" y "j". La separación en sílabas. La escritura cuidada como respeto al lector.',
     1, 4, 'Educación para la producción') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3,
     'Poesía: rimas, versos y adivinanzas',
     'El texto poético: verso y estrofa. La rima: palabras que terminan con sonido parecido. Poemas, canciones, rimas y adivinanzas. La expresión de sentimientos a través de la poesía. Recitación con expresión.',
     2, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3,
     'Nuestras lenguas originarias',
     'Las lenguas originarias de Bolivia: quechua, aymara, guaraní y otras. Palabras de uso cotidiano: saludos, números, nombres de alimentos y animales. El valor de hablar más de una lengua. El respeto a la diversidad lingüística plurinacional.',
     3, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Ortografía y signos de puntuación
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: Los superhéroes de la ortografía
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra escribe en la pizarra una oración con errores divertidos (sin mayúscula, sin punto, con r y rr mal usadas). Los estudiantes, como "detectives ortográficos", encuentran los errores. Conversamos: ¿Por qué nos costó leerla? ¿Para qué sirven las reglas al escribir? (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos reglas básicas: la MAYÚSCULA va al inicio de la oración, en nombres propios y después del punto; el PUNTO cierra una idea. Aprendemos el uso de "r" suave (cara) y "rr" fuerte (carro), y de "c"/"qu" (casa, queso). Cada regla tiene su "superpoder" para escribir bien. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante crea su "carnet de superhéroe ortográfico" con un poder (ej. "El Capitán Mayúscula"). Luego corrigen un texto con errores aplicando las reglas y escriben 3 oraciones propias correctas usando mayúsculas, punto y las reglas de r/rr. Jugamos a un dictado divertido por equipos. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Compartimos las correcciones y verificamos juntos. Reflexionamos: ¿Por qué escribir bien es una forma de respetar a quien nos lee? ¿Qué regla me resultó más útil? Cada estudiante se compromete a cuidar una regla ortográfica en sus próximos escritos. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los superhéroes de la ortografía',
          'Juego de detectives y superhéroes para aplicar mayúsculas, punto y reglas de r/rr y c/qu en la escritura.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 INVESTIGATIVA: El misterio de los signos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra lee una misma oración de dos formas: como pregunta y como afirmación ("Vienes" / "¿Vienes?"). Los estudiantes notan que el tono cambia. Mostramos textos con y sin signos y vemos cuál se entiende mejor. Despertamos la curiosidad por para qué sirven los signos. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos los signos: la COMA (,) marca una pausa breve y separa elementos de una lista; los signos de INTERROGACIÓN (¿?) encierran las preguntas; los de EXCLAMACIÓN (¡!) expresan emoción o sorpresa. En español los signos de pregunta y exclamación se abren y se cierran. Practicamos leyendo con la entonación correcta. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada pareja recibe un texto corto sin signos de puntuación y debe "resolver el misterio" colocando comas, signos de interrogación y exclamación donde corresponda. Luego escriben un diálogo breve entre dos personajes usando preguntas, exclamaciones y una lista separada por comas. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Algunas parejas leen su diálogo con la entonación que marcan los signos. Reflexionamos: ¿Cómo cambian los signos lo que queremos decir? ¿Por qué ayudan a que el lector entienda nuestro mensaje? Valoramos los signos como guías de la lectura y la expresión. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El misterio de los signos',
          'Indagación sobre el uso de coma, interrogación y exclamación puntuando textos y creando diálogos expresivos.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 PRODUCTIVA: El libro de reglas del 3°
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Conversamos: ¿Qué reglas de escritura hemos aprendido este trimestre? Los estudiantes recuerdan las mayúsculas, el punto, la coma, las r/rr. Proponemos un reto productivo: "Vamos a crear nuestro propio libro de reglas para consultarlo siempre que escribamos." (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Repasamos y organizamos todas las reglas ortográficas vistas: mayúsculas, punto, coma, signos de interrogación y exclamación, r/rr, c/qu, g/j. Para cada regla acordamos un ejemplo claro y una forma fácil de recordarla. Distribuimos las reglas entre los grupos para que cada uno elabore una página del libro. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada grupo elabora su página del "Libro de reglas del 3°": escribe la regla con sus palabras, da 2 ejemplos correctos, dibuja una ilustración que ayude a recordarla y crea un ejercicio para los compañeros. Encuadernamos todas las páginas formando un libro de consulta que queda en el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Cada grupo presenta su página y propone su ejercicio al resto. Reflexionamos: ¿Nos servirá este libro para escribir mejor? ¿Qué regla nos costó más? Acordamos consultar el libro cuando tengamos dudas. Valoramos el trabajo colectivo que beneficia a todos. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El libro de reglas del 3°',
          'Elaboración colaborativa de un libro de consulta con las reglas ortográficas aprendidas, con ejemplos y ejercicios.',
          'productiva', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Poesía
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 LÚDICA: La fábrica de rimas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Empezamos con un juego de rimas: la maestra dice una palabra (gato) y los estudiantes buscan palabras que rimen (pato, zapato, rato). Hacemos varias rondas. Conversamos: ¿Qué tienen en común esas palabras? ¿Por qué suenan parecido al final? Activamos el oído para la rima. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos qué es la RIMA: cuando dos palabras terminan con un sonido parecido. Conocemos el VERSO (cada línea del poema) y la ESTROFA (un grupo de versos). Leemos un poema infantil sencillo e identificamos sus rimas y versos. Vemos que la poesía juega con los sonidos y las palabras. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'En la "fábrica de rimas", los estudiantes primero hacen una lista de palabras que riman por familias (-ato, -ón, -illa). Luego, en parejas, crean un poema corto de 4 versos con rima sobre un tema que elijan (un animal, la lluvia, su mamá). Lo escriben en una tarjeta decorada. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Las parejas leen sus poemas en voz alta. El grupo identifica las rimas. Reflexionamos: ¿Fue divertido jugar con las palabras? ¿Qué poema nos gustó por su sonido? Valoramos la poesía como una forma alegre y creativa de usar el lenguaje. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La fábrica de rimas',
          'Juegos de rima y creación de un poema breve, reconociendo verso, estrofa y rima.',
          'ludica', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CREATIVA: El recital de poesía
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra recita un poema con mucha expresión (gestos, pausas, tono). Luego lo lee de forma plana y aburrida. Los estudiantes comparan: ¿Cuál nos gustó más? ¿Por qué? Conversamos sobre cómo la forma de recitar le da vida al poema. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos a RECITAR con expresión: respetar las pausas (donde hay coma o final de verso), cambiar el tono según el sentimiento, usar gestos y mirar al público. Aprendemos que la poesía expresa SENTIMIENTOS (alegría, cariño, asombro). Practicamos recitar juntos un poema marcando las pausas y la entonación. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante elige un poema (uno conocido o el que escribió en la actividad anterior) y lo prepara para recitar: practica las pausas, los gestos y la entonación. Decoramos el aula como un escenario y organizamos el "Recital de poesía del 3°", donde cada uno recita su poema ante los compañeros con un micrófono de juguete. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Aplaudimos a cada participante del recital. Reflexionamos: ¿Cómo me sentí al recitar frente a mis compañeros? ¿Qué recitación me emocionó? Valoramos la valentía de expresarse en público y la belleza de compartir poesía. Felicitamos el esfuerzo de todos. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El recital de poesía',
          'Preparación y presentación de un recital de poesía con expresión, pausas y entonación.',
          'creativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INVESTIGATIVA: Las adivinanzas de mi tierra
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra plantea 3 adivinanzas bolivianas y los estudiantes las resuelven. Conversamos: ¿Quién les enseñó adivinanzas? ¿Conocen alguna que les contaron sus abuelos? Despertamos el interés por estas formas tradicionales de jugar con el lenguaje. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos que la ADIVINANZA es un texto breve, muchas veces con rima, que describe algo de forma escondida para que lo adivinemos. Analizamos cómo está hecha: da pistas sin decir el nombre. También conocemos los trabalenguas y las rondas como parte de la tradición oral. Aprendemos que estas formas se transmiten de boca en boca. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante investiga en casa una adivinanza, trabalenguas o ronda que conozca su familia y la trae escrita. Además, crean su propia adivinanza con rima sobre un objeto o animal. Reunimos todo en un "Libro de adivinanzas y juegos de palabras de nuestra tierra" ilustrado por los estudiantes. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Jugamos con las adivinanzas recopiladas: cada estudiante propone la suya y los demás adivinan. Reflexionamos: ¿De dónde vienen estas adivinanzas? ¿Por qué es importante no perder estos juegos de palabras? Valoramos la tradición oral como un tesoro cultural de nuestras familias. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Las adivinanzas de mi tierra',
          'Recopilación familiar y creación de adivinanzas con rima, valorando la tradición oral boliviana.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Nuestras lenguas originarias
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 CULTURAL: Saludos en mi lengua originaria
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra saluda en una lengua originaria de la región (¡Kamisaraki! en aymara, o ¡Imaynalla! en quechua). Conversamos: ¿Saben qué idiomas se hablan en Bolivia además del castellano? ¿Alguien en su familia habla otra lengua? Recogemos lo que conocen sobre las lenguas originarias. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos que en Bolivia se hablan muchas lenguas originarias: quechua, aymara, guaraní y más de 30 idiomas reconocidos. Aprendemos saludos y palabras de uso cotidiano en la lengua de nuestra región: saludar, dar las gracias, decir sí y no. Valoramos que hablar más de una lengua es una gran riqueza. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante elabora una "tarjeta de saludos" con al menos 4 palabras o frases en la lengua originaria de la región (saludo, gracias, sí, no) escritas y con su significado en castellano, ilustradas. Practicamos los saludos en parejas. Creamos un "rincón de la lengua originaria" en el aula con las tarjetas. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Nos saludamos entre todos usando la lengua originaria aprendida. Reflexionamos: ¿Por qué es importante conocer las lenguas de nuestros pueblos? ¿Cómo se sentiría una persona si valoramos su idioma? Valoramos las lenguas originarias como parte de nuestra identidad plurinacional. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Saludos en mi lengua originaria',
          'Aprendizaje de saludos y palabras cotidianas en la lengua originaria de la región con un rincón de tarjetas.',
          'cultural', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El memorama bilingüe
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Recordamos las palabras en lengua originaria que aprendimos. La maestra muestra imágenes de animales y alimentos y pregunta si saben cómo se dicen en quechua, aymara o guaraní (ej. uma = agua, jamp''atu = sapo). Jugamos a repetir las palabras nuevas. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos un grupo de palabras de uso cotidiano en la lengua originaria de la región: nombres de alimentos (papa, agua, maíz), animales (perro, gato, llama) y números del 1 al 5. Las practicamos en voz alta cuidando la pronunciación. Vemos cómo algunas palabras del castellano boliviano vienen de estas lenguas. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Elaboramos un "memorama bilingüe": cada estudiante hace pares de tarjetas, una con el dibujo y la palabra en castellano y otra con la palabra en la lengua originaria. Jugamos en grupos al memorama: hay que encontrar la pareja (dibujo + palabra originaria) y decirla en voz alta para ganar el par. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Cada grupo dice cuántas palabras nuevas aprendió en la lengua originaria. Reflexionamos: ¿Fue divertido aprender otra lengua jugando? ¿Qué palabra me gustó más? Valoramos el aprendizaje de las lenguas de nuestros pueblos como algo alegre y enriquecedor. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El memorama bilingüe',
          'Juego de memorama con palabras en castellano y en la lengua originaria para aprender vocabulario cotidiano.',
          'ludica', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INTEGRADA: La fiesta de las lenguas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Proponemos cerrar el año con una "Fiesta de las lenguas" que reúna todo lo aprendido. Conversamos: ¿Qué podríamos presentar? Recogemos ideas: recitar un poema, saludar en lengua originaria, mostrar adivinanzas, cantar una canción. Planificamos juntos la celebración. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Repasamos e integramos lo aprendido en el trimestre: la escritura cuidada, la poesía y rimas, y las palabras en lengua originaria. Organizamos los números artísticos de la fiesta y asignamos roles. Recordamos la importancia de expresarnos bien y de valorar todas las lenguas de Bolivia. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Realizamos la "Fiesta de las lenguas": por grupos o individualmente, los estudiantes presentan un poema recitado, una adivinanza, saludos y palabras en lengua originaria, y una canción o ronda. Exhibimos el libro de reglas, el libro de adivinanzas y el rincón de la lengua originaria elaborados durante el trimestre. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Cerramos la fiesta y reflexionamos sobre todo el año: ¿Qué fue lo que más disfruté aprendiendo a comunicarme? ¿Cómo puedo seguir cuidando mi forma de hablar y escribir? Cada estudiante comparte un aprendizaje del que se siente orgulloso. Celebramos juntos la riqueza de las lenguas de Bolivia. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La fiesta de las lenguas',
          'Celebración integradora de cierre con poesía, adivinanzas y lenguas originarias, articulando lo aprendido en el trimestre.',
          'integrada', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Matemática · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_concreto uuid; v_rec_geo uuid; v_rec_dinero uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 3, 1,
     'Desarrollamos el pensamiento lógico-matemático mediante el aprendizaje de la multiplicación, el reconocimiento de figuras y cuerpos geométricos y el manejo del dinero en situaciones cotidianas, aplicándolos a la resolución de problemas y a proyectos productivos, para fortalecer la convivencia y la economía comunitaria.',
     1, ARRAY['Educación productiva y comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 3, 1,
     'Aplicamos la multiplicación como suma abreviada, identificamos figuras planas y cuerpos geométricos en nuestro entorno y utilizamos el dinero boliviano en compras y ventas simuladas, mediante juegos, construcciones y ferias, fortaleciendo la resolución de problemas de la vida cotidiana.',
     2, ARRAY['Educación productiva', 'Educación matemática para la vida']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SER',
     'Demuestra perseverancia en la resolución de problemas, comparte estrategias con sus compañeros y valora el uso responsable del dinero y de los recursos en la vida comunitaria.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SABER',
     'Comprende la multiplicación como suma abreviada y las tablas hasta el 10, reconoce las figuras planas y los cuerpos geométricos, e identifica las monedas y billetes del sistema monetario boliviano.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'HACER',
     'Resuelve multiplicaciones sencillas, identifica y construye figuras y cuerpos geométricos, y realiza compras, ventas y cálculos de vuelto con dinero en situaciones simuladas.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Texto de aprendizaje de Matemática - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos de multiplicación, geometría y dinero.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Material concreto para multiplicar',
     'Semillas grandes (porotos, maíz), tapitas, palitos, hueveras o cajas para formar grupos iguales, tablero de multiplicar, tarjetas con las tablas.') RETURNING id INTO v_rec_concreto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Material geométrico',
     'Figuras de cartulina (cuadrado, triángulo, círculo, rectángulo), cuerpos geométricos (cajas, latas, pelotas, conos de papel), palitos y plastilina para construir, regla.') RETURNING id INTO v_rec_geo;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Dinero didáctico boliviano',
     'Réplicas de monedas (Bs 1, 2, 5) y billetes (Bs 10, 20, 50, 100) en cartulina, etiquetas de precios, productos de juguete o envases vacíos para la tienda del aula.') RETURNING id INTO v_rec_dinero;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_concreto, v_rec_geo, v_rec_dinero];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'La multiplicación como suma abreviada',
     'Concepto de multiplicación: suma de sumandos iguales. Las tablas de multiplicar hasta el 10. Multiplicación por una cifra. Resolución de problemas cotidianos con multiplicación.',
     1, 4, 'Educación productiva') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'Figuras planas y cuerpos geométricos',
     'Figuras planas: cuadrado, rectángulo, triángulo, círculo. Sus lados y vértices. Cuerpos geométricos: cubo, esfera, cilindro, cono. Identificación de formas geométricas en objetos del entorno.',
     2, 4, 'Educación productiva') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'El dinero y las operaciones',
     'Monedas y billetes de Bolivia. Valor del dinero. Compras y ventas: cálculo del total y del vuelto. Operaciones combinadas con dinero. El ahorro y el uso responsable del dinero.',
     3, 4, 'Educación productiva') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: La multiplicación
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: Los grupos saltarines
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Empezamos con un juego de agrupar: la maestra pide "fórmense en grupos de 2", luego "de 3", "de 5", y contamos cuántos hay en total. Conversamos: ¿Es más rápido contar de uno en uno o de grupo en grupo? Saltamos contando de 2 en 2 y de 5 en 5. Activamos la idea de sumar grupos iguales. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que MULTIPLICAR es sumar grupos iguales de forma abreviada: 3 grupos de 4 es 4+4+4 = 12, y se escribe 3 × 4 = 12. Conocemos los signos × (por) e = (igual) y las partes (factores y producto). Construimos juntos la tabla del 2 y del 5 saltando en la recta numérica. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Con material concreto (porotos en tapitas), cada estudiante representa multiplicaciones: forma los grupos, los suma y escribe la multiplicación correspondiente. Resolvemos en parejas tarjetas de "grupos iguales" (ej. 4 cajas con 3 huevos = 4×3). Jugamos al bingo de las tablas del 2 y del 5. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Por qué multiplicar es más rápido que sumar muchas veces? ¿Dónde usamos esto en la vida (comprar 3 panes a 2 Bs)? Cada estudiante dice una multiplicación que aprendió hoy. Valoramos el esfuerzo y la práctica para aprender las tablas. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los grupos saltarines',
          'La multiplicación como suma de grupos iguales, con material concreto, conteo saltado y bingo de tablas del 2 y del 5.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: La huerta multiplicadora
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos sobre cómo se siembra en filas: ¿Han visto un huerto o un sembradío? Las plantas se ordenan en filas y columnas. Mostramos una imagen de un huerto con plantas en filas iguales y preguntamos: ¿Cómo contamos cuántas plantas hay sin contar una por una? (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos la multiplicación con la idea de FILAS y COLUMNAS (arreglo rectangular): 4 filas de 3 plantas = 4 × 3 = 12 plantas. Vemos que da igual contar por filas o por columnas (propiedad conmutativa: 4×3 = 3×4). Construimos las tablas del 3 y del 4 con arreglos dibujados. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada grupo diseña en una cartulina su "huerta multiplicadora": dibuja un sembradío con filas y columnas de plantas (semillas pegadas o dibujadas) y escribe la multiplicación que representa cuántas plantas tiene en total. Crean al menos 3 huertas distintas con diferentes multiplicaciones y las resuelven. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada grupo presenta su huerta y la multiplicación que la representa. Reflexionamos: ¿Cómo nos ayuda la multiplicación a contar cosas ordenadas en filas? ¿Dónde más vemos arreglos así (azulejos, cajas de huevos, sillas del aula)? Valoramos la utilidad de la multiplicación en el trabajo productivo. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La huerta multiplicadora',
          'La multiplicación como arreglo rectangular (filas y columnas) mediante el diseño de huertas, con tablas del 3 y del 4.',
          'productiva', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 INVESTIGATIVA: Los descubridores de patrones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'La maestra muestra una tabla de multiplicar completa (cuadro de doble entrada) y propone el reto: "Esta tabla esconde muchos secretos, ¿podemos descubrirlos?" Los estudiantes observan y comentan lo que notan: números que se repiten, filas que crecen. Despertamos la curiosidad por los patrones. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Investigamos patrones de las tablas: la del 2 da números pares; la del 5 termina en 0 o 5; la del 10 solo agrega un cero; multiplicar por 1 deja el mismo número; multiplicar por 0 da 0. Aprendemos estos "trucos" para memorizar más fácil y completamos las tablas del 6 al 10 apoyándonos en lo que ya sabemos. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada pareja recibe una tabla pitagórica (cuadro de multiplicar) y la colorea buscando patrones: pintan de un color los números pares, de otro los múltiplos de 5, etc. Anotan en una ficha 3 patrones que descubrieron. Luego se ponen a prueba resolviendo multiplicaciones usando los trucos hallados. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada pareja comparte un patrón que descubrió. Reflexionamos: ¿Qué truco me ayuda más a recordar las tablas? ¿Por qué las matemáticas tienen patrones tan ordenados? Valoramos el descubrimiento propio como una forma poderosa de aprender. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los descubridores de patrones',
          'Exploración de patrones en la tabla pitagórica para aprender trucos de memorización y completar las tablas del 6 al 10.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Figuras planas y cuerpos geométricos
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Cazadores de formas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Proponemos una "cacería de formas" por el aula: los estudiantes buscan objetos con forma de cuadrado, círculo, triángulo y rectángulo (ventana, reloj, escuadra, puerta). Cada uno señala lo que encontró. Recogemos los hallazgos y los agrupamos por forma en la pizarra. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las FIGURAS PLANAS y sus características: el CUADRADO (4 lados iguales), el RECTÁNGULO (4 lados, 2 largos y 2 cortos), el TRIÁNGULO (3 lados) y el CÍRCULO (sin lados, redondo). Aprendemos qué son los LADOS y los VÉRTICES (las esquinas) y contamos cuántos tiene cada figura. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante completa una ficha de investigación: dibuja cada figura plana, escribe cuántos lados y vértices tiene y anota 2 objetos del aula o de su casa que tengan esa forma. Luego, con palitos y plastilina, construyen las figuras (el círculo con una cuerda o tapa). Exponemos las figuras construidas. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada estudiante muestra sus figuras y dice sus lados y vértices. Reflexionamos: ¿Qué forma es la más común en el aula? ¿Por qué muchas cosas son rectangulares (puertas, hojas, ventanas)? Valoramos la presencia de la geometría en todo lo que nos rodea. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Cazadores de formas',
          'Identificación de figuras planas en el entorno, estudio de lados y vértices y construcción de figuras con palitos.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CREATIVA: El cuadro geométrico
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Mostramos obras de arte o tejidos bolivianos (aguayos) hechos con figuras geométricas. Conversamos: ¿Qué figuras ven en este tejido? ¿Se puede hacer un dibujo bonito solo con cuadrados, triángulos y círculos? Animamos la creatividad con formas. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Repasamos las figuras planas y observamos cómo se combinan: dos triángulos forman un cuadrado, varios cuadrados forman un rectángulo grande. Aprendemos que con figuras simples podemos componer figuras y dibujos más complejos. Vemos cómo el aguayo usa la simetría y la repetición de figuras. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante crea un "cuadro geométrico": recorta figuras planas de cartulina de colores (cuadrados, triángulos, círculos, rectángulos) y las combina pegándolas para formar un dibujo (una casa, un animal, un robot, un paisaje). Debajo, cuenta y anota cuántas figuras de cada tipo usó. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Montamos una galería con los cuadros geométricos. Cada estudiante presenta su obra y dice qué figuras usó y cuántas. Reflexionamos: ¿Cómo nos ayudaron las figuras para crear arte? ¿Qué figura fue la más útil? Valoramos la unión de las matemáticas con la creatividad y el arte. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El cuadro geométrico',
          'Composición artística con figuras planas recortadas, inspirada en los tejidos bolivianos, contando las figuras usadas.',
          'creativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 PRODUCTIVA: Constructores de cuerpos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'La maestra muestra objetos reales: una caja (cubo), una pelota (esfera), una lata (cilindro) y un cono de helado o sombrero de fiesta (cono). Los estudiantes los tocan y describen: ¿rueda o no rueda? ¿tiene esquinas? ¿tiene caras planas? Exploramos las diferencias con los cuerpos en la mano. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos los CUERPOS GEOMÉTRICOS: el CUBO (6 caras cuadradas, como un dado), el CILINDRO (rueda y tiene 2 caras circulares, como una lata), la ESFERA (rueda en todas direcciones, como una pelota) y el CONO (una punta y una base circular). Diferenciamos los que ruedan de los que no, y relacionamos cada cuerpo con objetos cotidianos. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Por grupos, los estudiantes construyen cuerpos geométricos con material reciclado: arman un cubo con cartulina (plantilla), forman un cilindro enrollando papel, hacen un cono y usan una bola de papel como esfera. Con sus cuerpos construyen una "maqueta de la ciudad geométrica" (edificios cúbicos, tanques cilíndricos, etc.). (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada grupo presenta su ciudad geométrica e identifica los cuerpos usados. Reflexionamos: ¿Qué cuerpo fue más fácil de construir? ¿Por qué los tanques de agua son cilíndricos y las cajas son cúbicas? Valoramos cómo la geometría sirve para construir y diseñar cosas reales. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Constructores de cuerpos',
          'Construcción de cuerpos geométricos con material reciclado y una maqueta de "ciudad geométrica" que los integra.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: El dinero y las operaciones
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 PRODUCTIVA: La tienda del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Han ido a comprar a la tienda? ¿Qué monedas y billetes conocen? La maestra muestra réplicas del dinero boliviano (monedas de 1, 2, 5 Bs y billetes de 10, 20, 50, 100). Los estudiantes los reconocen y los ordenan de menor a mayor valor. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos el valor de cada moneda y billete boliviano y cómo combinarlos para formar una cantidad (ej. 7 Bs = 5 + 2, o 2+2+2+1). Aprendemos a calcular el TOTAL de una compra sumando los precios, y el VUELTO restando del dinero entregado. Practicamos con ejemplos sencillos en la pizarra. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Montamos la "Tienda del aula": exhibimos productos (envases vacíos, frutas de juguete) con etiquetas de precio. Por turnos, unos estudiantes son vendedores y otros compradores con el dinero didáctico. Realizan compras reales: calculan el total, pagan y cobran o reciben el vuelto correctamente. Anotan sus operaciones en una hoja de "caja". (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cerramos la tienda y revisamos las hojas de caja. Reflexionamos: ¿Fue fácil calcular el vuelto? ¿Por qué es importante saber manejar el dinero? Conversamos sobre el ahorro y el uso responsable del dinero en la familia. Cada estudiante dice para qué le gustaría ahorrar. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La tienda del aula',
          'Tienda simulada con dinero didáctico boliviano para calcular totales y vueltos, reflexionando sobre el ahorro.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El mercado de las multiplicaciones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Planteamos situaciones del mercado: "Si una naranja cuesta 2 Bs, ¿cuánto cuestan 4 naranjas?" Los estudiantes resuelven oralmente y notamos que aquí usamos la multiplicación junto con el dinero. Activamos las dos ideas: precios y cantidades. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a resolver problemas de compra con multiplicación: cuando compramos varias unidades del mismo producto, multiplicamos el precio por la cantidad (3 panes a 2 Bs = 3 × 2 = 6 Bs). Combinamos multiplicación y suma para compras de varios productos. Practicamos leyendo bien el problema antes de calcular. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Jugamos al "Mercado de las multiplicaciones" por equipos: cada equipo recibe una lista de compras (ej. 4 panes a 2 Bs, 3 jugos a 5 Bs) y, con dinero didáctico, debe calcular cuánto pagar en total usando multiplicación y suma. Resuelven varias tarjetas de problemas y ganan puntos por respuestas correctas y bien explicadas. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Comparamos las soluciones de los equipos y vemos distintas formas de llegar al resultado. Reflexionamos: ¿La multiplicación nos hizo más rápido el cálculo de las compras? ¿Dónde usaré esto cuando ayude a comprar en casa? Valoramos la matemática como herramienta para la vida diaria. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El mercado de las multiplicaciones',
          'Resolución de problemas de compra que combinan multiplicación y suma con dinero didáctico, por equipos.',
          'ludica', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INVESTIGATIVA: El proyecto de ahorro
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos sobre el ahorro: ¿Alguna vez ahorraron para comprar algo? ¿Cómo lo hicieron? Planteamos un reto: "¿Cuánto tiempo nos tomaría ahorrar para comprar algo si guardamos un poco cada día?" Despertamos el interés por planificar el dinero. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos qué es AHORRAR: guardar parte del dinero para una meta futura. Vemos cómo calcular un ahorro acumulado usando suma o multiplicación (si guardo 2 Bs por día, en 5 días tengo 2×5 = 10 Bs). Aprendemos a planificar: definir una meta, cuánto cuesta y cuánto ahorrar cada día o semana. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora su "plan de ahorro": elige una meta imaginaria (un juguete de 30 Bs, un libro de 20 Bs), decide cuánto ahorrará por día o semana y calcula en una tabla cuántos días o semanas necesitará para juntar el dinero. Investigan también, preguntando en casa, cómo ahorra su familia. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada estudiante presenta su plan de ahorro. Reflexionamos: ¿Es difícil ahorrar? ¿Vale la pena esperar para conseguir lo que queremos? ¿Cómo ahorra mi familia? Valoramos el ahorro y el uso responsable del dinero como un hábito importante para la vida y la economía de la familia. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El proyecto de ahorro',
          'Elaboración de un plan de ahorro personal con cálculos de acumulación, vinculando matemática y educación financiera.',
          'investigativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Naturales · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_cuerpo uuid; v_rec_exp uuid; v_rec_recic uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3, 1,
     'Desarrollamos el conocimiento del cuerpo humano y sus cuidados, las características de la materia y sus cambios, y el cuidado del medio ambiente, mediante la observación, la experimentación y acciones de conservación, para fortalecer la salud integral y la convivencia armónica con la Madre Tierra.',
     1, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3, 1,
     'Identificamos las partes y funciones del cuerpo humano y su cuidado, reconocemos los estados y cambios de la materia, y practicamos acciones de cuidado del medio ambiente, a través de experimentos, hábitos saludables y proyectos de reciclaje, valorando la vida y la naturaleza.',
     2, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SER',
     'Valora su cuerpo y su salud, demuestra responsabilidad en el cuidado del medio ambiente y muestra actitudes de higiene, alimentación sana y respeto por la naturaleza.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SABER',
     'Conoce las principales partes y funciones del cuerpo humano y sus cuidados, los estados y cambios de la materia, y las acciones para el cuidado del medio ambiente.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'HACER',
     'Identifica y representa las partes del cuerpo humano, realiza experimentos sencillos sobre los cambios de la materia y participa en acciones de reciclaje y cuidado ambiental.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Naturales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre el cuerpo humano, la materia y el medio ambiente.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Material sobre el cuerpo humano',
     'Láminas del cuerpo humano, papelógrafos, siluetas de cuerpo en papel kraft, marcadores, alimentos reales o de juguete para el plato saludable, espejo.') RETURNING id INTO v_rec_cuerpo;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Material para experimentos con la materia',
     'Agua, hielo, sal, azúcar, vasos transparentes, globos, objetos sólidos, líquidos y gaseosos para clasificar, cucharas, recipientes.') RETURNING id INTO v_rec_exp;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Materiales reciclables y para clasificar',
     'Envases plásticos, papeles, cartones, latas limpias, cajas rotuladas para separar residuos, materiales para manualidades con reciclaje.') RETURNING id INTO v_rec_recic;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_cuerpo, v_rec_exp, v_rec_recic];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'El cuerpo humano y su cuidado',
     'Partes del cuerpo humano. Los sentidos. Órganos principales y sus funciones básicas (corazón, pulmones, estómago). La alimentación saludable. La higiene personal. El cuidado del cuerpo y la prevención de enfermedades.',
     1, 4, 'Educación en convivencia con la naturaleza y salud comunitaria') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'La materia y sus cambios',
     'La materia: todo lo que ocupa un lugar. Estados de la materia: sólido, líquido y gaseoso. Características de cada estado. Cambios de la materia por el calor y el frío. Mezclas sencillas en la vida cotidiana.',
     2, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'El cuidado del medio ambiente',
     'El medio ambiente y la Madre Tierra. La contaminación: causas y consecuencias. Las 3R: reducir, reutilizar y reciclar. La separación de residuos. Acciones para cuidar la naturaleza en la escuela y la comunidad.',
     3, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: El cuerpo humano y su cuidado
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: El mapa de mi cuerpo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Jugamos a "Simón dice" señalando partes del cuerpo (cabeza, hombros, rodillas). Conversamos: ¿Qué partes del cuerpo conocemos por fuera? ¿Y por dentro? ¿Saben qué hay dentro de nuestro pecho y nuestra barriga? Recogemos sus ideas sobre el interior del cuerpo. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes externas (cabeza, tronco, extremidades) y algunos órganos internos importantes y su función: el CORAZÓN bombea la sangre, los PULMONES nos permiten respirar, el ESTÓMAGO digiere los alimentos, el CEREBRO piensa y dirige el cuerpo. Vemos que todos los órganos trabajan juntos para mantenernos vivos y sanos. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, dibujan la silueta de un compañero en papel kraft grande. Luego ubican y dibujan dentro los órganos principales (corazón, pulmones, estómago, cerebro) y los rotulan con su función. Creamos el "Mapa de nuestro cuerpo" que exhibimos en el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su mapa del cuerpo y explica un órgano. Reflexionamos: ¿Por qué es importante conocer nuestro cuerpo? ¿Cómo podemos cuidar el corazón y los pulmones? Valoramos nuestro cuerpo como algo maravilloso que debemos cuidar. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El mapa de mi cuerpo',
          'Construcción de una silueta corporal con los órganos principales y sus funciones rotuladas.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: El plato saludable
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos sobre lo que comemos: ¿Qué desayunaste hoy? ¿Qué comidas te gustan? ¿Cuáles crees que son sanas y cuáles no? Cada estudiante comparte su comida favorita y la maestra las anota agrupando en "más sanas" y "menos sanas". (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre la ALIMENTACIÓN SALUDABLE: necesitamos comer variado: frutas y verduras (vitaminas), cereales y tubérculos como la papa y el arroz (energía), carnes, huevos y legumbres (para crecer fuertes), y tomar mucha agua. Aprendemos a preferir alimentos naturales de nuestra tierra frente a las golosinas y gaseosas. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora su "Plato saludable": en un plato de cartulina dibuja o pega recortes de una comida equilibrada con frutas, verduras, cereales y proteínas de la región. Diseñan también un menú saludable para un día. Exponemos los platos en una "Feria de la buena alimentación". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Recorremos la feria y comentamos los platos. Reflexionamos: ¿Mi alimentación es saludable? ¿Qué podría mejorar? ¿Qué alimento sano de mi región voy a comer más? Cada estudiante asume un compromiso de alimentación saludable. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El plato saludable',
          'Diseño de un plato y menú saludable con alimentos de la región, valorando la buena alimentación.',
          'productiva', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: Los detectives de los sentidos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Jugamos a explorar con los sentidos: con los ojos cerrados, los estudiantes adivinan un sonido, un olor (una fruta), una textura (algodón, lija) y un sabor seguro. Conversamos: ¿Cómo supimos qué era sin ver? ¿Qué partes del cuerpo usamos? Activamos la idea de los 5 sentidos. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos los 5 SENTIDOS y sus órganos: la VISTA (ojos), el OÍDO (oídos), el OLFATO (nariz), el GUSTO (lengua) y el TACTO (piel). Cada sentido nos da información del mundo y nos ayuda a cuidarnos del peligro. Aprendemos a cuidar nuestros sentidos (no gritar al oído, proteger los ojos del sol, lavarnos las manos). (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Montamos 5 estaciones, una por sentido, con retos: en "vista" identifican colores y formas; en "oído" adivinan sonidos; en "olfato" reconocen olores; en "gusto" prueban sabores (dulce, salado, ácido); en "tacto" adivinan texturas. Cada estudiante registra en una ficha qué sentido usó en cada estación y qué descubrió. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Comentamos la experiencia de las estaciones. Reflexionamos: ¿Qué sentido me pareció más sorprendente? ¿Cómo viviría una persona que no puede ver u oír? ¿Cómo cuido mis sentidos? Valoramos los sentidos como regalos que nos conectan con el mundo y aprendemos a respetar a quienes tienen alguna discapacidad. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los detectives de los sentidos',
          'Estaciones de exploración de los 5 sentidos con retos sensoriales y reflexión sobre su cuidado.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: La materia y sus cambios
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Sólido, líquido o gas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra muestra varios objetos y sustancias: una piedra, agua en un vaso, aire en un globo. Conversamos: ¿En qué se parecen y en qué se diferencian? ¿Cuál tiene forma fija? ¿Cuál toma la forma del recipiente? ¿El aire es algo? Recogemos sus ideas sobre la materia. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que la MATERIA es todo lo que ocupa un lugar y tiene peso. Tiene 3 estados: SÓLIDO (forma fija, como la piedra y la madera), LÍQUIDO (toma la forma del recipiente y se puede verter, como el agua) y GASEOSO (no tiene forma y llena todo el espacio, como el aire). Damos ejemplos de cada estado de nuestro entorno. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, los estudiantes reciben varios objetos y sustancias y los clasifican en una tabla de 3 columnas: SÓLIDO, LÍQUIDO, GASEOSO. Hacen experimentos: vierten agua en distintos recipientes para ver que cambia de forma, inflan un globo para "atrapar" aire. Registran sus observaciones con dibujos en una ficha. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo comparte su clasificación. Reflexionamos: ¿Cómo distinguimos un sólido de un líquido? ¿El aire es materia aunque no lo veamos? ¿Dónde vemos los 3 estados en la cocina de casa? Valoramos la observación cuidadosa como herramienta de la ciencia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Sólido, líquido o gas',
          'Clasificación experimental de objetos y sustancias según su estado, comprobando la forma de cada uno.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 LÚDICA: El laboratorio de los cambios
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Mostramos un cubo de hielo y preguntamos: ¿Qué le pasará si lo dejamos al sol? ¿Y si calentamos agua? ¿La materia puede cambiar? Los estudiantes predicen qué ocurrirá. Anotamos las predicciones para comprobarlas luego en el "laboratorio". (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que la materia puede CAMBIAR DE ESTADO con el calor y el frío: el hielo se DERRITE y se vuelve agua (sólido a líquido); el agua se EVAPORA y se vuelve vapor (líquido a gas); el vapor frío se vuelve agua (gas a líquido); el agua en el congelador se vuelve hielo (líquido a sólido). El calor y el frío son los responsables de estos cambios. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En el "laboratorio de los cambios" realizamos experimentos guiados: derretimos hielo y medimos cuánto tarda; observamos cómo el agua caliente produce vapor; disolvemos sal y azúcar en agua (mezclas). Cada estudiante completa una "bitácora del científico" anotando qué hizo, qué predijo y qué ocurrió realmente. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Comparamos las predicciones con los resultados. Reflexionamos: ¿Acertamos en nuestras predicciones? ¿Qué hace que la materia cambie de estado? ¿Dónde vemos estos cambios al cocinar o al hacer dulces? Valoramos el método de predecir, observar y comprobar como forma de hacer ciencia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El laboratorio de los cambios',
          'Experimentos de cambios de estado (derretir, evaporar, disolver) con predicción y bitácora científica.',
          'ludica', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 PRODUCTIVA: Pequeños cocineros científicos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos: ¿Han visto cómo cambian los alimentos al cocinarlos? ¿Qué le pasa al huevo cuando se fríe? ¿Y a la gelatina cuando se enfría? Los estudiantes comparten cambios que han observado en la cocina de casa. Notamos que cocinar es pura ciencia. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que al preparar alimentos también ocurren cambios de la materia: el agua que hierve se evapora, la gelatina líquida se vuelve sólida al enfriar, el azúcar se disuelve en el agua formando una mezcla. Diferenciamos los cambios que se pueden revertir (derretir/congelar) de los que no (cocinar un huevo). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Preparamos una receta sencilla y segura que muestre cambios de la materia (por ejemplo, una limonada donde se disuelve azúcar, o gelatina si hay condiciones). Los estudiantes observan y registran cada cambio en una "ficha de cocina científica": qué estado tenía el ingrediente antes y después, y qué provocó el cambio (mezclar, enfriar). (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Disfrutamos del resultado y reflexionamos: ¿Qué cambios de la materia vimos al preparar nuestra receta? ¿Cuáles se pueden deshacer y cuáles no? Valoramos que la ciencia está presente en la cocina de nuestras casas y en el trabajo diario de nuestras familias. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Pequeños cocineros científicos',
          'Preparación de una receta sencilla para observar los cambios de la materia, distinguiendo los reversibles de los irreversibles.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: El cuidado del medio ambiente
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Los guardianes de la Madre Tierra
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Salimos a observar (o miramos imágenes de) nuestro entorno: ¿Hay basura en la calle o el patio? ¿El aire está limpio? ¿Los ríos están sanos? Los estudiantes identifican problemas ambientales de su comunidad y conversamos sobre cómo los hacemos las personas. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos qué es la CONTAMINACIÓN: cuando ensuciamos el aire, el agua o la tierra y dañamos la naturaleza. Conocemos sus causas (basura, humo, quema) y consecuencias (enfermedades, animales que mueren, ríos sucios). Aprendemos que la Madre Tierra (Pachamama) nos da todo y debemos cuidarla y devolverle el respeto. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada grupo investiga un problema ambiental de su comunidad y elabora un cartel-diagnóstico: cuál es el problema, qué lo causa, a qué afecta y una solución que proponen. Realizamos una pequeña acción concreta: una limpieza del patio o aula separando lo que recogemos. Documentamos la acción con dibujos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su diagnóstico y su solución. Reflexionamos: ¿Qué problema ambiental me preocupa más? ¿Qué puedo hacer yo, aunque sea pequeño? Nos comprometemos como "Guardianes de la Madre Tierra" del 3°. Valoramos el cuidado del ambiente como una responsabilidad de todos. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los guardianes de la Madre Tierra',
          'Diagnóstico de un problema ambiental de la comunidad con propuesta de solución y una acción concreta de limpieza.',
          'investigativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: La estación de reciclaje
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Mostramos una bolsa con residuos limpios variados (papel, plástico, lata, cáscara). Preguntamos: ¿Toda la basura es igual? ¿Se puede aprovechar algo de esto? Los estudiantes opinan sobre qué se puede volver a usar. Despertamos la idea de separar y aprovechar los residuos. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las 3R: REDUCIR (usar menos y no desperdiciar), REUTILIZAR (volver a usar las cosas, como un frasco) y RECICLAR (transformar materiales en cosas nuevas, como el papel). Aprendemos a separar los residuos: papel, plástico, orgánico (restos de comida). Cada tipo va a un lugar distinto para poder aprovecharlo. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Montamos la "Estación de reciclaje del aula": decoramos y rotulamos cajas para separar papel, plástico y orgánico. Además, cada estudiante reutiliza un material reciclable para crear algo útil (un portalápices con una lata, un florero con una botella). Exponemos las creaciones recicladas. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Presentamos las creaciones recicladas y la estación de reciclaje. Reflexionamos: ¿Es difícil separar la basura? ¿Qué cosa reutilizable hice? ¿Cómo enseño a mi familia a reciclar? Nos comprometemos a usar la estación de reciclaje todos los días. Valoramos el reciclaje como una forma de cuidar la Madre Tierra. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La estación de reciclaje',
          'Montaje de una estación de separación de residuos y creación de objetos útiles con material reutilizado, aplicando las 3R.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: El mural verde de mi escuela
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Imaginamos juntos: ¿Cómo sería nuestra comunidad si todos cuidáramos la naturaleza? Los estudiantes describen una comunidad limpia, con árboles, aire puro y animales sanos. Proponemos crear un gran mural que muestre ese sueño y nos inspire a cuidarla. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Repasamos e integramos todo lo aprendido sobre el cuidado del ambiente: no contaminar, aplicar las 3R, cuidar el agua, las plantas y los animales, respetar la Madre Tierra. Acordamos los mensajes y elementos que tendrá el mural para transmitir estas ideas a toda la escuela. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Elaboramos entre todos el "Mural verde de mi escuela" en un papelógrafo grande: cada estudiante aporta un elemento (un árbol, un río limpio, un cartel con un mensaje ecológico, un animal, una acción de reciclaje). Usamos material reciclado en el mural. Lo colocamos en un lugar visible de la escuela. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Contemplamos el mural terminado y cada estudiante explica su aporte. Reflexionamos sobre todo el año: ¿Qué aprendí sobre cuidar la naturaleza y mi cuerpo? ¿Qué hábito nuevo tengo? Cada estudiante dice un compromiso final con la Madre Tierra. Valoramos nuestro papel como cuidadores de la vida. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El mural verde de mi escuela',
          'Creación colectiva de un mural ecológico con material reciclado que integra los aprendizajes del cuidado ambiental del año.',
          'creativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Sociales · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_derechos uuid; v_rec_oficios uuid; v_rec_demo uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3, 1,
     'Reconocemos y ejercemos nuestros derechos y deberes como niños y niñas, valoramos el trabajo de las personas de nuestra comunidad y practicamos la convivencia democrática, mediante el diálogo, la participación y la toma de decisiones en grupo, para fortalecer una ciudadanía responsable y la convivencia armónica con valores sociocomunitarios.',
     1, ARRAY['Educación para la convivencia con valores sociocomunitarios']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3, 1,
     'Identificamos los derechos y deberes de la niñez, reconocemos los oficios y el valor del trabajo en nuestra comunidad y aplicamos normas y acuerdos de convivencia democrática, a través de juegos de roles, ferias y decisiones colectivas, valorando la responsabilidad ciudadana y el bien común.',
     2, ARRAY['Educación para la producción']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SER',
     'Valora sus derechos y los de los demás, respeta el trabajo de todas las personas y demuestra actitudes de responsabilidad, solidaridad y participación democrática en la convivencia del aula y la comunidad.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SABER',
     'Reconoce los principales derechos y deberes de la niñez, identifica los oficios y profesiones de su comunidad y el valor del trabajo, y conoce las normas y formas de decisión democrática para la convivencia.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'HACER',
     'Representa sus derechos y deberes, investiga los oficios de su comunidad y participa en la elaboración de normas y en decisiones colectivas mediante el diálogo y el voto.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Sociales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre derechos de la niñez, el trabajo y la convivencia ciudadana.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Láminas de los derechos de la niñez',
     'Láminas e imágenes de los derechos del niño (educación, salud, juego, identidad, protección, familia), cartillas de la Convención sobre los Derechos del Niño adaptadas, cartulinas y marcadores.') RETURNING id INTO v_rec_derechos;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Imágenes de oficios y monedas didácticas',
     'Imágenes de oficios y profesiones (panadero, albañil, médica, agricultor, maestra, comerciante, mecánica), herramientas de juguete o dibujadas, monedas y billetes didácticos para el mercado del aula.') RETURNING id INTO v_rec_oficios;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Urna, papeletas y cartel de normas',
     'Una caja decorada como urna de votación, papeletas, cartulinas para escribir las normas del aula, fichas de acuerdos y un buzón de sugerencias para la convivencia.') RETURNING id INTO v_rec_demo;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_derechos, v_rec_oficios, v_rec_demo];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'Mis derechos y deberes como niño y niña',
     'Los derechos de la niñez: a un nombre e identidad, a la educación, a la salud, al juego y la recreación, a la familia y a la protección. Los deberes que acompañan a cada derecho. El buen trato y el rechazo a toda forma de maltrato. El Código Niña, Niño y Adolescente.',
     1, 4, 'Educación para la convivencia con valores sociocomunitarios') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'El trabajo en mi comunidad',
     'Los oficios y profesiones de la comunidad. El valor y la dignidad de todo trabajo. Las herramientas y los servicios. La economía familiar: ingresos, gastos y ahorro. El comercio local y el intercambio justo.',
     2, 4, 'Educación para la producción') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'Vivimos en democracia',
     'Las normas y acuerdos para convivir. La toma de decisiones en grupo: el diálogo, el consenso y el voto. El cuidado de los bienes y espacios públicos. La resolución pacífica de conflictos. La participación como ejercicio de ciudadanía.',
     3, 4, 'Educación para la convivencia con valores sociocomunitarios') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Mis derechos y deberes como niño y niña
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: Detectives de mis derechos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Qué cosas necesitan los niños para vivir bien y felices? Los estudiantes mencionan ir a la escuela, jugar, comer, tener una familia, ser cuidados. La maestra anota todas las ideas en la pizarra. Despertamos la noción de que estas necesidades son derechos que todo niño tiene. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que todos los niños y niñas tienen DERECHOS reconocidos en el Código Niña, Niño y Adolescente de Bolivia: a un NOMBRE e identidad, a la EDUCACIÓN, a la SALUD, al JUEGO y la recreación, a una FAMILIA y a la PROTECCIÓN contra el maltrato. Aprendemos que cada derecho viene con un DEBER (si tengo derecho a la educación, tengo el deber de estudiar y respetar a mis compañeros). (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'En grupos, cada equipo investiga un derecho de la niñez con las láminas y el texto, y elabora una ficha: cuál es el derecho, por qué es importante, qué deber lo acompaña y un dibujo que lo represente. Reunimos todas las fichas en el "Libro de los derechos del 3°" que exponemos en el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada grupo presenta su derecho. Reflexionamos sobre lo aprendido: ¿Qué aprendí hoy sobre mis derechos? ¿Cómo lo aprendí? ¿Qué derecho siento que es más importante para mí y por qué? ¿Qué deber voy a cumplir mejor desde ahora? Valoramos nuestros derechos y los de los demás niños. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Detectives de mis derechos',
          'Investigación por equipos de los derechos de la niñez y sus deberes, con un libro colectivo de derechos del aula.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CREATIVA: El árbol de los derechos y deberes
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Observamos un árbol (real o dibujado) y conversamos: el árbol tiene raíces que lo sostienen y frutos que da. Proponemos la idea de que nuestros derechos son como los frutos y nuestros deberes como las raíces que los sostienen. Los estudiantes opinan sobre esta comparación. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Repasamos los derechos de la niñez y los relacionamos con sus deberes: derecho a la educación → deber de estudiar; derecho a la salud → deber de cuidar mi cuerpo; derecho al juego → deber de respetar el turno de los demás; derecho a la familia → deber de ayudar en casa. Aprendemos que derechos y deberes van siempre juntos para una buena convivencia. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Construimos entre todos "El árbol de los derechos y deberes" en un papelógrafo grande: en las RAÍCES escribimos y dibujamos los deberes, y en los FRUTOS los derechos correspondientes. Cada estudiante aporta al menos una hoja o un fruto. Decoramos el árbol y lo colocamos en un lugar visible del aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Contemplamos el árbol terminado. Reflexionamos: ¿Qué aprendí sobre la relación entre derechos y deberes? ¿Cómo me sentí construyendo el árbol con mis compañeros? ¿Qué deber me comprometo a cuidar como una raíz fuerte? Valoramos que cumplir nuestros deberes hace posibles los derechos de todos. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El árbol de los derechos y deberes',
          'Construcción colectiva de un árbol que relaciona cada derecho de la niñez con su deber correspondiente.',
          'creativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: El juego del buen trato
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Representamos pequeñas escenas: una donde un niño es tratado con respeto y otra donde es excluido o tratado mal. Los estudiantes observan y comentan: ¿Cómo se sintió cada niño? ¿Qué estuvo bien y qué estuvo mal? Recogemos sus emociones e ideas sobre el buen y el mal trato. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué es el BUEN TRATO: tratar a todos con respeto, sin golpes, insultos ni burlas. Reconocemos que ningún niño debe sufrir maltrato y que, si algo así ocurre, debe contarlo a un adulto de confianza (sus padres, su maestra). Aprendemos que en Bolivia los niños están protegidos por la ley y que pedir ayuda es un acto de valentía, no de debilidad. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Jugamos "El juego del buen trato": en grupos, los estudiantes reciben tarjetas con situaciones y deben decidir si son buen trato o mal trato y, en este último caso, representar cómo transformarlo en buen trato. Cada acierto y cada buena solución suma puntos. Luego elaboran juntos un "Cartel de acuerdos de buen trato del 3°". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Leemos juntos el cartel de acuerdos de buen trato. Reflexionamos: ¿Qué aprendí sobre el buen trato? ¿Cómo lo aprendí jugando? ¿Qué haré si veo que tratan mal a un compañero? Cada estudiante asume un compromiso de buen trato. Valoramos el respeto como base de la convivencia. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El juego del buen trato',
          'Juego de situaciones para distinguir el buen del mal trato y construir acuerdos de respeto y protección de la niñez.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: El trabajo en mi comunidad
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Exploradores de oficios
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿En qué trabajan tus papás, tus tíos, tus vecinos? ¿Qué oficios y profesiones conoces en tu comunidad? Los estudiantes nombran trabajos (panadero, albañil, médica, agricultor, comerciante, maestra) y la maestra los anota. Notamos cuántos trabajos diferentes hacen funcionar a la comunidad. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos la diferencia entre OFICIOS (se aprenden con la práctica, como el carpintero o la tejedora) y PROFESIONES (se estudian, como el médico o el ingeniero). Aprendemos que TODO trabajo es digno e importante: cada uno aporta algo a la comunidad. Conocemos las herramientas y los servicios que brinda cada trabajo y por qué nos necesitamos unos a otros. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante investiga (preguntando en casa) un oficio o profesión de su comunidad y elabora una ficha: nombre del trabajo, qué hace, qué herramientas usa, qué servicio brinda y un dibujo. Reunimos las fichas en el "Catálogo de oficios de mi comunidad". Identificamos juntos cuáles son más comunes en nuestra zona. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada estudiante presenta el oficio que investigó. Reflexionamos: ¿Qué aprendí sobre los trabajos de mi comunidad? ¿Cómo lo aprendí? ¿Qué trabajo me gustaría hacer cuando sea grande y por qué? Valoramos el trabajo de todas las personas como un aporte necesario para vivir bien. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Exploradores de oficios',
          'Investigación familiar de los oficios y profesiones de la comunidad con un catálogo de trabajos del aula.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 PRODUCTIVA: El mercado del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre el dinero y el comercio: ¿Has acompañado a comprar al mercado? ¿Cómo se hace una compra? ¿Qué es pagar, dar el vuelto, regatear? Los estudiantes comparten experiencias de ir al mercado o la tienda. Despertamos la idea del intercambio y el valor del dinero. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos sobre la ECONOMÍA FAMILIAR: la familia recibe INGRESOS por el trabajo, tiene GASTOS para vivir (comida, ropa, servicios) y puede AHORRAR para el futuro. Aprendemos qué es comprar, vender y dar el vuelto, y la importancia de un intercambio JUSTO donde nadie engaña a nadie. Conocemos el valor de no gastar en cosas innecesarias. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Organizamos "El mercado del aula": en grupos, montan puestos con productos (dibujados o de juguete) y les ponen precios. Con monedas didácticas, por turnos unos son vendedores y otros compradores, practicando comprar, pagar y dar el vuelto correctamente. Cada estudiante anota una compra que hizo y cuánto le sobró de su dinero. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cerramos el mercado y reflexionamos: ¿Qué aprendí sobre el dinero y el comercio? ¿Cómo lo aprendí en el mercado del aula? ¿Por qué es importante ahorrar y no malgastar? ¿Cómo ayudo en la economía de mi casa? Valoramos el esfuerzo de nuestras familias para conseguir lo que tenemos. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El mercado del aula',
          'Mercado simulado con monedas didácticas para practicar compra, vuelto e intercambio justo, y la economía familiar.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 CULTURAL: Los oficios de mis abuelos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Sabes en qué trabajaban tus abuelos? ¿Existen trabajos de antes que ya casi no se ven? Los estudiantes comparten lo que saben de los oficios de sus mayores (tejedora, alfarero, herrero, agricultor con yunta). Despertamos el interés por los saberes y trabajos tradicionales. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que muchos oficios tradicionales de Bolivia guardan saberes ancestrales: el tejido en telar, la cerámica, la agricultura con saberes del calendario andino, la medicina natural. Aprendemos que estos trabajos son parte de nuestra cultura y que algunos se están perdiendo. Valoramos a quienes los mantienen vivos como guardianes de nuestra identidad. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante, con ayuda de su familia, recoge la historia de un oficio tradicional de sus abuelos o de su comunidad y elabora una ficha ilustrada: qué oficio es, cómo se hace, qué herramientas usa y un saber o consejo que le compartieron. Reunimos las fichas en el "Álbum de oficios de nuestros abuelos". (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada estudiante comparte el oficio tradicional que investigó. Reflexionamos: ¿Qué aprendí de los trabajos de antes? ¿Cómo lo aprendí conversando con mi familia? ¿Por qué es importante no perder estos saberes? Valoramos los oficios tradicionales como un tesoro cultural de Bolivia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Los oficios de mis abuelos',
          'Investigación familiar de oficios tradicionales con un álbum que rescata los saberes ancestrales del trabajo en Bolivia.',
          'cultural', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Vivimos en democracia
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 LÚDICA: Las reglas del juego justo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Jugamos un juego sencillo primero SIN reglas claras y observamos qué pasa (desorden, discusiones). Luego conversamos: ¿Por qué se armó lío? ¿Qué necesitábamos para jugar bien? Los estudiantes descubren que sin reglas la convivencia se vuelve difícil. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que las NORMAS y los ACUERDOS sirven para convivir mejor y que todos seamos tratados con justicia. Conocemos que las normas se cumplen mejor cuando se construyen entre todos y se aceptan libremente. Relacionamos las reglas del aula con las leyes del país, que ordenan la vida de toda la comunidad. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Entre todos elaboramos las "Normas de convivencia del 3°": cada estudiante propone una norma, las dialogamos y elegimos las más importantes para escribirlas en un cartel que todos firmamos. Acordamos también qué pasa si no se cumplen. Colocamos el cartel de normas en un lugar visible del aula. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Leemos juntos nuestras normas firmadas. Reflexionamos: ¿Qué aprendí sobre la importancia de las normas? ¿Cómo lo aprendí jugando? ¿Qué norma me comprometo a cumplir mejor? Valoramos los acuerdos construidos entre todos como base de una convivencia justa y democrática. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Las reglas del juego justo',
          'Vivencia de la necesidad de normas y construcción participativa de los acuerdos de convivencia del aula.',
          'ludica', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: La elección del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Planteamos una decisión real del curso (por ejemplo, elegir el nombre del aula, un proyecto o a un representante). Preguntamos: ¿Cómo decidimos cuando todos opinamos distinto? Los estudiantes proponen formas de decidir y descubrimos que necesitamos un modo justo para que todos participen. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos cómo se toman decisiones en DEMOCRACIA: el DIÁLOGO para escucharnos, el CONSENSO cuando llegamos a un acuerdo común y el VOTO cuando elegimos por mayoría respetando a la minoría. Aprendemos que en Bolivia las autoridades se eligen por voto y que votar es un derecho y una responsabilidad de la ciudadanía. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Realizamos "La elección del aula": los estudiantes proponen candidatos o propuestas, hacen una breve campaña, y luego votamos con papeletas y urna de forma secreta. Contamos los votos juntos, de manera transparente, y proclamamos el resultado. Cada estudiante vive el proceso completo de una elección democrática. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos sobre la elección: ¿Qué aprendí sobre votar y decidir en grupo? ¿Cómo lo aprendí? ¿Cómo me sentí al respetar el resultado, aunque no ganara mi opción? Valoramos el voto y el diálogo como formas justas de decidir y aprendemos a respetar las decisiones de la mayoría. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La elección del aula',
          'Simulacro de elección democrática con campaña, voto secreto y conteo transparente para vivenciar la toma de decisiones.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: Guardianes de lo nuestro
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre los espacios y bienes que compartimos todos: la plaza, el parque, la escuela, los pupitres, la posta, las calles. Preguntamos: ¿De quién son? ¿Qué pasa cuando alguien los ensucia o los rompe? Los estudiantes reconocen que los bienes públicos son de toda la comunidad. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué son los BIENES y ESPACIOS PÚBLICOS: pertenecen a todos y todos debemos cuidarlos (la plaza, la escuela, los parques, las calles). Aprendemos que cuidar lo público es un deber ciudadano y que también debemos resolver nuestros conflictos de forma PACÍFICA, dialogando en lugar de pelear. Cuidar lo de todos es construir el bien común. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Elaboramos entre todos el "Mural de los Guardianes de lo nuestro": cada estudiante aporta un dibujo o mensaje sobre cómo cuidar un bien público y cómo resolver un conflicto en paz. Definimos compromisos concretos para cuidar nuestra escuela y nuestra comunidad. Colocamos el mural en un lugar visible de la escuela. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Contemplamos el mural y repasamos todo el año. Reflexionamos: ¿Qué aprendí sobre cuidar lo que es de todos y convivir en paz? ¿Cómo lo aprendí? ¿Qué tipo de ciudadano quiero ser? Cada estudiante dice un compromiso final de ciudadanía. Valoramos nuestro papel como guardianes del bien común y de la convivencia democrática. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Guardianes de lo nuestro',
          'Mural colectivo sobre el cuidado de los bienes públicos y la resolución pacífica de conflictos, cerrando el año con compromisos de ciudadanía.',
          'creativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 3 T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 3;

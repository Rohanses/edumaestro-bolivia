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

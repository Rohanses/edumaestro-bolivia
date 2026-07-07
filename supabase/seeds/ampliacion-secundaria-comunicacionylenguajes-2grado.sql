-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Comunicación y Lenguajes · 2° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El signo lingüístico y las ramas de la lingüística
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='El signo lingüístico y las ramas de la lingüística';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','2°',1,
      'El signo lingüístico y las ramas de la lingüística',
      'El signo lingüístico: elementos y características. Las ramas de la lingüística: fonética, fonología, morfología, sintaxis, semántica y lexicología, con ejemplos del castellano y las lenguas originarias del contexto.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Nos preguntamos por qué la palabra perro no ladra: ¿qué une al sonido con la idea? Comparamos cómo se dice una misma cosa en castellano y en la lengua originaria de la región, y qué cambia entre ambas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el SIGNO LINGÜÍSTICO (significante y significado, arbitrariedad y linealidad) y las RAMAS de la lingüística: FONÉTICA, FONOLOGÍA, MORFOLOGÍA, SINTAXIS, SEMÁNTICA y LEXICOLOGÍA, con un ejemplo del contexto para cada una. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','En equipos elaboramos un mapa ilustrado de las ramas de la lingüística aplicado a una palabra de nuestra región: su sonido, su forma, su combinación y su significado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí del signo lingüístico? ¿Cómo lo aprendí: comparando lenguas? ¿Para qué sirve estudiar la lengua como ciencia? ¿Qué dificultades tuve al distinguir las ramas? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora las lenguas del entorno como objeto de estudio y orgullo cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende el signo lingüístico y el campo de cada rama de la lingüística.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Analiza palabras del contexto desde las distintas ramas de la lingüística.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La ciencia que estudia cómo hablamos.',
      'El signo lingüístico y el mapa de las ramas de la lingüística con ejemplos propios.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Acentuación: agudas, graves y esdrújulas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='Acentuación: agudas, graves y esdrújulas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','2°',1,
      'Acentuación: agudas, graves y esdrújulas',
      'Taller de acentuación: palabras agudas, graves, esdrújulas y sobreesdrújulas. La acentuación diacrítica. Acentuación en diptongos e hiatos y casos especiales. Aplicación a la producción escrita.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Corregimos entre todos un texto real lleno de tildes perdidas (un aviso o un mensaje del barrio) y clasificamos las palabras dudosas según dónde suena su golpe de voz. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la clasificación de AGUDAS, GRAVES, ESDRÚJULAS y SOBREESDRÚJULAS con sus reglas de tilde, la tilde DIACRÍTICA (tú/tu, él/el, más/mas) y la acentuación en DIPTONGOS e HIATOS. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Cada estudiante redacta un texto breve sobre su comunidad y realiza la auditoría de tildes de un compañero, justificando cada corrección con la regla correspondiente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la acentuación? ¿Cómo lo aprendí: corrigiendo textos reales? ¿Para qué sirve escribir con tildes correctas? ¿Qué dificultades tuve con la diacrítica? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la escritura correcta como respeto al lector.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende las reglas generales de acentuación y la tilde diacrítica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Acentúa correctamente sus producciones escritas y corrige las ajenas con argumentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La tilde en su lugar.',
      'Reglas generales de acentuación y tilde diacrítica aplicadas a textos propios.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las categorías gramaticales invariables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='Las categorías gramaticales invariables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','2°',2,
      'Las categorías gramaticales invariables',
      'Las categorías gramaticales invariables: preposición, conjunción, interjección y adverbio. El sintagma verbal y los complementos del verbo. Ortología: normas y ejercicios de pronunciación en el contexto.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Quitamos de un párrafo todas las palabras pequeñas (de, y, pero, muy) y tratamos de leerlo: ¿se entiende? Descubrimos que esas piezas invisibles sostienen el sentido de la oración. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las categorías INVARIABLES: PREPOSICIÓN, CONJUNCIÓN, INTERJECCIÓN y ADVERBIO, su función en el SINTAGMA VERBAL con los complementos del verbo, y las normas de ORTOLOGÍA para pronunciar bien. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','En parejas analizamos cinco oraciones de un texto local marcando las invariables y los complementos del verbo, y grabamos su lectura cuidando la pronunciación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las categorías invariables? ¿Cómo lo aprendí: quitando y devolviendo palabras? ¿Para qué sirven las preposiciones y conjunciones? ¿Qué dificultades tuve con los complementos? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la precisión gramatical en la comunicación cotidiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Identifica las categorías invariables y los complementos del verbo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Analiza oraciones simples reconociendo sintagmas y complementos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las palabras que no cambian.',
      'Preposiciones, conjunciones, interjecciones y adverbios en la oración simple.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La carta formal e informal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='La carta formal e informal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','2°',2,
      'La carta formal e informal',
      'Los textos de correspondencia: la carta formal e informal, estructura y registro. Textos orales (tertulia, conversación) y escritos (descripción, narración) en situaciones comunicativas reales de la comunidad.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Leemos dos cartas reales: una solicitud al director y un mensaje a un amigo. Comparamos el saludo, el tono y el cierre: ¿qué cambiaría si mandáramos la formal con el lenguaje de la informal? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la CARTA FORMAL (membrete, destinatario, cuerpo, despedida, firma) y la INFORMAL, el REGISTRO adecuado a cada situación, y su pariente digital: el correo electrónico formal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Cada estudiante escribe una carta formal real (una solicitud o agradecimiento a una institución de la comunidad) y una informal, y las intercambiamos para revisar estructura y registro. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la carta formal? ¿Cómo lo aprendí: escribiendo a destinatarios reales? ¿Para qué me servirá en trámites y trabajos? ¿Qué dificultades tuve con el registro? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume respeto y cortesía en la comunicación escrita con los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue la estructura y el registro de la carta formal e informal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Redacta cartas formales e informales adecuadas al destinatario.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que viajan con destinatario.',
      'La carta formal e informal escrita para destinatarios reales de la comunidad.',
      'productiva',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La descripción: retrato, etopeya y caricatura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='La descripción: retrato, etopeya y caricatura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','2°',3,
      'La descripción: retrato, etopeya y caricatura',
      'Las formas de la descripción: prosopografía, etopeya, retrato, autorretrato y caricatura. Recursos descriptivos aplicados a personas, lugares y costumbres de la comunidad en el género narrativo.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Jugamos al retrato hablado: un estudiante describe a un personaje conocido de la comunidad sin nombrarlo y el curso adivina. ¿Qué detalles ayudaron más: los del cuerpo o los del carácter? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las formas de la DESCRIPCIÓN: PROSOPOGRAFÍA (rasgos físicos), ETOPEYA (carácter), RETRATO (ambos), AUTORRETRATO y CARICATURA (exageración expresiva), con sus recursos léxicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Cada estudiante escribe su autorretrato y el retrato de una persona querida de su comunidad, y elabora una caricatura escrita respetuosa de un personaje público. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las formas de describir? ¿Cómo lo aprendí: adivinando y escribiendo? ¿Para qué sirve describir bien en la narración? ¿Qué dificultades tuve con la etopeya? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la dignidad de las personas al describirlas con respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue prosopografía, etopeya, retrato y caricatura.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Produce descripciones de personas reales con recursos variados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar con palabras.',
      'De la prosopografía a la caricatura: describimos personas reales de la comunidad.',
      'creativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La biografía, la autobiografía y la crónica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='La biografía, la autobiografía y la crónica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','2°',3,
      'La biografía, la autobiografía y la crónica',
      'La biografía y la autobiografía: características y diferencias. La crónica periodística, literaria e histórica. Producción de textos que recuperan la memoria de la comunidad y sus personajes.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Entrevistamos a una persona mayor de la familia o el barrio sobre un hecho que vivió (una fiesta histórica, una riada, la llegada de la escuela) y tomamos apuntes de los detalles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la BIOGRAFÍA y la AUTOBIOGRAFÍA con sus diferencias de voz y fuentes, y la CRÓNICA en sus tipos PERIODÍSTICA, LITERARIA e HISTÓRICA: contar hechos reales en orden con mirada propia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Cada estudiante redacta la crónica del hecho investigado o la biografía breve del entrevistado, y las reunimos en un cuadernillo de memoria de la comunidad para la biblioteca del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la biografía y la crónica? ¿Cómo lo aprendí: entrevistando? ¿Para qué sirve guardar la memoria local? ¿Qué dificultades tuve al ordenar los hechos? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la memoria y las vidas de las personas de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue biografía, autobiografía y los tipos de crónica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Produce crónicas y biografías a partir de fuentes orales reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vidas que merecen contarse.',
      'Biografía, autobiografía y crónica para guardar la memoria de la comunidad.',
      'cultural',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Comunicación y Lenguajes · 3° · T1/T2/T3 (+21 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 3er año de escolaridad, Educación Primaria Comunitaria Vocacional (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Series de palabras: agrupamos por relación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='Series de palabras: agrupamos por relación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'Series de palabras: agrupamos por relación',
      'Formación de series de palabras que guardan relación entre sí (colores, herramientas, animales), ampliando el vocabulario por campos semánticos.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos el recuadro del texto sobre series y competimos por grupos nombrando la mayor cantidad de palabras de una misma serie en un minuto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la SERIE DE PALABRAS como el grupo de términos que guarda relación entre sí: series de colores, de herramientas, de alimentos o de oficios de nuestra comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos en el cuaderno seis series de palabras del contexto boliviano con al menos cinco términos cada una y las ilustramos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de las series? ¿Cómo agrupé las palabras? ¿Para qué me sirve? ¿Qué serie fue más difícil? Notamos que las palabras se organizan por familias de significado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Participa con entusiasmo en los juegos de vocabulario respetando las reglas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende que las series agrupan palabras que guardan relación de significado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Construye series de palabras de su contexto y las clasifica correctamente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que van juntas',
      'Series de palabras y campos semánticos.',
      'ludica',4,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Coherencia entre el artículo y el sustantivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='Coherencia entre el artículo y el sustantivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'Coherencia entre el artículo y el sustantivo',
      'Aplicación de la concordancia de género y número entre el artículo y el sustantivo, a partir del análisis de frases del texto.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Analizamos las frases del texto (las flores, la niña, el niño) respondiendo en qué género y número se encuentra cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la COHERENCIA GRAMATICAL: el artículo toma el mismo género y número que el sustantivo, por eso decimos las flores y no los flores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Corregimos un texto con doce errores de concordancia y luego escribimos cinco frases propias verificando la coherencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la coherencia? ¿Cómo detecté los errores? ¿Para qué sirve al escribir? ¿Cuál me costó? Vemos que escribir bien exige revisar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Revisa sus escritos con atención y corrige sus errores con autonomía.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la concordancia de género y número entre artículo y sustantivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Detecta y corrige errores de concordancia en textos escritos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El artículo acompaña al sustantivo',
      'Concordancia de género y número entre artículo y sustantivo.',
      'investigativa',4,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La coma y el punto y aparte
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='La coma y el punto y aparte';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'La coma y el punto y aparte',
      'Uso de la coma para enumerar y del punto y aparte para separar párrafos, aplicados a la producción de textos breves.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Completamos la enumeración del texto sobre los implementos para protegerse de la lluvia, colocando las comas donde corresponde. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos que la COMA separa los elementos de una enumeración y marca una pausa breve, mientras que el PUNTO Y APARTE cierra un párrafo y da paso a una idea nueva. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos un texto de dos párrafos sobre nuestra comunidad usando al menos una enumeración con comas y el punto y aparte entre párrafos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la coma? ¿Cómo separé mis párrafos? ¿Para qué sirven las pausas? ¿Qué me costó? Descubrimos que la puntuación guía a quien lee. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Cuida la presentación y la puntuación de sus producciones escritas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el uso de la coma en enumeraciones y del punto y aparte.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Aplica la coma y el punto y aparte en la producción de textos breves.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las pausas que ordenan el texto',
      'La coma en enumeraciones y el punto y aparte.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Textos instructivos: seguimos y damos instrucciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='Textos instructivos: seguimos y damos instrucciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'Textos instructivos: seguimos y damos instrucciones',
      'Lectura y producción de textos instructivos con materiales y pasos ordenados, aplicados a recetas y elaboraciones del contexto.',
      4, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Ejecutamos en el aula una instrucción del texto siguiendo cada paso en orden y comprobamos qué ocurre si alteramos la secuencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la ESTRUCTURA DEL TEXTO INSTRUCTIVO: primero el título, luego los materiales necesarios y después los pasos numerados en orden. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos el instructivo de una preparación o elaboración de nuestra comunidad y armamos el recetario del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de los instructivos? ¿Cómo ordené los pasos? ¿Para qué sirve el orden? ¿Qué pasó al cambiarlo? Vemos que instruir bien es pensar en quien lee. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Sigue las instrucciones con atención y colabora en las actividades prácticas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la estructura y el propósito del texto instructivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Redacta instructivos con materiales y pasos ordenados con claridad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Paso a paso lo logramos',
      'Estructura del texto instructivo: materiales y pasos.',
      'productiva',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Palabras diminutivas y aumentativas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='Palabras diminutivas y aumentativas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'Palabras diminutivas y aumentativas',
      'Formación de diminutivos y aumentativos mediante sufijos y reconocimiento del matiz afectivo o de tamaño que aportan.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Jugamos a transformar palabras del aula en diminutivo y aumentativo (mesa, mesita, mesota) y comentamos qué cambia en cada caso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los SUFIJOS: los diminutivos como ito e illo indican menor tamaño o afecto, y los aumentativos como ote y ón indican mayor tamaño. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos un cuadro de tres columnas con quince palabras, su diminutivo y su aumentativo, y escribimos tres oraciones con ellas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de estos sufijos? ¿Cómo cambian el significado? ¿Para qué sirven? ¿Cuál me gustó? Notamos que una palabra puede expresar afecto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Usa el lenguaje con respeto, evitando apodos que puedan ofender.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende cómo los sufijos forman diminutivos y aumentativos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Forma diminutivos y aumentativos y los emplea en oraciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De grande a chiquito',
      'Diminutivos y aumentativos y su matiz de significado.',
      'ludica',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Palabras trisílabas y tetrasílabas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='Palabras trisílabas y tetrasílabas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'Palabras trisílabas y tetrasílabas',
      'Separación de palabras en sílabas y clasificación según su número, reconociendo las trisílabas y tetrasílabas del vocabulario cotidiano.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Separamos palabras en sílabas dando palmadas y las clasificamos en columnas según tengan tres o cuatro sílabas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la CLASIFICACIÓN POR SÍLABAS: las trisílabas tienen tres y las tetrasílabas cuatro; separarlas correctamente ayuda a leer y a escribir mejor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos un cuadro con veinte palabras del contexto clasificadas por su número de sílabas y verificamos con palmadas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de las sílabas? ¿Cómo las conté? ¿Para qué sirve separarlas? ¿Cuál me costó? Descubrimos el ritmo de las palabras. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Participa activamente en las dinámicas orales del curso.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la clasificación de las palabras según su número de sílabas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Separa y clasifica palabras trisílabas y tetrasílabas correctamente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Contamos las sílabas',
      'Clasificación de palabras por número de sílabas.',
      'ludica',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El lenguaje: verbal, no verbal y sus formas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='El lenguaje: verbal, no verbal y sus formas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'El lenguaje: verbal, no verbal y sus formas',
      'Distinción entre lenguaje verbal y no verbal y reconocimiento de las formas de comunicación presentes en la vida cotidiana y en las culturas de Bolivia.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Transmitimos un mensaje sin hablar, solo con gestos y movimientos, y comprobamos si el curso logra comprenderlo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos que el LENGUAJE VERBAL usa palabras habladas o escritas y el NO VERBAL usa gestos, señas, imágenes y sonidos, incluida la lengua de señas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos un mural con ejemplos de lenguaje verbal y no verbal de nuestra comunidad, incluyendo señales, gestos y símbolos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí del lenguaje? ¿Cómo comuniqué sin hablar? ¿Para qué sirven ambos? ¿Qué gesto me costó? Valoramos todas las formas de comunicarnos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Respeta las distintas formas de comunicación de las personas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Distingue el lenguaje verbal del no verbal y sus formas de expresión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Comunica mensajes empleando recursos verbales y no verbales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todas las formas de decir',
      'Lenguaje verbal y no verbal en la comunicación cotidiana.',
      'cultural',4,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La historieta: viñetas, globos y secuencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='La historieta: viñetas, globos y secuencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'La historieta: viñetas, globos y secuencia',
      'Lectura y producción de historietas reconociendo la viñeta, el globo de diálogo, la onomatopeya y la secuencia narrativa.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos por parejas las historietas del texto dando voz a cada personaje e identificamos viñetas, globos y onomatopeyas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los ELEMENTOS DE LA HISTORIETA: la viñeta es cada cuadro, el globo contiene lo que dicen los personajes y la onomatopeya representa sonidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Creamos una historieta de seis viñetas sobre una situación de nuestra escuela y armamos la revista del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la historieta? ¿Cómo organicé la secuencia? ¿Para qué sirven los globos? ¿Qué me costó dibujar? Disfrutamos narrar con imágenes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Aporta con creatividad y valora las producciones de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce los elementos de la historieta y su secuencia narrativa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Produce una historieta con secuencia coherente y recursos propios del género.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Contamos con viñetas',
      'Elementos de la historieta y producción de una secuencia.',
      'creativa',4,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Uso de la mp y la mb
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='Uso de la mp y la mb';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'Uso de la mp y la mb',
      'Aplicación de la regla ortográfica que exige m antes de p y b, con vocabulario de uso frecuente del contexto.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Buscamos en el texto y en carteles del aula palabras con mp y mb, las subrayamos y comprobamos que nunca aparece n antes de esas letras. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la REGLA: antes de p y de b siempre se escribe m, nunca n, como en campo, tambor, siembra y limpieza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos un banco de veinte palabras con mp y mb del contexto y escribimos con ellas un texto breve. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de esta regla? ¿Cómo la comprobé? ¿Para qué sirve? ¿Qué palabra me costó? Vemos que la ortografía tiene reglas constantes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Aplica las reglas ortográficas con atención en todos sus escritos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la regla ortográfica del uso de m antes de p y b.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Escribe correctamente palabras con mp y mb en textos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Antes de p y b va la m',
      'Regla ortográfica de mp y mb.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Género y número en el adjetivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='Género y número en el adjetivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'Género y número en el adjetivo',
      'Reconocimiento de la variación del adjetivo en género y número y de su concordancia con el sustantivo al que califica.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Transformamos frases cambiando el sustantivo de masculino a femenino y de singular a plural, observando cómo cambia también el adjetivo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos que el ADJETIVO concuerda con el sustantivo: cambia su terminación para coincidir en género y número, como en niño alto y niñas altas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos la descripción de un paisaje de nuestra región usando ocho adjetivos y verificamos la concordancia de cada uno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí del adjetivo? ¿Cómo verifiqué la concordancia? ¿Para qué sirve? ¿Qué error corregí? Notamos que las palabras se ajustan entre sí. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Revisa sus textos buscando precisión y corrección gramatical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la variación del adjetivo en género y número.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Emplea adjetivos concordantes en descripciones escritas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El adjetivo se adapta',
      'Variación de género y número en el adjetivo.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Uso de la nv y la nf
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='Uso de la nv y la nf';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'Uso de la nv y la nf',
      'Aplicación de la regla ortográfica que exige n antes de v y f, diferenciándola de la regla de mp y mb.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Clasificamos en dos columnas palabras con mp o mb y palabras con nv o nf, descubriendo entre todos cuándo va cada letra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la REGLA COMPLEMENTARIA: antes de v y de f se escribe n, como en invierno, convivencia, enfermo e infancia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos un cartel con las dos reglas ortográficas y ejemplos, y lo colocamos en el rincón de ortografía del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de esta regla? ¿Cómo la distinguí de la anterior? ¿Para qué sirve? ¿Cuál confundí? Vemos que las reglas se complementan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Consulta y verifica la ortografía cuando tiene dudas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la regla ortográfica del uso de n antes de v y f.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Escribe correctamente palabras con nv y nf y las distingue de mp y mb.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Antes de v y f va la n',
      'Regla ortográfica de nv y nf.',
      'investigativa',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Conectores de causa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='Conectores de causa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'Conectores de causa',
      'Uso de conectores que expresan causa (porque, ya que, debido a) para explicar hechos y situaciones del entorno.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Completamos oraciones del texto uniendo un hecho con su causa mediante el conector adecuado y las leemos comprobando el sentido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los CONECTORES DE CAUSA: unen un hecho con su motivo y responden a la pregunta por qué, como porque, ya que y debido a. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos un párrafo explicando por qué debemos cuidar el agua en nuestra comunidad, usando al menos tres conectores de causa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de estos conectores? ¿Cómo expliqué las causas? ¿Para qué sirven? ¿Cuál usé más? Descubrimos que explicar exige relacionar ideas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Argumenta sus ideas con razones y escucha las explicaciones de otros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la función de los conectores que expresan causa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Redacta explicaciones empleando conectores de causa con coherencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Explico el porqué',
      'Conectores de causa en la explicación de hechos.',
      'investigativa',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La leyenda: relatos de nuestra tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='La leyenda: relatos de nuestra tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'La leyenda: relatos de nuestra tierra',
      'Lectura y producción de leyendas de la tradición oral boliviana, reconociendo su carácter de relato que explica el origen de algo.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Escuchamos o leemos una leyenda de nuestra región e identificamos qué explica su origen, quiénes son los personajes y qué enseñanza deja. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la LEYENDA como un relato de tradición oral que explica el origen de un lugar, un fenómeno o una costumbre, y que se transmite de generación en generación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Recogemos en casa una leyenda de nuestra familia o comunidad, la escribimos e ilustramos, y armamos el libro de leyendas del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de las leyendas? ¿Cómo la recogí? ¿Para qué sirven en la comunidad? ¿Cuál me impresionó? Valoramos la tradición oral de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora la tradición oral de su comunidad y la de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce las características de la leyenda como relato tradicional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Recoge, escribe e ilustra una leyenda de su contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las leyendas de mi región',
      'Características de la leyenda y su tradición oral.',
      'cultural',4,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los tiempos verbales: presente, pasado y futuro
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='Los tiempos verbales: presente, pasado y futuro';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'Los tiempos verbales: presente, pasado y futuro',
      'Reconocimiento de los tres tiempos verbales básicos y su uso para ubicar las acciones en el tiempo dentro de una narración.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Narramos una misma acción cotidiana en los tres tiempos y observamos cómo cambia la terminación del verbo en cada caso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los TIEMPOS VERBALES: el presente indica lo que ocurre ahora, el pasado lo que ya ocurrió y el futuro lo que ocurrirá. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos tres párrafos sobre nuestra escuela, uno en cada tiempo verbal, y los leemos identificando los verbos usados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de los tiempos verbales? ¿Cómo cambié las terminaciones? ¿Para qué sirven al narrar? ¿Cuál me costó? Vemos que el verbo ubica la acción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Organiza sus ideas con claridad al narrar hechos y experiencias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Distingue los tiempos verbales presente, pasado y futuro.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Conjuga y emplea verbos en los tres tiempos dentro de textos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ayer, hoy y mañana',
      'Presente, pasado y futuro en la narración.',
      'investigativa',4,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El subrayado: identificar lo importante
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El subrayado: identificar lo importante';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'El subrayado: identificar lo importante',
      'Aplicación del subrayado como técnica de estudio para destacar la idea principal y los datos relevantes de un texto.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos un texto breve del libro dos veces y subrayamos con un color la idea principal y con otro los datos que la sostienen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el SUBRAYADO como técnica de estudio: se lee primero completo, luego se marca solo lo esencial, nunca el texto entero. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Aplicamos el subrayado a un texto de Ciencias Naturales y explicamos al curso por qué elegimos esas partes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí del subrayado? ¿Cómo elegí lo importante? ¿Para qué sirve al estudiar? ¿Subrayé de más? Descubrimos una herramienta para aprender. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Organiza su estudio con técnicas que le ayudan a comprender mejor.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el subrayado como técnica para identificar ideas principales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Aplica el subrayado distinguiendo la idea principal de los detalles.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Marco lo esencial',
      'El subrayado como técnica de comprensión y estudio.',
      'investigativa',4,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El resumen: digo lo mismo en menos palabras
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El resumen: digo lo mismo en menos palabras';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'El resumen: digo lo mismo en menos palabras',
      'Producción de resúmenes a partir del subrayado, conservando las ideas principales y respetando el sentido del texto original.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Tomamos un texto ya subrayado y lo reescribimos usando solo lo marcado, comprobando que se entienda sin leer el original. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el RESUMEN como la versión breve de un texto que conserva sus ideas principales, escrito con nuestras propias palabras y sin opinar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos el resumen de una lectura del texto en no más de cinco líneas y lo comparamos con el de un compañero. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí al resumir? ¿Cómo elegí qué dejar? ¿Para qué sirve? ¿Qué me sobró? Vemos que resumir exige comprender de verdad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Respeta las ideas del autor al resumir sin cambiar su sentido.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende las características de un buen resumen.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Redacta resúmenes que conservan las ideas principales del texto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo esencial en pocas líneas',
      'Producción de resúmenes a partir de ideas principales.',
      'investigativa',4,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El mapa semántico: organizo lo que aprendo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El mapa semántico: organizo lo que aprendo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'El mapa semántico: organizo lo que aprendo',
      'Organización de la información de un texto en un mapa semántico que relaciona el concepto central con sus ideas asociadas.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Escribimos en el centro del pizarrón un concepto del texto y entre todos vamos añadiendo las palabras que se relacionan con él, unidas por líneas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el MAPA SEMÁNTICO como el esquema que organiza un concepto central y las ideas que se relacionan con él, mostrando cómo se conectan. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Construimos el mapa semántico de un contenido estudiado y lo usamos para exponerlo ante el curso sin leer. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí con el mapa semántico? ¿Cómo relacioné las ideas? ¿Para qué me sirve al estudiar? ¿Qué me costó? Descubrimos que organizar es comprender. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Presenta sus esquemas con orden y explica sus relaciones con claridad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende cómo un mapa semántico organiza y relaciona conceptos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Construye mapas semánticos y los emplea para exponer contenidos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las ideas se conectan',
      'Construcción de mapas semánticos a partir de un texto.',
      'investigativa',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La oración y sus clases
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='La oración y sus clases';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'La oración y sus clases',
      'Reconocimiento de la oración como unidad con sentido completo y clasificación según la intención del hablante.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos en voz alta oraciones del texto con distintas entonaciones y descubrimos si afirman, preguntan, exclaman, ordenan o expresan deseo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos las CLASES DE ORACIÓN según la intención: enunciativas afirman o niegan, interrogativas preguntan, exclamativas expresan emoción, imperativas ordenan y desiderativas desean. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos cinco oraciones, una de cada clase, sobre la vida en nuestra escuela y las dramatizamos con la entonación adecuada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de las clases de oración? ¿Cómo cambié la entonación? ¿Para qué sirve distinguirlas? ¿Cuál me costó? Vemos que la intención cambia el mensaje. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Se expresa con respeto adecuando su tono a cada situación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Clasifica las oraciones según la intención comunicativa del hablante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Produce oraciones de distintas clases con la entonación correspondiente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada oración tiene su intención',
      'La oración y su clasificación por la intención comunicativa.',
      'ludica',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La tilde: reglas generales de acentuación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='La tilde: reglas generales de acentuación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'La tilde: reglas generales de acentuación',
      'Aplicación de las reglas de acentuación de palabras agudas, graves y esdrújulas mediante la identificación de la sílaba tónica.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Pronunciamos palabras dando palmadas por sílaba y marcamos en cuál cae la fuerza, clasificándolas luego en tres columnas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos las REGLAS DE ACENTUACIÓN: las agudas se tildan si terminan en vocal, n o s; las graves en el caso contrario; las esdrújulas siempre llevan tilde. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Clasificamos treinta palabras del texto según su acentuación y justificamos por escrito la tilde de cinco de ellas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la tilde? ¿Cómo hallé la sílaba tónica? ¿Para qué sirven las reglas? ¿Cuál me costó? Vemos que la tilde tiene lógica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Aplica las reglas de acentuación con rigor en sus producciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende las reglas de acentuación de agudas, graves y esdrújulas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Identifica la sílaba tónica y tilda correctamente según la regla.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dónde va la fuerza de la voz',
      'Reglas de acentuación de agudas, graves y esdrújulas.',
      'investigativa',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La abuela Grillo: leemos para prevenir la violencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='La abuela Grillo: leemos para prevenir la violencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'La abuela Grillo: leemos para prevenir la violencia',
      'Lectura y análisis del relato La abuela Grillo del texto oficial, reflexionando sobre el cuidado del agua y el respeto en la convivencia.',
      2, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos La abuela Grillo del texto y conversamos sobre qué le ocurre al personaje, quiénes la maltratan y cómo podría haberse evitado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos cómo un RELATO PUEDE ENSEÑAR: la historia muestra el valor del agua y las consecuencias del abuso y la falta de respeto en la convivencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un cartel con tres compromisos de buen trato y cuidado del agua inspirados en el relato, y los exponemos en la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí del relato? ¿Cómo me sentí con la historia? ¿Para qué sirve reflexionar? ¿Qué compromiso asumo? Entendemos que las historias nos enseñan a convivir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Rechaza toda forma de maltrato y promueve el buen trato entre pares.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el mensaje del relato y su relación con la convivencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Analiza un texto narrativo y formula compromisos a partir de su mensaje.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una historia que nos enseña',
      'Comprensión lectora y reflexión sobre convivencia y agua.',
      'cultural',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Textos descriptivos: retratamos con palabras
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='Textos descriptivos: retratamos con palabras';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'Textos descriptivos: retratamos con palabras',
      'Producción de descripciones ordenadas de personas, lugares y objetos del entorno, siguiendo un orden y usando vocabulario preciso.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Observamos con detalle un paisaje o un objeto de nuestra región y anotamos todo lo que percibimos antes de escribir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el ORDEN DE LA DESCRIPCIÓN: se avanza de lo general a lo particular, o de arriba hacia abajo, usando adjetivos precisos y comparaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos la descripción de un lugar de nuestra comunidad en dos párrafos y la leemos para que el curso adivine cuál es. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí al describir? ¿Cómo ordené mi texto? ¿Para qué sirven los adjetivos? ¿Adivinaron mi lugar? Vemos que describir bien es observar bien. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Observa con atención su entorno y valora sus detalles.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el orden y los recursos propios del texto descriptivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Redacta descripciones ordenadas con vocabulario preciso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Describo lo que veo',
      'Producción de descripciones ordenadas y precisas.',
      'creativa',4,'basicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

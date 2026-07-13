-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Educación Musical · 2° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Educación Musical, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Historia de la música hispanoamericana: antecedentes y culturas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=1
      AND titulo='Historia de la música hispanoamericana: antecedentes y culturas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',1,
      'Historia de la música hispanoamericana: antecedentes y culturas',
      'Antecedentes históricos de la música hispanoamericana: música prehispanica (Aztecas, Mayas, Incas), música europea (cantos gregorianos, Ars Nova) y el choque de dos sistemas sonoros con la invasión.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos que tipo de música existia en nuestra región antes de la llegada de los espanoles y registramos dos instrumentos prehispanicos, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA HISPANOAMERICANA: prehispanica (Aztecas, Mayas, Incas), europea (gregorianos, Ars Nova), choque, fusión, para comprender el origen de nuestra música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos una linea de tiempo de la música hispanoamericana con las culturas prehispanicas y los aportes europeos, socializando en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la música hispanoamericana? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la fusión musical como expresión de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la fusión musical hispanoamericana como expresión de identidad mestiza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los antecedentes históricos y las culturas que dieron origen a la música hispanoamericana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora lineas de tiempo sobre la música hispanoamericana con culturas y aportes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos mundos que se encontraron: la música hispanoamericana.',
      'Analizamos los antecedentes y culturas que dieron origen a la música hispanoamericana.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Música religiosa, coro metropolitano y primeros instrumentos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=1
      AND titulo='Música religiosa, coro metropolitano y primeros instrumentos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',1,
      'Música religiosa, coro metropolitano y primeros instrumentos',
      'Música sacra o religiosa en la colonia, coros metropolitanos en Bolivia (Coro Metropolitano de Sucre), primeros instrumentos musicales (flauta de Divje Babe, flauta de pan), y evangelización a traves de la música.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos el Coro Metropolitano de Sucre y registramos su trayectoria, anotando en el cuaderno que tipo de música interpreta y su importancia cultural. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA RELIGIOSA: sacra colonial, coros (Sucre), instrumentos (flauta de Divje Babe, flauta de pan), evangelización, para comprender el legado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un mapa conceptual sobre la música religiosa colonial con sus caracteristicas, coros e instrumentos, socializando con participación respetuosa y analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la música religiosa colonial? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el legado musical colonial como parte de nuestra historia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el legado musical colonial como parte de nuestra historia cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la música religiosa colonial, los coros metropolitanos y los primeros instrumentos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora mapas conceptuales sobre música religiosa colonial con coros e instrumentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Música y fe: coros, religión e instrumentos coloniales.',
      'Analizamos la música religiosa colonial, los coros metropolitanos y los primeros instrumentos.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Epoca republicana: música criolla e instituciones de formación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=1
      AND titulo='Epoca republicana: música criolla e instituciones de formación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',1,
      'Epoca republicana: música criolla e instituciones de formación',
      'Música en la epoca republicana de Bolivia: música criolla (cueca, bailecito, taquirari), instituciones de formación (Escuela Militar de Música 1889, Conservatorio Plurinacional 1907, Orquesta Sinfonica 1945).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos una institución de formación musical de Bolivia (Conservatorio Plurinacional, Escuela Militar) y registramos su fecha de creación y aporte, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la EPOCA REPUBLICANA: música criolla (cueca, bailecito, taquirari), Escuela Militar (1889), Conservatorio (1907), Sinfonica (1945), para comprender. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un cuadro de las instituciones de formación musical de Bolivia con fechas y aportes, y lo socializamos en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la epoca republicana? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las instituciones musicales como patrimonio educativo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las instituciones musicales de Bolivia como patrimonio educativo nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la música criolla republicana y las instituciones de formación musical de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros sobre instituciones musicales con fechas de creación y aportes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Música de la republica: instituciones y música criolla.',
      'Analizamos la música de la epoca republicana y las primeras instituciones de formación.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Himno Nacional: autores, presentación y oficialización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=1
      AND titulo='Himno Nacional: autores, presentación y oficialización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',1,
      'Himno Nacional: autores, presentación y oficialización',
      'Historia del Himno Nacional de Bolivia: autores (Jose Ignacio de Sanjines, Leopoldo Benedetto Vincenti), presentación el 18 de noviembre de 1845, oficialización en 1851, y análisis de sus estrofas.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos el Himno Nacional e identificamos el compás en que esta escrito, anotando en el cuaderno dos estrofas y su significado patriotico con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el HIMNO NACIONAL: autores (Sanjines, Vincenti), presentación 1845, oficialización 1851, análisis de estrofas, compás, para valorar como símbolo patrio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos el compás del Himno Nacional con instrumentos autóctonos de nuestra región y analizamos dos estrofas con su significado, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el Himno Nacional? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el Himno Nacional como símbolo de identidad y respeto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el Himno Nacional como símbolo de identidad y respeto patriotico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la historia, autores, presentación y oficialización del Himno Nacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica el compás del Himno Nacional con instrumentos y analiza estrofas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'180 anos de nuestro Himno Nacional: historia y análisis.',
      'Analizamos la historia, autores, presentación y oficialización del Himno Nacional.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Himnos departamentales de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=1
      AND titulo='Himnos departamentales de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',1,
      'Himnos departamentales de Bolivia',
      'Himnos departamentales de Bolivia (La Paz, Oruro, Potosí, Cochabamba, Santa Cruz, Tarija, Chuquisaca, Beni, Pando), sus autores, contenido patriotico y su rol en la identidad regional.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos el himno de nuestro departamento e identificamos su mensaje patriotico, anotando en el cuaderno quien compuso la letra y la música con detalles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los HIMNOS DEPARTAMENTALES: La Paz (Salmon), Oruro (Achaval), Potosi (Romero), Cochabamba (Vargas), Santa Cruz, Tarija, autores, para valorar nuestra identidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos el himno de nuestro departamento, analizamos su contenido y elaboramos un cuadro de valores que transmite, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los himnos departamentales? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los himnos como expresión de identidad regional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los himnos departamentales como expresión de identidad regional y patriotica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica los himnos departamentales de Bolivia y sus autores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros de valores sobre himnos departamentales con autores y contenido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantos de nuestras regiones: himnos departamentales.',
      'Analizamos los himnos departamentales de Bolivia y sus autores.',
      'cultural',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Formas musicales: militar, criolla, folclórica y academica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=1
      AND titulo='Formas musicales: militar, criolla, folclórica y academica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',1,
      'Formas musicales: militar, criolla, folclórica y academica',
      'Formas musicales de Bolivia: militar (bandas militares, marchas), criolla y folclórica (cueca, huayño, taquirari), academica (Conservatorio, Orquesta Sinfonica), estudiantinas y música de camara.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos que forma musical (militar, criolla, folclórica, academica) escuchamos mas en nuestra comunidad y registramos por que con ejemplos, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las FORMAS MUSICALES: militar (bandas), criolla (cueca), folclórica (huayno, taquirari), academica (Conservatorio), estudiantinas, camara, para clasificar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un album de grupos folclóricos de nuestro departamento con el género que interpretan, y un mapa mental de las formas musicales, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las formas musicales? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la diversidad de formas musicales como riqueza cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la diversidad de formas musicales como riqueza cultural de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las formas musicales militar, criolla, folclórica, academica y estudiantinas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora albumes de grupos folclóricos y mapas mentales de formas musicales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas formas de hacer música: militar, criolla, folclórica y academica.',
      'Analizamos las formas musicales de Bolivia y sus caracteristicas.',
      'cultural',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Música y patriotism: análisis de canciones patrioticas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=1
      AND titulo='Música y patriotism: análisis de canciones patrioticas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',1,
      'Música y patriotism: análisis de canciones patrioticas',
      'Análisis de canciones patrioticas bolivianas (Boquerón de Zulma Yugar, De Regreso de Matilde Casazola, Rojo Amarillo y Verde de Enrique Jurado), sus valores cívicos y mensaje patriotico.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos una canción patriotica (Boquerón, Viva mi Patria Bolivia) y analizamos que valores transmite, anotando en el cuaderno nuestras reflexiones con ejemplos de la letra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA PATRIOTICA: Boqueron (Zulma Yugar), De Regreso (Matilde Casazola), Rojo Amarillo y Verde (Jurado), valores civicos, para fortalecer identidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos analizamos el contenido de una canción patriotica y elaboramos un cuadro de valores que transmite, socializando en clase con participación reflexiva y respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la música patriotica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la música patriotica como expresión de amor a la Patria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la música patriotica como expresión de amor y compromiso con la Patria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las canciones patrioticas bolivianas y los valores cívicos que transmiten.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros de valores sobre canciones patrioticas con análisis de letras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Canciones que nos hablan de la Patria.',
      'Analizamos canciones patrioticas bolivianas y los valores que transmiten.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Música y equidad de género: analizar canciones con valores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=1
      AND titulo='Música y equidad de género: analizar canciones con valores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',1,
      'Música y equidad de género: analizar canciones con valores',
      'Análisis de canciones con mensajes de equidad de género (Iguales de Diego Torres, Constitución Art. 79) y la relación entre música, valores éticos y la no discriminación en la sociedad boliviana.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos la canción «Iguales» de Diego Torres e identificamos que mensaje transmite sobre la equidad, anotando en el cuaderno frases que nos llamen la atención. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos MÚSICA Y EQUIDAD: canciones (Iguales, Diego Torres), Constitución Art. 79, valores éticos (equidad, no discriminación, no violencia), para reflexionar y convivir. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos analizamos una canción con mensaje de equidad y elaboramos un cartel con frases que promuevan la no discriminación, socializando en clase con participación comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre música y equidad? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la equidad de género como compromiso ético y musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la equidad de género como compromiso ético en la música y la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la relación entre música, equidad de género y valores éticos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora carteles con frases de equidad a partir del análisis de canciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Música que nos iguala: equidad de género en canciones.',
      'Analizamos canciones con mensajes de equidad y valores éticos para la convivencia.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Teoría musical: el compás y figuras rítmicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2
      AND titulo='Teoría musical: el compás y figuras rítmicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',2,
      'Teoría musical: el compás y figuras rítmicas',
      'El compás como unidad de medida musical (numerador, denominador), figuras rítmicas (redonda, blanca, negra, corchea, semicorchea) con sus valores y silencios correspondientes, partes de una figura.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos las partes de una figura rítmica (cabeza, plica, corchete) y dibujamos una negra y una corchea con sus silencios, anotando en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el COMPAS Y FIGURAS: numerador, denominador, figuras (redonda, blanca, negra, corchea, semicorchea), silencios, partes (cabeza, plica, corchete), para leer música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En parejas completamos una tabla con figuras rítmicas, sus valores y silencios, y dibujamos un pentagrama con compás 4/4, socializando en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre compases y figuras? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las figuras rítmicas como base de la escritura musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las figuras rítmicas como base de la escritura y lectura musical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el compás, las figuras rítmicas, sus silencios y partes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Completa tablas de figuras rítmicas con valores y silencios y dibuja pentagramas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir y dibujar: compases y figuras rítmicas con silencios.',
      'Analizamos el compás, las figuras rítmicas y sus silencios con sus valores.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Claves, lineas divisorias, pulso y subdivisión
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2
      AND titulo='Claves, lineas divisorias, pulso y subdivisión';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',2,
      'Claves, lineas divisorias, pulso y subdivisión',
      'Claves musicales (Sol, Fa, Do), lineas divisorias y doble barra, lineas adicionales, pulso como unidad de tiempo, subdivisión binaria y ternaria, y uso del metrónomo para mantener el pulso.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Dibujamos las claves de Sol y Fa en un pentagrama e identificamos lineas divisorias en una partitura, anotando en el cuaderno con ejemplos del pentagrama. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos CLAVES Y PULSO: claves (Sol, Fa, Do), lineas divisorias, doble barra, lineas adicionales, pulso, subdivisión (binaria, ternaria), metrónomo, para leer con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos contamos los acentos de compases de 2/4, 3/4 y 4/4 marcando con la mano y utilizando un metrónomo, socializando en clase con participación ordenada y rítmica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre claves y pulso? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las claves y el pulso como elementos fundamentales de la lectura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las claves y el pulso como elementos fundamentales de la lectura musical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las claves, lineas divisorias, pulso y subdivisión del compás.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Dibuja claves en pentagramas y marca acentos de compases con metrónomo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Claves y barras: leer el pentagrama con precisión.',
      'Analizamos las claves, lineas divisorias, pulso y subdivisión del compás.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Compás simple 2/4, 3/4 y 4/4: práctica y solfeo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2
      AND titulo='Compás simple 2/4, 3/4 y 4/4: práctica y solfeo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',2,
      'Compás simple 2/4, 3/4 y 4/4: práctica y solfeo',
      'Compases simples 2/4, 3/4 y 4/4 con sus caracteristicas (fuerte, debil), negra y blanca con punto, redonda y corchea, y solfeo entonado con notas Do, Re, Mi en intervalos de segundas y terceras.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Entonamos la escala de Do (Do, Re, Mi, Fa, Sol, La, Si, Do) con figuras de redonda y negra, anotando en el cuaderno como sentimos la duración de cada figura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los COMPASES SIMPLES: 2/4 (fuerte-debil), 3/4 (fuerte-debil-debil), 4/4 (fuerte-medio-debil), negra con punto, solfeo (Do, Re, Mi), para leer e interpretar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos solfeamos ejercicios en compases de 2/4, 3/4 y 4/4 y grabamos nuestra practica para compartir con un companero, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los compases simples? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los compases simples como base del ritmo musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los compases simples como base del ritmo y la interpretación musical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los compases simples 2/4, 3/4 y 4/4 y el solfeo entonado con Do, Re, Mi.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Solfea ejercicios en compases simples y graba prácticas de solfeo entonado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres compases, muchas posibilidades: 2/4, 3/4 y 4/4.',
      'Practicamos los compases simples y el solfeo entonado con Do, Re y Mi.',
      'productiva',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Metrícula o indicador del compás y figuras con puntillo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2
      AND titulo='Metrícula o indicador del compás y figuras con puntillo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',2,
      'Metrícula o indicador del compás y figuras con puntillo',
      'Metrica como indicador del compás (numerador y denominador), figuras rítmicas con puntillo (negra con punto, blanca con punto) que aumentan la mitad del valor, y su aplicación en la música boliviana.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos una canción de nuestra región que use figuras con puntillo (cueca 3/4) y registramos como suena la negra con punto, anotando en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la METRICA Y PUNTILLO: indicador (numerador, denominador), negra con punto (=1.5 tiempos), blanca con punto (=3 tiempos), aplicación en música boliviana, para leer. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos completamos pentagramas con figuras con puntillo en compases de 3/4 y 4/4 y los interpretamos con palmas, socializando en clase con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre metrica y puntillo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el puntillo como recurso rítmico expresivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el puntillo como recurso rítmico que enriquece la expresión musical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la metrica del compás y las figuras rítmicas con puntillo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Completa pentagramas con figuras con puntillo y las interpreta con palmas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Puntos que alargan: metrica y figuras con puntillo.',
      'Analizamos la metrica del compás y las figuras rítmicas con puntillo.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Ritmos de Bolivia en compases simples: taquirari y chovena
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2
      AND titulo='Ritmos de Bolivia en compases simples: taquirari y chovena';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',2,
      'Ritmos de Bolivia en compases simples: taquirari y chovena',
      'Aplicación de compases simples en ritmos bolivianos: taquirari (2/4, ritmo del oriente), chovena (2/4, danza mojeña), con sus celulas rítmicas caracteristicas e instrumentos tipicos del oriente.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos un taquirari (Veracruz) y una chovena de nuestra región e identificamos el compás y los instrumentos, anotando en el cuaderno con ejemplos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los RITMOS DEL ORIENTE: taquirari (2/4, Takirikiri), chovena (2/4, mojeña), celulas rítmicas, instrumentos (guitarra, violin, tamboril), para valorar el oriente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos identificamos canciones de nuestro contexto en compases de 2/4, 3/4 y 4/4 y elaboramos un cuadro de ritmos bolivianos, socializando con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los ritmos del oriente? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los ritmos orientales como expresión de nuestra diversidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los ritmos del oriente boliviano como expresión de diversidad cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el taquirari y la chovena con sus compases, celulas e instrumentos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros de ritmos bolivianos con compases, celulas e instrumentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ritmos del oriente: taquirari y chovena en 2/4.',
      'Analizamos los ritmos del oriente boliviano aplicando compases simples.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Música barroca de las Misiones Jesuiticas de Chiquitos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2
      AND titulo='Música barroca de las Misiones Jesuiticas de Chiquitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',2,
      'Música barroca de las Misiones Jesuiticas de Chiquitos',
      'Música barroca de las Misiones Jesuiticas de Chiquitos: legado de los jesuitas, fusión de música barroca europea con expresiones indígenas, festivales de música de Chiquitos, y su valor patrimonial.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos un fragmento de música barroca de Chiquitos e identificamos que instrumentos suenan (violines, flautas), anotando en el cuaderno nuestras observaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA BARROCA DE CHIQUITOS: misiones jesuiticas, fusión barroco europeo e indígena, festivales de Chiquitos, valor patrimonial, para valorar nuestro legado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos la música barroca de Chiquitos y elaboramos un mapa mental del legado jesuitico en Bolivia, socializando en clase con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la música barroca de Chiquitos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el legado barroco como patrimonio unico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el legado barroco de Chiquitos como patrimonio unico de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la música barroca de las Misiones Jesuiticas de Chiquitos y su fusión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora mapas mentales sobre el legado jesuitico musical en Chiquitos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Barroco en la selva: música de las Misiones de Chiquitos.',
      'Investigamos la música barroca de las Misiones Jesuiticas de Chiquitos.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Origen del charango y su importancia en la música andina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2
      AND titulo='Origen del charango y su importancia en la música andina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',2,
      'Origen del charango y su importancia en la música andina',
      'Origen del charango como instrumento cordofono de Bolivia, su construcción (caparazon de quirquincho, madera), regiones donde se toca (Potosí, Oruro, La Paz), y su rol en la música andina.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos donde se encuentra el charango mas grande de Bolivia y registramos en el cuaderno que regiones lo tocan mas, con datos concretos y ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el CHARANGO: cordofono, construcción (quirquincho, madera), regiones (Potosi, Oruro, La Paz), música andina, variantes (ronroco), para valorar nuestro instrumento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos el origen del charango y elaboramos una infografía con su historia, construcción y regiones, socializando en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el charango? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el charango como símbolo de la música andina boliviana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el charango como símbolo de la música andina boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el origen, construcción y regions del charango en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora infografías sobre el charango con historia, construcción y regiones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El charango: voz de la música andina boliviana.',
      'Investigamos el origen y la importancia del charango en Bolivia.',
      'investigativa',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Estudiantinas y música de camara en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2
      AND titulo='Estudiantinas y música de camara en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',2,
      'Estudiantinas y música de camara en Bolivia',
      'Estudiantinas en Bolivia (Sajama, Caja de Agua, Challapampa) como conjuntos de instrumentos de cuerda de género folclórico, y la música de camara como grupo reducido sin director, con su historia y caracteristicas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos una interpretación de la estudiantina Sajama de Oruro e identificamos que instrumentos de cuerda suenan, anotando en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las ESTUDIANTINAS Y CAMARA: estudiantinas (Sajama, Caja de Agua, Challapampa), cuerda, folclórico, camara (grupo reducido, sin director), para valorar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos una estudiantina de Bolivia y elaboramos un mapa mental sobre sus instrumentos, género e historia, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las estudiantinas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las estudiantinas como expresión de música de conjunto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las estudiantinas como expresión de música de conjunto y cooperación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las estudiantinas y la música de camara en Bolivia y sus caracteristicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora mapas mentales sobre estudiantinas con instrumentos, género e historia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tocar sin director: estudiantinas y música de camara.',
      'Analizamos las estudiantinas y la música de camara en Bolivia.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Calentamiento vocal: preparación, relajación y postura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3
      AND titulo='Calentamiento vocal: preparación, relajación y postura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',3,
      'Calentamiento vocal: preparación, relajación y postura',
      'Preparación vocal antes de cantar: relajación corporal (cuello, hombros, mandibula), postura correcta (pies separados, espalda recta), y ejercicios de calentamiento vocal (vibraciones, escalas, trabalenguas).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos ejercicios de relajación (giros de cabeza, rotación de hombros) y adoptamos la postura correcta para cantar, anotando en el cuaderno como nos sentimos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el CALENTAMIENTO VOCAL: relajación (cuello, hombros, mandibula), postura (pies, espalda, rodillas), ejercicios (vibraciones, escalas, trabalenguas), para cantar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos ejercicios de calentamiento vocal con vibraciones labiales y escalas con vocales, y llevamos un diario de salud vocal, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el calentamiento vocal? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el calentamiento vocal como practica antes de cantar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el calentamiento vocal como practica necesaria antes de cada interpretación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la preparación vocal, la relajación, la postura y los ejercicios de calentamiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica ejercicios de calentamiento vocal y lleva un diario de salud vocal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preparar el cuerpo para cantar: relajación y postura.',
      'Practicamos la preparación vocal con relajación, postura y ejercicios.',
      'productiva',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Lectura rítmica con corcheas y semicorcheas en repertorio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3
      AND titulo='Lectura rítmica con corcheas y semicorcheas en repertorio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',3,
      'Lectura rítmica con corcheas y semicorcheas en repertorio',
      'Lectura rítmica con corcheas (medio tiempo) y semicorcheas (cuarto de tiempo) aplicadas a repertorio variado del contexto boliviano, celulas rítmicas y el monograma como herramienta de lectura.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos ritmos de nuestra vida diaria (pasos, latido) y los relacionamos con corcheas y semicorcheas, anotando en el cuaderno con ejemplos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la LECTURA RÍTMICA: corcheas (1/2 tiempo), semicorcheas (1/4 tiempo), celulas rítmicas, monograma, repertorio boliviano (taquirari, tinku), para leer con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos componemos una pieza musical en compás simple con corcheas, semicorcheas y silencios inspirada en música boliviana, socializando con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la lectura rítmica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la lectura rítmica como herramienta para interpretar música. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la lectura rítmica como herramienta para interpretar música con precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la lectura rítmica con corcheas, semicorcheas, celulas y monograma.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Compone piezas musicales con corcheas, semicorcheas y silencios en compás simple.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Corcheas y semicorcheas: leer ritmos de nuestra música.',
      'Practicamos la lectura rítmica con corcheas y semicorcheas en música boliviana.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Interpretación vocal: uso del diafragma
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3
      AND titulo='Interpretación vocal: uso del diafragma';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',3,
      'Interpretación vocal: uso del diafragma',
      'Uso del diafragma en la interpretación vocal: estructura y función del diafragma, respiración diafragmatica vs toracica, ejercicios (globo, risa, conteo, libro) y practica con arpegios y escalas.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos el ejercicio del globo o la risa para sentir el diafragma y anotamos en el cuaderno como se mueve nuestro abdomen al respirar diafragmaticamente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el DIAFRAGMA: estructura (musculo cupula), función (respiración), diafragmatica vs toracica, ejercicios (globo, risa, conteo, libro), arpegios, para cantar mejor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos arpegios y escalas con respiración diafragmatica y seleccionamos una canción (Cunumicita) para interpretar en dos grupos, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el diafragma? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la respiración diafragmatica como técnica fundamental del canto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la respiración diafragmatica como técnica fundamental para el canto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la estructura y función del diafragma y los ejercicios de respiración.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica arpegios y escalas con respiración diafragmatica e interpreta canciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Respirar desde el abdomen: el diafragma en el canto.',
      'Practicamos el uso del diafragma en la interpretación vocal con ejercicios.',
      'productiva',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Coro a dos voces: tesitura y armonización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3
      AND titulo='Coro a dos voces: tesitura y armonización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',3,
      'Coro a dos voces: tesitura y armonización',
      'Coro a dos voces: tesitura de la voz (soprano, contralto, tenor, bajo), canto coral a capela o con acompanamiento, coro al unísono vs coro a dos voces, armonización y equidad de participación.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos nuestra tesitura de voz (soprano, tenor) con ayuda del profesor y un instrumento, anotando en el cuaderno a que voz pertenecemos con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el CORO A DOS VOCES: tesitura (soprano, contralto, tenor, bajo), canto (a capela, con acompanamiento), unísono vs dos voces, armonización, para cantar en grupo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos formamos un coro a dos voces (sopranos y tenores) y practicamos una canción de nuestro contexto con armonización, socializando en clase con participación coordinada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el coro a dos voces? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el coro como experiencia de cooperación y equidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el coro como experiencia de cooperación, equidad y trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la tesitura de la voz, el coro a dos voces y la armonización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Forma coros a dos voces e interpreta canciones con armonización de voces.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos voces que se complementan: coro a dos voces.',
      'Formamos un coro a dos voces analizando tesitura y armonización.',
      'ludica',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ensambles instrumentales del oriente boliviano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3
      AND titulo='Ensambles instrumentales del oriente boliviano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',3,
      'Ensambles instrumentales del oriente boliviano',
      'Ensambles instrumentales del oriente boliviano: instrumentos autóctonos (flautín, tamboril) y folclóricos (arpa, guitarra, violin, trompeta), notación de ensambles y música de Chiquitos.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos instrumentos del oriente boliviano (arpa, violin, tamboril) que se usan en nuestra región y registramos como se combinan en un ensamble, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los ENSAMBLES DEL ORIENTE: autóctonos (flautin, tamboril), folclóricos (arpa, guitarra, violin, trompeta), notación, Chiquitos, para interpretar en conjunto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos seleccionamos un tema del oriente (Romanza Chiquitana) y elaboramos la notación rítmica con instrumentos del contexto, socializando el ensamble con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los ensambles del oriente? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los ensambles del oriente como riqueza musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los ensambles del oriente boliviano como riqueza musical y cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los ensambles instrumentales del oriente y su notación musical.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora notaciones rítmicas para ensambles con instrumentos del oriente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sonidos del oriente: ensambles instrumentales bolivianos.',
      'Analizamos los ensambles instrumentales del oriente boliviano y su notación.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Repertorio de canciones del contexto a dos voces
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3
      AND titulo='Repertorio de canciones del contexto a dos voces';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',3,
      'Repertorio de canciones del contexto a dos voces',
      'Repertorio de canciones del contexto boliviano a dos voces: estructura melódica (voz principal y secundaria), armonización (terceras, sextas), estilos musicales y determinación de la tonalidad adecuada.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos una canción a dos voces de nuestro contexto e identificamos la voz principal y la secundaria, anotando en el cuaderno como se armonizan entre si. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el REPERTORIO A DOS VOCES: estructura (voz principal, secundaria), armonización (terceras, sextas), estilos (folclórico, clásico), para interpretar en grupo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos una canción del acervo folclórico nacional a dos voces (sopranos y tenores) con acompanamiento instrumental, socializando en clase con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el repertorio a dos voces? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el canto a dos voces como expresión armónica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el canto a dos voces como expresión armónica y de cooperación musical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la estructura, armonización y tonalidad de canciones a dos voces.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Interpreta canciones del contexto a dos voces con acompanamiento instrumental.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantar a dos voces: repertorio de nuestra música.',
      'Interpretamos canciones del contexto boliviano a dos voces con armonización.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Música como legado de valentia: valores en la interpretación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3
      AND titulo='Música como legado de valentia: valores en la interpretación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',3,
      'Música como legado de valentia: valores en la interpretación',
      'Música como legado de valentia y resistencia (músicos del Titanic), la música como refugio en momentos dificiles, y el valor de la música como profesión, arte y acción que evoca sentimientos.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Recordamos un momento difficile donde la música nos acompano y registramos en el cuaderno como nos hizo sentir, con un ejemplo concreto de nuestra experiencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA COMO LEGADO: músicos del Titanic, refugio en crisis, valentia, profesión, arte, sentimientos, para valorar la música como acompanante de la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos reflexionamos sobre el valor de la música en momentos dificiles y elaboramos un collage con imagenes y frases, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el valor de la música? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la música como acompanante en todos los momentos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la música como acompanante en todos los momentos de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el valor de la música como legado, profesión y expresión de sentimientos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora collages sobre la música como refugio con imagenes y frases.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La música que nos acompana: valor y valentia.',
      'Reflexionamos sobre el valor de la música como legado de valentia y resistencia.',
      'integrada',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Músicos y compositores destacados de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3
      AND titulo='Músicos y compositores destacados de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','2°',3,
      'Músicos y compositores destacados de Bolivia',
      'Músicos y compositores destacados de Bolivia: Gilberto Rojas (Viva Santa Cruz), Teofilo Vargas, Simeon Roncal, Modesta Sanjines, Adolfo Ballivian, y sus aportes a la música criolla y academica.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos un músico o compositor de Bolivia (Gilberto Rojas, Teofilo Vargas) y registramos su obra mas destacada, anotando en el cuaderno con detalles de su trayectoria. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los MUSICOS BOLIVIANOS: Gilberto Rojas (Viva Santa Cruz), Teofilo Vargas, Simeon Roncal, Modesta Sanjines, Ballivian, aportes, criolla, academica, para valorar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos la biografía de un músico o compositor boliviano con su obra y aporte al folclore nacional, socializando en clase con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los músicos bolivianos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos a nuestros músicos como orgullo cultural nacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora a los músicos y compositores bolivianos como orgullo cultural nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica músicos y compositores destacados de Bolivia y sus aportes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora biografías de músicos bolivianos con sus obras y aportes al folclore.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestros músicos: compositores que enorgullecen a Bolivia.',
      'Investigamos músicos y compositores destacados de Bolivia y sus aportes.',
      'cultural',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

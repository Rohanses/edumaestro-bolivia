-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Educación Musical · 3° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Educación Musical, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Organología y formas musicales del folclore boliviano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1
      AND titulo='Organología y formas musicales del folclore boliviano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',1,
      'Organología y formas musicales del folclore boliviano',
      'Organología musical como estudio de instrumentos, análisis de formas musicales en el folclore boliviano (rígida, flexible, libre) y danzas folclóricas del occidente (morenada, tinku, diablada, mineritos).',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos una danza de nuestra comunidad (morenada, tinku, diablada) y describimos sus instrumentos y vestimenta, anotando en el cuaderno con detalles concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la ORGANOLOGÍA Y FORMAS: instrumentos, formas (rígida, flexible, libre), danzas occidente (morenada, tinku, diablada), para valorar la diversidad cultural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un cuestionario para personas mayores sobre las danzas de nuestra comunidad y registramos las respuestas, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la organología? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la organología como estudio de nuestra riqueza instrumental. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la organología como estudio de la riqueza instrumental de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la organología, las formas musicales y las danzas del occidente de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuestionarios sobre danzas de su comunidad con instrumentos y vestimenta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Instrumentos y danzas: la organología del folclore.',
      'Analizamos la organología y las formas musicales del folclore boliviano.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Danzas folclóricas de valles y llanos de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1
      AND titulo='Danzas folclóricas de valles y llanos de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',1,
      'Danzas folclóricas de valles y llanos de Bolivia',
      'Danzas folclóricas de los valles (rueda chapaca, tobas, bailecito, pujllay) y de los llanos (taquirari, chovena, macheteros, sarao), con sus caracteristicas, vestimenta y significado cultural.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos una danza de los valles o llanos que nos guste (rueda chapaca, taquirari) y describimos sus movimientos y vestimenta, anotando en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las DANZAS DE VALLES Y LLANOS: valles (rueda chapaca, tobas, bailecito, pujllay), llanos (taquirari, chovena, macheteros, sarao), para valorar la identidad regional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un collage con imagenes de las danzas de nuestra comunidad organizadas por región, y lo socializamos en clase con participación creativa y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las danzas de valles y llanos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las danzas como expresión de identidad regional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las danzas de valles y llanos como expresión de identidad regional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica las danzas folclóricas de los valles y llanos de Bolivia y sus caracteristicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora collages con danzas de Bolivia organizadas por región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Bailes de valles y llanos: danzas que nos identifican.',
      'Analizamos las danzas folclóricas de los valles y llanos de Bolivia.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Compositores e intérpretes bolivianos y derechos de autor
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1
      AND titulo='Compositores e intérpretes bolivianos y derechos de autor';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',1,
      'Compositores e intérpretes bolivianos y derechos de autor',
      'Compositores e intérpretes bolivianos (Apolinar Camacho, Teofilo Vargas, Gilberto Rojas, Nilo Soruco), sus obras, y los derechos de autor (Ley Nro. 1322) como protección de creaciones musicales.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos un compositor boliviano (Apolinar Camacho, Gilberto Rojas) y registramos su obra mas destacada, anotando en el cuaderno con datos de su biografía. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los COMPOSITORES Y DERECHOS: Apolinar Camacho (Viva mi Patria), Teofilo Vargas, Gilberto Rojas, Nilo Soruco, Ley 1322 (derechos de autor), para valorar y proteger. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos la biografía de un compositor y elaboramos un resumen con sus obras, y componemos nuestra propia letra musical, socializando con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los compositores y derechos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el respeto a los derechos de autor como compromiso ético. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el respeto a los derechos de autor como compromiso ético y legal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la obra de compositores bolivianos y la importancia de los derechos de autor.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora biografías de compositores y compone letras musicales propias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestros compositores: música y derechos de autor.',
      'Analizamos compositores bolivianos y los derechos de autor en música.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Conjuntos folclóricos representativos de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1
      AND titulo='Conjuntos folclóricos representativos de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',1,
      'Conjuntos folclóricos representativos de Bolivia',
      'Conjuntos folclóricos de Bolivia (Kalamarka, Los Kjarkas, Savia Andina, Montoneros de Mendez, Trio Los Cambitas, Grupo Femenino Bolivia), su trayectoria, temas musicales y aporte al folclore nacional.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos un tema de Kalamarka o Los Kjarkas e identificamos que instrumentos suenan y que mensaje transmite, anotando en el cuaderno nuestras observaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los CONJUNTOS FOLCLORICOS: Kalamarka, Los Kjarkas, Savia Andina, Montoneros, Trio Cambitas, Grupo Femenino Bolivia, para valorar nuestra música y trayectoria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos organizamos un conjunto folclórico con companeros, seleccionamos un tema y ensayamos para presentarlo en un acto civico, socializando con participación comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los conjuntos folclóricos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los conjuntos folclóricos como orgullo nacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los conjuntos folclóricos bolivianos como orgullo nacional y cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica los conjuntos folclóricos representativos de Bolivia y sus aportes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Organiza conjuntos folclóricos y ensaya temas para presentaciones civicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Grupos que enorgullecen: conjuntos folclóricos de Bolivia.',
      'Analizamos los conjuntos folclóricos representativos de Bolivia.',
      'cultural',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La música y sus efectos sociales en los adolescentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1
      AND titulo='La música y sus efectos sociales en los adolescentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',1,
      'La música y sus efectos sociales en los adolescentes',
      'La música y la sociedad: efectos positivos (socialización, memoria, concentración) y efectos negativos (mensajes antisociales, depresión) en los adolescentes, y la importancia de elegir música sana.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Analizamos la letra y ritmo de una canción que escuchamos y identificamos sus mensajes positivos o negativos, anotando en el cuaderno nuestras reflexiones con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los EFECTOS SOCIALES: positivos (socialización, memoria, concentración), negativos (antisociales, depresión), para elegir música sana responsablemente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos el impacto de la música en el comportamiento humano y elaboramos un ensayo breve citando dos autores, socializando con participación crítica y analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los efectos sociales? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la elección de música sana como compromiso personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la elección de música sana como compromiso personal y responsable.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los efectos positivos y negativos de la música en los adolescentes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora ensayos sobre el impacto de la música en el comportamiento humano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Música que influye: efectos sociales en adolescentes.',
      'Analizamos los efectos positivos y negativos de la música en adolescentes.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Conformación de conjuntos folclóricos y bandas de guerra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1
      AND titulo='Conformación de conjuntos folclóricos y bandas de guerra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',1,
      'Conformación de conjuntos folclóricos y bandas de guerra',
      'Conformación de conjuntos folclóricos en unidades educativas, bandas de guerra estudiantiles (tambores, bombos, cornetas, liras), conjuntos vocales, y su rol en el desarrollo de habilidades musicales.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos que conjunto musical o banda existe en nuestra unidad educativa y registramos que instrumentos utilizan, anotando en el cuaderno con detalles concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los CONJUNTOS ESCOLARES: folclóricos (instrumentos autóctonos), bandas de guerra (tambores, bombos, cornetas), conjuntos vocales, para desarrollar habilidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un proyecto educativo para conformar un coro, conjunto folclórico o banda de guerra en nuestra unidad educativa, socializando con participación comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los conjuntos escolares? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la participación en conjuntos musicales como compromiso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la participación en conjuntos musicales escolares como compromiso y responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la conformación de conjuntos folclóricos, bandas de guerra y conjuntos vocales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora proyectos educativos para conformar conjuntos musicales escolares.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hacer música en la escuela: conjuntos y bandas.',
      'Analizamos la conformación de conjuntos folclóricos y bandas de guerra escolares.',
      'productiva',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Música y valores: análisis de canciones bolivianas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1
      AND titulo='Música y valores: análisis de canciones bolivianas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',1,
      'Música y valores: análisis de canciones bolivianas',
      'Análisis de letras de canciones bolivianas (En el funeral del Rio de Luis Rico, Solo le pido a Dios de Leon Gieco) y su relación con los valores humanos, sociocomunitarios y el cuidado del medio ambiente.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos «En el funeral del Rio» de Luis Rico e identificamos que valores transmite sobre el cuidado del agua y la naturaleza, anotando en el cuaderno nuestras reflexiones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos MÚSICA Y VALORES: canciones (Luis Rico, Leon Gieco), valores humanos, sociocomunitarios, medio ambiente, Constitución Art. 8, para reflexionar y sensibilizar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos armamos un repertorio de 10 canciones que promuevan valores y respeto a la naturaleza, y analizamos una letra, socializando con participación reflexiva y crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre música y valores? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la música como herramienta de sensibilización social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la música como herramienta de sensibilización y promoción de valores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la relación entre letras de canciones bolivianas y valores sociocomunitarios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora repertorios de canciones que promueven valores y analiza letras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Canciones que enseñan: valores en la música boliviana.',
      'Analizamos letras de canciones y los valores que transmiten para la comunidad.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Festividad de San Ignacio de Moxos: música y sincretismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1
      AND titulo='Festividad de San Ignacio de Moxos: música y sincretismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',1,
      'Festividad de San Ignacio de Moxos: música y sincretismo',
      'Festividad de San Ignacio de Moxos (Beni): combinación de religión catolica con tradiciones indígenas, música barroca moxeña, danzas y rituales como expresión de sincretismo cultural.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos la festividad de San Ignacio de Moxos y registramos como se combina la religión catolica con tradiciones indígenas, anotando en el cuaderno con detalles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la FESTIVIDAD DE MOXOS: San Ignacio de Loyola, religión catolica, tradiciones indígenas, música barroca, danzas, sincretismo, para valorar la diversidad cultural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un esquema de las danzas folclóricas de Bolivia por región y completamos datos sobre la festividad de Moxos, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la festividad de Moxos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el sincretismo cultural como riqueza de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el sincretismo cultural de Moxos como riqueza de la diversidad boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la festividad de San Ignacio de Moxos y su sincretismo cultural y musical.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora esquemas de danzas folclóricas por región con datos de festividades.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Música y fe en Moxos: sincretismo cultural boliviano.',
      'Analizamos la festividad de San Ignacio de Moxos y su sincretismo musical.',
      'cultural',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Cualidades del sonido: altura, intensidad, timbre y duración
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2
      AND titulo='Cualidades del sonido: altura, intensidad, timbre y duración';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',2,
      'Cualidades del sonido: altura, intensidad, timbre y duración',
      'Cualidades del sonido: altura o tono (grave o agudo, frecuencia en Hz), intensidad (fuerte o debil, decibelios dB), timbre (color del sonido, identifica instrumentos) y duración (largo o corto).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos dos instrumentos diferentes (guitarra y quena) e identificamos cual es mas grave y cual mas agudo, anotando en el cuaderno con ejemplos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las CUALIDADES DEL SONIDO: altura (grave, agudo, Hz), intensidad (fuerte, debil, dB), timbre (color), duración (largo, corto), para distinguir sonidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos seleccionamos una canción e identificamos la altura, intensidad, timbre y duración de los instrumentos, socializando el análisis con participación ordenada y analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las cualidades del sonido? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las cualidades del sonido como base de la percepción musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las cualidades del sonido como base de la percepción y apreciación musical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las cuatro cualidades del sonido: altura, intensidad, timbre y duración.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Analiza canciones identificando las cualidades del sonido de los instrumentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los cuatro rostros del sonido: altura, intensidad, timbre y duración.',
      'Analizamos las cuatro cualidades del sonido con ejemplos de instrumentos.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Normas de escritura musical y tresillo de corchea
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2
      AND titulo='Normas de escritura musical y tresillo de corchea';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',2,
      'Normas de escritura musical y tresillo de corchea',
      'Normas de escritura musical (posición de la plica, corchetes, barras, alteraciones) y el tresillo de corchea como figura rítmica que introduce 3 notas donde habrian 2, con su uso en himnos y marchas.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Dibujamos figuras musicales en un pentagrama aplicando las normas (plica arriba o abajo) y graficamos un tresillo de corchea, anotando en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las NORMAS Y TRESILLO: plica (arriba, abajo), corchetes, barras, alteraciones, tresillo de corchea (3 en lugar de 2), para escribir música correctamente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En parejas graficamos un pentagrama con figuras rítmicas regulares y tresillos, e identificamos tresillos en partituras de himnos, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las normas y el tresillo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las normas de escritura como base de la precisión musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las normas de escritura musical como base de la precisión y claridad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las normas de escritura musical y el tresillo de corchea con su uso.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Grafica pentagramas con figuras regulares y tresillos aplicando normas de escritura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Escribir música con normas: el tresillo de corchea.',
      'Analizamos las normas de escritura musical y el uso del tresillo de corchea.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Solfeo entonado y rezado con notas Do, Re, Mi, Fa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2
      AND titulo='Solfeo entonado y rezado con notas Do, Re, Mi, Fa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',2,
      'Solfeo entonado y rezado con notas Do, Re, Mi, Fa',
      'Solfeo entonado como técnica para cantar melodías con precisión y afinación, solfeo rezado o hablado para leer notas sin entonar, y practica con notas Do, Re, Mi, Fa en intervalos de segundas y terceras.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Memorizamos la posición de las notas Do, Re, Mi, Fa en el pentagrama y las interpretamos con un instrumento, anotando en el cuaderno la altura de cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el SOLFEO: entonado (cantar con precisión y afinación), rezado (leer sin entonar), notas Do Re Mi Fa, intervalos (segundas, terceras), para leer y cantar música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos graficamos un pentagrama con figuras musicales y aplicamos el solfeo rezado y entonado de forma individual y conjunta, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el solfeo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el solfeo como base de la lectura y entonación musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el solfeo como base de la lectura y entonación musical precisa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el solfeo entonado, el rezado y la practica con notas Do, Re, Mi, Fa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Grafica pentagramas y aplica el solfeo rezado y entonado con notas musicales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Leer y cantar: solfeo entonado y rezado.',
      'Practicamos el solfeo entonado y rezado con las notas Do, Re, Mi, Fa.',
      'productiva',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Identificación de voces y tipos de voz en intérpretes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2
      AND titulo='Identificación de voces y tipos de voz en intérpretes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',2,
      'Identificación de voces y tipos de voz en intérpretes',
      'Tipos de voz (soprano, mezzosoprano, contralto, tenor, baritono, bajo), identificación de la tesitura de cada estudiante con ayuda de un instrumento, y clasificación de voces de intérpretes nacionales.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos nuestro tipo de voz (soprano, tenor, etc.) con ayuda del profesor y un instrumento, anotando en el cuaderno a que tesitura pertenecemos con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los TIPOS DE VOZ: soprano, mezzosoprano, contralto (mujeres), tenor, baritono, bajo (hombres), tesitura, identificación, para clasificar nuestras voces. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos el tipo de voz de artistas nacionales e internacionales e identificamos notas en partituras con su duración, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los tipos de voz? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la diversidad de voces como riqueza del canto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la diversidad de voces como riqueza del canto coral y solista.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los tipos de voz, la tesitura y la clasificación de voces humanas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Identifica su tipo de voz y clasifica voces de intérpretes nacionales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestra voz: tipos y tesitura en intérpretes bolivianos.',
      'Identificamos tipos de voz y nuestra propia tesitura con instrumentos.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Análisis de canciones: El minero y Tres rosas rojas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2
      AND titulo='Análisis de canciones: El minero y Tres rosas rojas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',2,
      'Análisis de canciones: El minero y Tres rosas rojas',
      'Análisis de canciones bolivianas (El minero de Savia Andina, Tres rosas rojas de Alaxpacha) y sus valores humanos, socioculturales, sentimientos y mensajes sobre la vida y el amor a la tierra.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos «El minero» de Savia Andina e identificamos que sentimientos transmite sobre la vida del minero, anotando en el cuaderno frases que nos llamen la atención. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el ANALISIS DE CANCIONES: El minero (Savia Andina, vida minera), Tres rosas rojas (Alaxpacha, amor), valores humanos, socioculturales, para reflexionar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos analizamos una canción de nuestra región y elaboramos un cuadro de valores que transmite, socializando en clase con participación reflexiva y respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el análisis de canciones? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las canciones como portadoras de historias y valores. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las canciones bolivianas como portadoras de historias y valores comunitarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el contenido y los valores de canciones bolivianas como El minero y Tres rosas rojas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros de valores sobre canciones de su región con análisis de letras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Canciones que cuentan historias: El minero y Tres rosas rojas.',
      'Analizamos canciones bolivianas y los valores que transmiten.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Solfeo aplicado a canciones del contexto boliviano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2
      AND titulo='Solfeo aplicado a canciones del contexto boliviano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',2,
      'Solfeo aplicado a canciones del contexto boliviano',
      'Aplicación del solfeo entonado y rezado a canciones del contexto boliviano (Feliz cumpleaños, Ay Rosita, Caporales de Jacha Mallku), con practica de patrones rítmicos y lectura de partituras.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Interpretamos con un instrumento las notas Do, Re, Mi, Fa de una canción sencilla (Feliz cumpleaños) y registramos en el cuaderno como se leen las notas en el pentagrama. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el SOLFEO APLICADO: entonado, rezado, canciones (Feliz cumpleaños, Ay Rosita, Caporales), patrones rítmicos, lectura de partituras, para interpretar música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos aplicamos el solfeo rezado y entonado a una canción del contexto boliviano y la interpretamos de forma individual y conjunta, socializando con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el solfeo aplicado? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el solfeo como herramienta para interpretar nuestra música. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el solfeo como herramienta para interpretar la música de su contexto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la aplicación del solfeo entonado y rezado a canciones del contexto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Aplica el solfeo a canciones bolivianas interpretando con instrumentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Solfear nuestra música: canciones del contexto boliviano.',
      'Aplicamos el solfeo a canciones del contexto boliviano con partituras.',
      'productiva',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Marcado de tiempos y escalas ascendentes y descendentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2
      AND titulo='Marcado de tiempos y escalas ascendentes y descendentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',2,
      'Marcado de tiempos y escalas ascendentes y descendentes',
      'Marcado de tiempos en compases 4/4, 3/4 y 2/4 con la mano, escalas ascendentes y descendentes (Do, Re, Mi, Fa, Sol, La, Si, Do), y practica de patrones rítmicos con figuras musicales.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Marcamos los tiempos de compases 4/4, 3/4 y 2/4 con la mano y entonamos la escala de Do ascendente y descendente, anotando en el cuaderno las notas correspondientes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el MARCADO Y ESCALAS: compases (4/4, 3/4, 2/4), marcado de tiempos, escalas ascendentes y descendentes (Do Re Mi Fa Sol La Si Do), patrones rítmicos, para leer. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos graficamos pentagramas con figuras y compases, y aplicamos el solfeo rezado y entonado de forma individual y conjunta, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el marcado y escalas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el marcado como base del ritmo y la interpretación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el marcado de tiempos como base del ritmo y la interpretación grupal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el marcado de tiempos en compases y las escalas ascendentes y descendentes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Grafica pentagramas con compases y aplica el solfeo con escalas musicales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Marcar y escalar: tiempos y escalas musicales.',
      'Practicamos el marcado de tiempos y las escalas ascendentes y descendentes.',
      'productiva',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Silencios musicales y su valor en la composición
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2
      AND titulo='Silencios musicales y su valor en la composición';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',2,
      'Silencios musicales y su valor en la composición',
      'Silencios musicales como equivalentes a las figuras rítmicas (silencio de redonda, blanca, negra, corchea), su valor en la composición y su importancia para crear contraste y dinamica en la música.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos silencios en una partitura y los relacionamos con sus figuras correspondientes (silencio de negra = negra), anotando en el cuaderno con ejemplos practicos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los SILENCIOS MUSICALES: redonda, blanca, negra, corchea, semicorchea, valor, equivalencia con figuras, contraste, dinamica, para crear música con pausas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos componemos una pieza musical en compás simple con figuras y silencios inspirada en música boliviana, socializando con participación creativa y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los silencios musicales? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los silencios como elementos que dan vida a la música. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los silencios musicales como elementos que dan contraste y vida a la música.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los silencios musicales, su valor y su equivalencia con las figuras rítmicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Compone piezas musicales con figuras y silencios en compás simple.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El sonido del silencio: pausas que dan vida a la música.',
      'Analizamos los silencios musicales y su importancia en la composición.',
      'investigativa',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Calentamiento vocal con tres notas: Do, Re, Mi
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3
      AND titulo='Calentamiento vocal con tres notas: Do, Re, Mi';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',3,
      'Calentamiento vocal con tres notas: Do, Re, Mi',
      'Ejercicios de calentamiento vocal con tres notas (Do, Re, Mi): ejercicios corporales (rotación de cabeza, hombros), respiración diafragmatica, vocalización con silabas (ma, me, mi, mo, mu) y escalas.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos ejercicios corporales (rotación de cabeza, hombros) y respiración diafragmatica, anotando en el cuaderno como nos sentimos despues de la practica con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el CALENTAMIENTO VOCAL: corporal (cabeza, hombros), respiración (diafragmatica), vocalización (ma me mi mo mu), tres notas (Do Re Mi), escalas, para cuidar la voz. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos aplicamos ejercicios de calentamiento con las notas Do, Re, Mi entonando silabas y vocalizamos la chovena «Piama», socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el calentamiento vocal? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el calentamiento vocal como practica antes de cantar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el calentamiento vocal como practica necesaria antes de cada interpretación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los ejercicios de calentamiento vocal con tres notas y la respiración diafragmatica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Aplica ejercicios de calentamiento vocal con notas Do, Re, Mi y vocaliza canciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preparar la voz: calentamiento vocal con tres notas.',
      'Practicamos el calentamiento vocal con las notas Do, Re y Mi.',
      'productiva',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Clasificación y técnicas de interpretación instrumental
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3
      AND titulo='Clasificación y técnicas de interpretación instrumental';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',3,
      'Clasificación y técnicas de interpretación instrumental',
      'Clasificación de instrumentos musicales (cuerda, viento, percusión, electronicos), técnicas de interpretación (afinación, acordes para guitarra), y nomenclatura de instrumentos (notación española e inglesa).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos a que familia pertenece un instrumento de nuestra comunidad (guitarra, quena, bombo) y describimos como se produce su sonido, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los INSTRUMENTOS Y TÉCNICAS: cuerda (guitarra, violin, charango), viento (flauta, quena, trompeta), percusión (bombo, timbal), afinación, acordes, para interpretar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos seleccionamos un instrumento y elaboramos un esquema de llaves de las familias instrumentales con ejemplos de Bolivia, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los instrumentos y técnicas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los instrumentos como herramientas de expresión musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los instrumentos musicales como herramientas de expresión y creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la clasificación de instrumentos, las técnicas de interpretación y la nomenclatura.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora esquemas de familias instrumentales con ejemplos de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tocar instrumentos: clasificación, técnicas y nomenclatura.',
      'Analizamos la clasificación, técnicas de interpretación y nomenclatura de instrumentos.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Himnos, marchas y canciones patrioticas de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3
      AND titulo='Himnos, marchas y canciones patrioticas de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',3,
      'Himnos, marchas y canciones patrioticas de Bolivia',
      'Himnos (Nacional, departamentales), marchas bolivianas (Naval, La Patria, Colorados, Presidencial, Talacocha) y canciones patrioticas (Viva mi Patria Bolivia, La Patria, Rojo Amarillo y Verde) con su significado.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos si un fragmento musical es himno, marcha o canción patriotica y analizamos su letra, anotando en el cuaderno con ejemplos concretos de cada tipo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los HIMNOS Y MARCHAS: himnos (Nacional, departamentales), marchas (Naval, La Patria, Colorados, Presidencial), canciones patrioticas, para valorar el civismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos interpretamos una canción patriotica (La Patria de Juan Enrique Jurado) aplicando calentamiento vocal y vocalización, socializando con participación comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre himnos y marchas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el respeto a los himnos como expresión de patriotismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el respeto a los himnos y marchas como expresión de patriotismo y civismo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los himnos, marchas y canciones patrioticas de Bolivia y su significado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Interpreta canciones patrioticas aplicando técnicas de calentamiento vocal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantos de la Patria: himnos, marchas y canciones patrioticas.',
      'Analizamos himnos, marchas y canciones patrioticas de Bolivia.',
      'cultural',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Nomenclatura del instrumento musical: guitarra y flauta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3
      AND titulo='Nomenclatura del instrumento musical: guitarra y flauta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',3,
      'Nomenclatura del instrumento musical: guitarra y flauta',
      'Nomenclatura musical de la guitarra (seis cuerdas: Mi, Si, Sol, Re, La, Mi), acordes básicos, y la flauta dulce con su digitación, notación española (Do Re Mi) e inglesa (C D E) para interpretar.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos las seis cuerdas de la guitarra (Mi, Si, Sol, Re, La, Mi) y las notas de la flauta dulce, anotando en el cuaderno con la notación española e inglesa. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la NOMENCLATURA: guitarra (6 cuerdas: Mi Si Sol Re La Mi), acordes, flauta dulce (digitación), notación espanola e inglesa, para interpretar instrumentos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos interpretamos con guitarra o flauta un tema musical (Ojos azures, Mosquito de la Chikungunya) aplicando la nomenclatura, socializando con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la nomenclatura? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la nomenclatura como lenguaje universal de la música. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la nomenclatura musical como lenguaje universal para interpretar instrumentos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la nomenclatura de la guitarra, la flauta y las notaciones española e inglesa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Interpreta temas musicales con guitarra o flauta aplicando la nomenclatura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nombres y sonidos: nomenclatura de guitarra y flauta.',
      'Analizamos la nomenclatura de la guitarra y la flauta dulce para interpretar.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ensamble instrumental: melódicos, armónicos y rítmicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3
      AND titulo='Ensamble instrumental: melódicos, armónicos y rítmicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',3,
      'Ensamble instrumental: melódicos, armónicos y rítmicos',
      'Ensamble instrumental con tres familias: instrumentos melódicos (violín, flauta, quena), armónicos (piano, acordeon, arpa) y rítmicos (maracas, tambor, bombo, platillos), con practica de partituras.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos que instrumentos de nuestra escuela son melódicos, armónicos o rítmicos y los clasificamos, anotando en el cuaderno con ejemplos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el ENSAMBLE INSTRUMENTAL: melódicos (violin, flauta, quena), armónicos (piano, acordeon, arpa), rítmicos (maracas, tambor, bombo), partituras, para interpretar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos de forma individual con un instrumento y luego ensamblamos el tema «Rosita Pochi» con las partituras, socializando la interpretación con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el ensamble? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el ensamble como experiencia de cooperación musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el ensamble instrumental como experiencia de cooperación y trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el ensamble instrumental con familias melódicas, armónicas y rítmicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Interpreta temas en ensamble con partituras y instrumentos de tres familias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tocar juntos: ensamble con melódicos, armónicos y rítmicos.',
      'Analizamos y practicamos el ensamble instrumental con tres familias.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Coro a dos voces con melodía y ostinato rítmico melódico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3
      AND titulo='Coro a dos voces con melodía y ostinato rítmico melódico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',3,
      'Coro a dos voces con melodía y ostinato rítmico melódico',
      'Coro a dos voces con armonización por terceras paralelas, ostinato rítmico melódico como patron repetitivo que acompana la melodía, y practica con canciones folclóricas bolivianas.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos ejercicios de relajación, respiración y vocalización, y luego practicamos una canción al unisono, anotando en el cuaderno como nos coordinamos en grupo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el CORO Y OSTINATO: coro a dos voces, armonización por terceras paralelas, ostinato rítmico melódico (patron repetitivo), canciones folclóricas, para cantar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos seleccionamos una canción folclórica, la interpretamos a dos voces con ostinato y la presentamos en un acto civico, socializando con participación coordinada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el coro y ostinato? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el coro a dos voces como expresión de armonía comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el coro a dos voces como expresión de armonía y cooperación comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el coro a dos voces, la armonización por terceras y el ostinato rítmico melódico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Interpreta canciones folclóricas a dos voces con ostinato en actos civicos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos voces y ostinato: armonía coral boliviana.',
      'Formamos un coro a dos voces con ostinato rítmico melódico.',
      'ludica',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Plan de actividad musical: componer una canción en grupo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3
      AND titulo='Plan de actividad musical: componer una canción en grupo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',3,
      'Plan de actividad musical: componer una canción en grupo',
      'Plan de actividad musical para componer una canción en grupo: titulo, objetivo, actividades (letra, melodía, ensamble, ensayo), tiempo, recursos (humanos, materiales, economicos), evaluación y presentación.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Elegimos un titulo y un objetivo para nuestra canción (ej: Mi querida Bolivia) y registramos que queremos expresar, anotando en el cuaderno con detalles del plan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el PLAN MUSICAL: titulo, objetivo, actividades (letra, melodía, ensamble, ensayo), tiempo, recursos (humanos, materiales, economicos), para componer canciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un plan musical completo para componer una canción con letra, melodía y ensamble, y lo presentamos en clase con participación creativa y comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el plan musical? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la composición musical como expresión de creatividad grupal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la composición musical como expresión de creatividad y trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el plan de actividad musical con sus componentes, fases y recursos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora planes de actividad musical para componer canciones en grupo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Crear nuestra canción: plan de composición musical grupal.',
      'Elaboramos un plan para componer una canción en grupo con todos sus pasos.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Intérpretes y grupos musicales destacados de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3
      AND titulo='Intérpretes y grupos musicales destacados de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','3°',3,
      'Intérpretes y grupos musicales destacados de Bolivia',
      'Intérpretes y grupos musicales destacados de Bolivia (Los Kjarkas, Kalamarka, Savia Andina, Luzmila Carpio, Yuri Ortuño, Esther Marisol), su trayectoria, aportes al folclore y proyección internacional.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos un interprete o grupo de Bolivia (Los Kjarkas, Luzmila Carpio) y registramos su trayectoria y aporte al folclore, anotando en el cuaderno con datos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los INTERPRETES BOLIVIANOS: Los Kjarkas, Kalamarka, Savia Andina, Luzmila Carpio, Yuri Ortuno, Esther Marisol, trayectoria, aportes, para valorar el folclore. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos la biografía de un interprete o grupo boliviano con su trayectoria y aporte al folclore nacional, socializando con participación respetuosa y orgullosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los intérpretes? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos a nuestros intérpretes como embajadores culturales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora a los intérpretes bolivianos como embajadores culturales de nuestra nación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica intérpretes y grupos musicales destacados de Bolivia y sus aportes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora biografías de intérpretes y grupos musicales bolivianos con trayectoria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voces y grupos que llevan a Bolivia al mundo.',
      'Investigamos intérpretes y grupos musicales destacados de Bolivia.',
      'cultural',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

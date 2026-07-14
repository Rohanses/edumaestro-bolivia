-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Ciencias Sociales · 6° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Ciencias Sociales, 6° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La Segunda Guerra Mundial: el ascenso del nazismo y la expansión alemana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='La Segunda Guerra Mundial: el ascenso del nazismo y la expansión alemana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',1,
      'La Segunda Guerra Mundial: el ascenso del nazismo y la expansión alemana',
      'Aborda las contradicciones internacionales tras Versalles, el ascenso de Hitler, el Holocausto y la expansión alemana con el Anschluss y la Blitzkrieg. Sirve para reconocer los peligros del odio, el racismo y el autoritarismo.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo el discurso de odio circula hoy en las redes sociales y dialogamos sobre cómo la crisis alemana de los años treinta permitió que Hitler llegara al poder prometiendo grandeza nacional. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el NAZISMO y el inicio de la guerra: el rechazo al Tratado de Versalles, la ideología de la raza aria, el Holocausto, el Anschluss y la Blitzkrieg sobre Polonia y Francia, para comprender la catástrofe. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo de 1933 a 1941 y un mapa de la expansión territorial alemana en Europa, que exponemos al curso con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del nazismo y la guerra? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos rechazando el racismo y toda ideología que niegue la dignidad humana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Rechaza el racismo, el antisemitismo y el autoritarismo en todas sus formas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el ascenso del nazismo, el Holocausto y la expansión alemana en Europa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora líneas de tiempo y mapas de la expansión nazi entre 1933 y 1941.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del resentimiento de Versalles a la guerra relámpago.',
      'Analizamos el ascenso del nazismo y el inicio de la Segunda Guerra Mundial.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Segunda Guerra Mundial: desenlace y repercusiones mundiales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='La Segunda Guerra Mundial: desenlace y repercusiones mundiales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',1,
      'La Segunda Guerra Mundial: desenlace y repercusiones mundiales',
      'Estudia el ataque a Pearl Harbor, los puntos de quiebre del Eje, la contraofensiva aliada y las repercusiones políticas, económicas y geopolíticas de la guerra. Sirve para comprender el origen del orden mundial de posguerra y valorar la paz.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de imágenes de Hiroshima y de los desfiles de la victoria de 1945, y dialogamos sobre cómo el ataque japonés a Pearl Harbor convirtió el conflicto europeo en una guerra verdaderamente mundial. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el DESENLACE de la guerra: la guerra en Asia, Stalingrado y los puntos de quiebre del Eje, el desembarco aliado y las repercusiones políticas, económicas y geopolíticas, para comprender la posguerra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de los frentes del Pacífico y de Europa y un cuadro de las consecuencias de la guerra para el mundo, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del desenlace de la guerra? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la paz mundial como bien supremo de la humanidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la paz y rechaza el uso de armas de destrucción masiva contra los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el desenlace de la Segunda Guerra Mundial y sus repercusiones geopolíticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas de los frentes de guerra y cuadros de las consecuencias del conflicto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De Pearl Harbor a Hiroshima: la derrota del Eje y el nuevo orden.',
      'Analizamos el desenlace de la Segunda Guerra Mundial y sus consecuencias.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Guerra Fría: la bipolaridad entre capitalismo y socialismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='La Guerra Fría: la bipolaridad entre capitalismo y socialismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',1,
      'La Guerra Fría: la bipolaridad entre capitalismo y socialismo',
      'Aborda la división del mundo en dos bloques liderados por Estados Unidos y la URSS, la fundación de la OTAN y el COMECON y el rol vigilante de la ONU. Sirve para comprender cómo la bipolaridad influyó en la política y la economía de países como Bolivia.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo la Guerra Fría llegó a Bolivia con la presión de Estados Unidos sobre la Revolución Nacional, y dialogamos sobre qué significaba vivir en un mundo dividido en dos bloques enfrentados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GUERRA FRÍA: la bipolaridad entre capitalismo y socialismo, la fundación de la OTAN y el COMECON, la carrera armamentista y la vigilancia de la ONU, para comprender el mundo de posguerra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de los bloques capitalista y socialista y un cuadro comparativo de sus sistemas político-económicos, que exponemos en un mural del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la bipolaridad? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando el diálogo entre los pueblos frente a la lógica de la confrontación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el diálogo y la cooperación internacional frente a la confrontación de bloques.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la bipolaridad de la Guerra Fría y el rol de la OTAN, el COMECON y la ONU.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas de los bloques y cuadros comparativos de los sistemas enfrentados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un mundo partido en dos: el bloque capitalista y el socialista.',
      'Analizamos la bipolaridad de la Guerra Fría y sus organismos.',
      'integrada',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las revoluciones y guerras de la Guerra Fría: China, Vietnam y Cuba
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='Las revoluciones y guerras de la Guerra Fría: China, Vietnam y Cuba';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',1,
      'Las revoluciones y guerras de la Guerra Fría: China, Vietnam y Cuba',
      'Estudia la Revolución China comunista, las guerras de Indochina y Vietnam, la Revolución Cubana y la crisis de los misiles nucleares. Sirve para analizar cómo la confrontación de las superpotencias se libró en los pueblos de Asia y América Latina.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo la Revolución Cubana inspiró a las guerrillas latinoamericanas, incluida la del Che en Bolivia, y dialogamos sobre por qué las superpotencias pelearon sus guerras en territorios ajenos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los CONFLICTOS de la Guerra Fría: la Revolución China de Mao, las guerras de Indochina y Vietnam, la Revolución Cubana y la crisis de los misiles de 1962, para comprender la confrontación indirecta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de los conflictos de la Guerra Fría y una línea de tiempo de la crisis de los misiles, que presentamos al curso con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos conflictos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo el costo humano que pagaron los pueblos por la disputa de las potencias. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una postura crítica frente a las guerras impuestas a los pueblos por las potencias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las revoluciones y guerras de la Guerra Fría en China, Vietnam y Cuba.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas y líneas de tiempo de los conflictos de la Guerra Fría.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Guerras calientes en la Guerra Fría: de Saigón a La Habana.',
      'Analizamos los conflictos de la Guerra Fría en Asia y el Caribe.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Oriente Próximo en la Guerra Fría: Palestina, el petróleo y Afganistán
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='Oriente Próximo en la Guerra Fría: Palestina, el petróleo y Afganistán';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',1,
      'Oriente Próximo en la Guerra Fría: Palestina, el petróleo y Afganistán',
      'Aborda la cuestión Palestina, la crisis mundial del petróleo, los conflictos geopolíticos de Oriente y la invasión soviética de Afganistán. Sirve para comprender cómo el control de los recursos energéticos alimenta los conflictos internacionales.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo la subida del precio del petróleo afecta el costo de vida en Bolivia y dialogamos sobre por qué Oriente Próximo, rico en energía, se convirtió en escenario de guerras constantes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los CONFLICTOS DE ORIENTE: la cuestión Palestina, la crisis del petróleo de los años setenta, la invasión soviética de Afganistán y la resistencia muyahidín, para comprender la geopolítica energética. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de Oriente Próximo con sus recursos y conflictos, y un cuadro de causas y consecuencias de la crisis del petróleo, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos conflictos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando el uso soberano y responsable de los recursos de la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el aprovechamiento soberano de los recursos naturales al servicio de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la cuestión Palestina, la crisis del petróleo y la invasión de Afganistán.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas de recursos y conflictos de Oriente Próximo con sus causas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El oro negro y la guerra: los conflictos de Oriente Próximo.',
      'Analizamos la cuestión Palestina, el petróleo y la invasión de Afganistán.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El fin de la Guerra Fría: la Perestroika y la disolución de la URSS
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='El fin de la Guerra Fría: la Perestroika y la disolución de la URSS';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',1,
      'El fin de la Guerra Fría: la Perestroika y la disolución de la URSS',
      'Estudia la Perestroika y el Glasnost de Gorbachov, la caída del Muro de Berlín, la disolución de la URSS y el surgimiento de Rusia en el nuevo orden mundial. Sirve para comprender el paso del mundo bipolar al dominio unipolar de los años noventa.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de imágenes de la caída del Muro de Berlín en 1989 y dialogamos sobre cómo un imperio que parecía eterno se disolvió en pocos años y qué significó eso para América Latina y Bolivia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el FIN DE LA GUERRA FRÍA: la Perestroika y el Glasnost de Gorbachov, la política de distensión, la disolución de la URSS en 1991 y el nuevo orden unipolar, para comprender el mundo actual. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo de 1985 a 1991 y un esquema de las causas de la disolución soviética, que compartimos en plenaria con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del fin de la Guerra Fría? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo cómo el orden unipolar abrió paso a las reformas neoliberales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una mirada crítica frente al dominio unipolar y sus efectos en nuestros países.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la Perestroika, la disolución de la URSS y el surgimiento del nuevo orden mundial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora líneas de tiempo y esquemas de causas de la disolución soviética.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cae el Muro y se apaga la URSS: nace un orden unipolar.',
      'Analizamos la Perestroika, la disolución de la URSS y el nuevo orden mundial.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La descolonización de Asia y África: la India, Suez y Bandung
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='La descolonización de Asia y África: la India, Suez y Bandung';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',1,
      'La descolonización de Asia y África: la India, Suez y Bandung',
      'Aborda el debilitamiento de las potencias europeas, la independencia de la India, la emancipación africana, el nacionalismo árabe, el apartheid y la conferencia de Bandung. Sirve para valorar la lucha de los pueblos por su libre autodeterminación.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la lucha no violenta de Gandhi por la independencia de la India y dialogamos sobre cómo los pueblos de Asia y África, igual que los pueblos indígenas de Bolivia, resistieron siglos de dominación colonial. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la DESCOLONIZACIÓN: el debilitamiento de las potencias europeas, la independencia de la India, la crisis del Canal de Suez, el apartheid sudafricano y la conferencia de Bandung, para valorar la autodeterminación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de los nuevos Estados de Asia y África con sus fechas de independencia y una ficha de un líder descolonizador, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la descolonización? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la libre autodeterminación de los pueblos como derecho fundamental. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la lucha de los pueblos colonizados por su libertad y autodeterminación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los procesos de descolonización de Asia y África y la conferencia de Bandung.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas de los nuevos Estados independientes y fichas de sus líderes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los pueblos colonizados conquistan su independencia.',
      'Analizamos la descolonización de Asia y África tras la guerra.',
      'cultural',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La geopolítica, los recursos naturales y la diplomacia de los pueblos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='La geopolítica, los recursos naturales y la diplomacia de los pueblos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',1,
      'La geopolítica, los recursos naturales y la diplomacia de los pueblos',
      'Estudia la geopolítica como disciplina, el control de espacios geográficos para el acceso a recursos, la política de fronteras, la globalización y la diplomacia de los pueblos. Sirve para analizar la posición de Bolivia y sus recursos en el escenario mundial.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del interés mundial por el litio del salar de Uyuni y el gas boliviano, y dialogamos sobre por qué las potencias buscan controlar los territorios que guardan los recursos estratégicos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GEOPOLÍTICA: el Estado y el territorio, el control de espacios para el acceso a recursos, la política de fronteras, la globalización y la diplomacia de los pueblos, para pensar la soberanía boliviana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa conceptual de la geopolítica de Bolivia y propuestas geopolíticas desde nuestro departamento o comunidad, que presentamos en plenaria. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la geopolítica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la soberanía sobre nuestros recursos y la diplomacia de los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la soberanía nacional sobre los recursos naturales y la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los conceptos de la geopolítica y la diplomacia de los pueblos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales y propuestas geopolíticas desde su contexto local.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El poder sobre el territorio: Bolivia en el tablero geopolítico.',
      'Analizamos la geopolítica de los recursos y la diplomacia de los pueblos.',
      'integrada',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La insurrección popular de abril de 1952
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='La insurrección popular de abril de 1952';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',2,
      'La insurrección popular de abril de 1952',
      'Aborda el camino de la Guerra del Chaco a la Revolución Nacional, la sublevación popular del 9 al 11 de abril, el cogobierno de la COB y el MNR y el rol de las milicias obreras. Sirve para comprender la mayor transformación social de la Bolivia del siglo XX.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de testimonios y fotografías de los combates de abril de 1952 en La Paz, y dialogamos sobre cómo la derrota del Chaco y el fraude electoral de 1951 empujaron al pueblo a levantarse en armas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la REVOLUCIÓN NACIONAL: el tejido histórico previo desde la Guerra del Chaco, la sublevación popular del 9 al 11 de abril, el cogobierno COB-MNR y las milicias obreras, para comprender la insurrección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo de 1934 a 1952 y un relato ilustrado de los tres días de la insurrección, que exponemos en un mural de la unidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la insurrección de 1952? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la organización popular como motor de las transformaciones sociales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la organización y la lucha del pueblo boliviano por la justicia social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las causas y el desarrollo de la insurrección popular de abril de 1952.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora líneas de tiempo y relatos ilustrados de la Revolución Nacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres días de abril que cambiaron la historia de Bolivia.',
      'Analizamos la insurrección popular de la Revolución Nacional de 1952.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las conquistas de la Revolución Nacional: minas, tierra y educación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='Las conquistas de la Revolución Nacional: minas, tierra y educación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',2,
      'Las conquistas de la Revolución Nacional: minas, tierra y educación',
      'Estudia la nacionalización de las minas de los Barones del estaño, la reforma agraria de 1953, el voto universal y el Código de la Educación de 1955. Sirve para valorar las conquistas sociales que ampliaron los derechos del pueblo boliviano.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del principio de que la tierra debía pertenecer a quien la trabajaba y dialogamos sobre cómo vivían los mineros de Patiño y los campesinos sometidos a servidumbre antes de 1952. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las CONQUISTAS SOCIALES: la nacionalización de las minas y la COMIBOL en 1952, la reforma agraria de 1953, el voto universal y el Código de la Educación de 1955, para valorar sus alcances y límites. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de las cuatro conquistas de la revolución con sus logros y limitaciones, e investigamos su huella en nuestra comunidad, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estas conquistas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando el voto universal y la educación como derechos conquistados por el pueblo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora las conquistas sociales de 1952 como derechos ganados por la lucha popular.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la nacionalización de las minas, la reforma agraria, el voto universal y la reforma educativa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros de logros y limitaciones de las conquistas de la Revolución Nacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las minas al Estado, la tierra a quien la trabaja, la escuela para todos.',
      'Analizamos las conquistas sociales de la Revolución Nacional.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La reorientación de la Revolución Nacional y el capitalismo de Estado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='La reorientación de la Revolución Nacional y el capitalismo de Estado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',2,
      'La reorientación de la Revolución Nacional y el capitalismo de Estado',
      'Aborda la pugna entre la COB y el MNR, los efectos de la reforma agraria en el occidente y el oriente, el capitalismo de Estado, la inflación y el alejamiento del movimiento obrero. Sirve para analizar críticamente el rumbo que tomó la revolución.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del crecimiento agroindustrial de Santa Cruz, impulsado desde la reforma agraria, y dialogamos sobre por qué la alianza entre obreros y el MNR se fue quebrando en los años posteriores a 1952. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la REORIENTACIÓN de la revolución: la pugna entre la COB y el MNR, los efectos diferenciados de la reforma agraria, el capitalismo de Estado, la inflación y la estabilización, para comprender sus contradicciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo de la reforma agraria en el occidente y el oriente boliviano y un esquema de las tensiones entre la COB y el gobierno, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la reorientación? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo que las revoluciones también enfrentan contradicciones internas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una actitud crítica y reflexiva frente a las contradicciones de los procesos políticos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la pugna COB-MNR, el capitalismo de Estado y los efectos de la reforma agraria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos y esquemas de las tensiones de la Revolución Nacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La revolución cambia de rumbo: pugnas, inflación y nuevo oriente.',
      'Analizamos la reorientación de la Revolución Nacional y sus tensiones.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las dictaduras militares y la Operación Cóndor en América Latina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='Las dictaduras militares y la Operación Cóndor en América Latina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',2,
      'Las dictaduras militares y la Operación Cóndor en América Latina',
      'Estudia el impacto de la Guerra Fría en América Latina, las guerrillas, el ciclo de dictaduras militares en Bolivia y la región y la Operación Cóndor. Sirve para conocer la violencia de Estado y afirmar el compromiso con la democracia y los derechos humanos.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de testimonios de detenidos y exiliados durante la dictadura de Banzer, y dialogamos sobre cómo la Guerra Fría convirtió a América Latina en escenario de golpes de Estado coordinados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las DICTADURAS MILITARES: el impacto de la Guerra Fría en la región, las guerrillas, las etapas del ciclo dictatorial boliviano y la Operación Cóndor, para comprender la violencia de Estado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo de los gobiernos militares bolivianos de 1964 a 1982 y un mapa de la Operación Cóndor en el Cono Sur, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las dictaduras? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos afirmando el compromiso con la memoria, la democracia y los derechos humanos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Rechaza la violencia de Estado y valora la memoria de las víctimas de las dictaduras.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el ciclo de dictaduras militares en Bolivia y la Operación Cóndor.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora líneas de tiempo de los gobiernos militares y mapas de la represión regional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Botas en el poder: el ciclo de dictaduras y la Operación Cóndor.',
      'Analizamos las dictaduras militares en Bolivia y América Latina.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La resistencia popular y la recuperación de la democracia en 1982
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='La resistencia popular y la recuperación de la democracia en 1982';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',2,
      'La resistencia popular y la recuperación de la democracia en 1982',
      'Aborda la lucha pacífica por la democracia, la resistencia a las dictaduras encarnada en Marcelo Quiroga Santa Cruz, la narco-dictadura de García Meza y el retorno democrático de octubre de 1982. Sirve para valorar la democracia como conquista del pueblo.',
      1, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la huelga de hambre de las mujeres mineras que dobló a la dictadura de Banzer en 1978, y dialogamos sobre el coraje de figuras como Marcelo Quiroga Santa Cruz frente al autoritarismo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la RECUPERACIÓN DEMOCRÁTICA: la lucha pacífica por la democracia, la resistencia de Marcelo Quiroga Santa Cruz, la narco-dictadura de García Meza y el retorno de octubre de 1982, para valorar la conquista. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos fichas biográficas de las y los resistentes a las dictaduras y una línea de tiempo de 1977 a 1982, que exponemos en un mural por la memoria democrática. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la resistencia? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando el protagonismo de las mujeres y del pueblo en la reconquista de la democracia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el protagonismo de las mujeres y de los sectores populares en la lucha democrática.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la resistencia a las dictaduras y el proceso de recuperación de la democracia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora fichas biográficas y líneas de tiempo de la resistencia democrática.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Huelgas, mártires y urnas: el pueblo reconquista la democracia.',
      'Analizamos la resistencia a las dictaduras y la recuperación democrática.',
      'cultural',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La UDP, la crisis económica y la hiperinflación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='La UDP, la crisis económica y la hiperinflación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',2,
      'La UDP, la crisis económica y la hiperinflación',
      'Estudia la crisis económica heredada de las dictaduras, el gobierno de la UDP, la hiperinflación que pulverizó el valor del peso boliviano y la desdolarización. Sirve para comprender los efectos de las crisis económicas en la vida cotidiana de las familias.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de relatos de abuelas y abuelos sobre los años en que los precios subían cada día y el dinero se cargaba en bolsas, y dialogamos sobre cómo la hiperinflación golpeó a las familias bolivianas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la HIPERINFLACIÓN: la crisis heredada de las dictaduras, la deuda externa, el gobierno de la UDP, la desdolarización y la pérdida del poder adquisitivo, para comprender las crisis económicas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un esquema de causas y efectos de la hiperinflación y entrevistamos a personas mayores que la vivieron, sistematizando sus testimonios para el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la hiperinflación? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la estabilidad económica y la memoria de quienes vivieron la crisis. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la estabilidad económica como condición para el bienestar de las familias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las causas y consecuencias de la crisis económica y la hiperinflación de la UDP.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora esquemas de causa y efecto y sistematiza testimonios sobre la hiperinflación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando el dinero perdía valor cada día: la hiperinflación de la UDP.',
      'Analizamos la crisis económica y la hiperinflación de los años ochenta.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El Decreto Supremo 21060: neoliberalismo, relocalización y capitalización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='El Decreto Supremo 21060: neoliberalismo, relocalización y capitalización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',2,
      'El Decreto Supremo 21060: neoliberalismo, relocalización y capitalización',
      'Aborda el D.S. 21060 de 1985, la relocalización minera y la Marcha por la Vida, la democracia pactada, la capitalización de las empresas estatales y la Ley de Participación Popular. Sirve para analizar críticamente el modelo neoliberal aplicado en Bolivia.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la Marcha por la Vida de los mineros relocalizados en 1986 y dialogamos sobre qué significó para miles de familias el cierre de las minas estatales tras el D.S. 21060. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el NEOLIBERALISMO boliviano: el D.S. 21060 de 1985, la relocalización, la democracia pactada, la capitalización de las empresas públicas y la Ley de Participación Popular, para evaluar sus efectos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de las reformas neoliberales con sus defensores y afectados, e investigamos qué empresas fueron capitalizadas, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del neoliberalismo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos evaluando críticamente quiénes ganaron y quiénes perdieron con estas reformas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una postura crítica frente a las políticas que precarizan el trabajo y los derechos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el D.S. 21060, la relocalización, la democracia pactada y la capitalización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros de las reformas neoliberales y de sus efectos sociales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El Estado se achica: dos décadas de neoliberalismo en Bolivia.',
      'Analizamos el D.S. 21060 y las reformas neoliberales en Bolivia.',
      'investigativa',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las guerras del Agua y del Gas: la crisis del modelo neoliberal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='Las guerras del Agua y del Gas: la crisis del modelo neoliberal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',2,
      'Las guerras del Agua y del Gas: la crisis del modelo neoliberal',
      'Estudia la Marcha por el Territorio y la Dignidad, la Guerra del Agua de 2000 en Cochabamba, Febrero Negro y la Guerra del Gas de octubre de 2003. Sirve para comprender cómo la defensa de los recursos naturales abrió paso a un nuevo ciclo político.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la consigna cochabambina de que el agua no se vende y dialogamos sobre por qué la privatización del agua en 2000 y la exportación del gas en 2003 levantaron al pueblo boliviano. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la CRISIS DEL NEOLIBERALISMO: la Marcha por el Territorio y la Dignidad, la Guerra del Agua de 2000, Febrero Negro y la Guerra del Gas de 2003, para comprender la defensa de los recursos comunes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo de los conflictos de 1990 a 2003 y un periódico mural con testimonios e imágenes de las jornadas de octubre, que presentamos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estas guerras sociales? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando el agua y el gas como bienes comunes de la Madre Tierra y del pueblo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora los recursos naturales como bienes comunes que deben servir al pueblo boliviano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las causas y consecuencias de las guerras del Agua y del Gas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora líneas de tiempo y periódicos murales sobre los conflictos sociales de 2000 a 2003.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El agua y el gas no se venden: el pueblo derrota al modelo.',
      'Analizamos las guerras del Agua y del Gas y la caída del neoliberalismo.',
      'investigativa',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La nacionalización de los hidrocarburos y el nuevo modelo económico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='La nacionalización de los hidrocarburos y el nuevo modelo económico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',3,
      'La nacionalización de los hidrocarburos y el nuevo modelo económico',
      'Aborda la nacionalización de los hidrocarburos de 2006, el Modelo Económico Sociocomunitario Productivo, la expansión de la inversión pública, la reducción de la pobreza y el proyecto de industrialización. Sirve para analizar la economía boliviana del siglo XXI.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de obras financiadas con la renta del gas en nuestra comunidad, como escuelas, canchas o el bono Juancito Pinto, y dialogamos sobre qué cambió con la nacionalización del 1 de mayo de 2006. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el NUEVO MODELO ECONÓMICO: la nacionalización de los hidrocarburos, el Modelo Económico Sociocomunitario Productivo, la redistribución de ingresos, la reducción de la pobreza y las plantas de industrialización. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un esquema del modelo económico con sus sectores generadores de ingresos y un cuadro de los proyectos de industrialización del país, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del nuevo modelo económico? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos evaluando los logros y desafíos de la economía boliviana actual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el aprovechamiento soberano de los recursos en beneficio del pueblo boliviano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la nacionalización de los hidrocarburos y el Modelo Económico Sociocomunitario Productivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora esquemas del modelo económico y cuadros de los proyectos de industrialización.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los hidrocarburos vuelven al Estado y financian el desarrollo.',
      'Analizamos la nacionalización de 2006 y el nuevo modelo económico.',
      'productiva',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Bolivia en la integración latinoamericana: CAN, ALBA, CELAC y MERCOSUR
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='Bolivia en la integración latinoamericana: CAN, ALBA, CELAC y MERCOSUR';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',3,
      'Bolivia en la integración latinoamericana: CAN, ALBA, CELAC y MERCOSUR',
      'Estudia la teoría de la integración, del área de libre comercio al mercado común, y la participación boliviana en la CAN, el ALBA, la CELAC y el MERCOSUR. Sirve para comprender los beneficios y desafíos de la integración regional para el país.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de los productos de países vecinos que llegan a nuestros mercados y dialogamos sobre las ventajas que tiene Bolivia, situada en el corazón de Sudamérica, para integrarse con sus vecinos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la INTEGRACIÓN REGIONAL: el área de libre comercio, la unión aduanera y el mercado común, la CAN, el ALBA, la CELAC y el ingreso de Bolivia al MERCOSUR, para comprender sus alcances. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de los organismos de integración con sus países miembros y un cuadro de los beneficios y desafíos para Bolivia, que presentamos con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la integración? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la hermandad latinoamericana y la diplomacia de los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la integración solidaria entre los pueblos de América Latina y el Caribe.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la teoría de la integración y los organismos regionales en los que participa Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas de los bloques de integración y cuadros de beneficios para el país.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vecinos, socios y hermanos: Bolivia en el corazón de Sudamérica.',
      'Analizamos los procesos de integración latinoamericana y el rol de Bolivia.',
      'integrada',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las identidades bolivianas: diversidad, intraculturalidad e interculturalidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='Las identidades bolivianas: diversidad, intraculturalidad e interculturalidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',3,
      'Las identidades bolivianas: diversidad, intraculturalidad e interculturalidad',
      'Aborda la diversidad y pluralidad de Bolivia, la construcción de la identidad en los ámbitos urbano, rural y comunitario, la intraculturalidad y la interculturalidad y la revalorización de los saberes ancestrales. Sirve para fortalecer la identidad propia y el respeto a las demás.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de nuestras propias raíces familiares, con sus lenguas, danzas y comidas (como el aymara, el quechua o el guaraní), y dialogamos sobre cómo se construye la identidad en la ciudad, el campo y la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la IDENTIDAD CULTURAL: la diversidad y pluralidad boliviana, la intraculturalidad y la interculturalidad, los saberes ancestrales y la globalización como riesgo, para fortalecer la identidad plurinacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un árbol de identidades del curso y una exposición de expresiones culturales de nuestra región, que compartimos en una feria intercultural de la unidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las identidades bolivianas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando nuestra identidad y el respeto a la diversidad de los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora su identidad cultural y respeta la diversidad de los pueblos de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los conceptos de intraculturalidad, interculturalidad e identidad cultural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora árboles de identidad y exposiciones de las expresiones culturales de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchos rostros, una plurinación: las identidades que nos habitan.',
      'Analizamos la diversidad cultural y las identidades bolivianas.',
      'cultural',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El racismo y la discriminación en Bolivia: la Ley 045
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='El racismo y la discriminación en Bolivia: la Ley 045';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',3,
      'El racismo y la discriminación en Bolivia: la Ley 045',
      'Estudia el problema de la discriminación en Bolivia, la cultura de la tolerancia y la inclusión social y la Ley 045 Contra el Racismo y toda forma de Discriminación. Sirve para reconocer y desmontar las prácticas racistas y discriminatorias en la vida cotidiana.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de situaciones de discriminación que hemos visto o vivido (por origen, lengua, vestimenta o color de piel) y dialogamos sobre las huellas coloniales del racismo en la sociedad boliviana. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la LEY 045 y la DISCRIMINACIÓN: los tipos de discriminación en Bolivia, la cultura de la tolerancia y la inclusión social, las conductas sancionadas y las instancias de denuncia, para desmontar el racismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos afiches y sociodramas contra el racismo y la discriminación, basados en la Ley 045, que presentamos en los espacios comunes de la unidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí sobre el racismo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprometiéndonos a denunciar y erradicar toda forma de discriminación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Rechaza el racismo y la discriminación y promueve la inclusión en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el problema de la discriminación en Bolivia y los alcances de la Ley 045.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora afiches y sociodramas de prevención del racismo y la discriminación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ni racismo ni discriminación: construimos una Bolivia inclusiva.',
      'Analizamos el racismo y la discriminación y los alcances de la Ley 045.',
      'integrada',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La despatriarcalización y la equidad de género en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='La despatriarcalización y la equidad de género en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',3,
      'La despatriarcalización y la equidad de género en Bolivia',
      'Aborda el patriarcado como estructura social jerárquica, la despatriarcalización como proceso cultural y político y el Decreto Supremo 4650 por una vida libre de violencia contra las mujeres. Sirve para promover relaciones de equidad y complementariedad.',
      1, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la poesía Nacer hombre de Adela Zamudio y dialogamos sobre qué actitudes patriarcales siguen presentes hoy en la familia, la escuela y las instituciones públicas de Bolivia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la DESPATRIARCALIZACIÓN: el patriarcado como estructura de dominación, la paridad de género, la discriminación positiva y el Decreto Supremo 4650 de 2022, para construir relaciones de equidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos representaciones artísticas, como pinturas, cuentos, poemas o canciones, sobre la despatriarcalización, que presentamos en un festival cultural del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la despatriarcalización? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprometiéndonos con una vida libre de violencia contra las mujeres. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Promueve la equidad de género y rechaza toda forma de violencia contra las mujeres.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los conceptos de patriarcado y despatriarcalización y el Decreto Supremo 4650.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora expresiones artísticas que promueven la despatriarcalización y la equidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De Adela Zamudio al presente: desmontar el patriarcado.',
      'Analizamos la despatriarcalización y la equidad de género en Bolivia.',
      'creativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La juventud boliviana: derechos, deberes y participación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='La juventud boliviana: derechos, deberes y participación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',3,
      'La juventud boliviana: derechos, deberes y participación',
      'Estudia la Ley 342 de la Juventud, que reconoce como jóvenes a las personas de 16 a 28 años, sus derechos civiles, sociales y políticos, sus deberes y la protección del trabajo adolescente en la Ley 548. Sirve para ejercer una ciudadanía juvenil activa y protagónica.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del poema de Benedetti sobre lo que les queda a los jóvenes y dialogamos sobre los desafíos que enfrentamos hoy (falta de oportunidades, violencia, discriminación) y nuestro poder de transformación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la LEY 342 de la Juventud: la etapa juvenil de 16 a 28 años, los derechos civiles, sociales y políticos, los deberes, el Consejo Plurinacional de la Juventud y la protección del trabajo adolescente en la Ley 548. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos nuestra autobiografía en línea de tiempo y un collage de participaciones positivas de la juventud, proyectando cómo seremos el año 2035, que compartimos en plenaria. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de mis derechos como joven? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos asumiéndonos como protagonistas de la transformación social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume con responsabilidad su rol protagónico como joven en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los derechos y deberes de la juventud establecidos en la Ley 342.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora autobiografías, collages y proyecciones de su proyecto de vida juvenil.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ser joven en Bolivia: derechos que ejercemos, futuro que construimos.',
      'Analizamos los derechos y deberes de la juventud boliviana.',
      'creativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La trata y el tráfico de personas: la Ley 263 y la prevención comunitaria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='La trata y el tráfico de personas: la Ley 263 y la prevención comunitaria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',3,
      'La trata y el tráfico de personas: la Ley 263 y la prevención comunitaria',
      'Aborda la trata de personas y el tráfico de migrantes, sus fines y formas de captación, los riesgos del cibercrimen y las medidas de prevención de la Ley 263. Sirve para protegerse y proteger a la comunidad frente a estos delitos contra la humanidad.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de casos de falsas ofertas de trabajo y contactos engañosos en redes sociales, y dialogamos sobre cómo los tratantes captan a sus víctimas y qué precauciones debemos tomar en internet. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la TRATA Y TRÁFICO de personas: sus diferencias y similitudes, los fines de explotación, las formas de captación, el cibercrimen y las protecciones de la Ley 263, para prevenir estos delitos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en equipos un decálogo de prevención contra la trata y el tráfico de personas y lo presentamos en un mural de la unidad educativa junto a los teléfonos de emergencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la trata y el tráfico? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos asumiendo la prevención como tarea de toda la comunidad educativa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una actitud responsable de autocuidado y protección comunitaria frente a la trata.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las diferencias entre trata y tráfico de personas y las protecciones de la Ley 263.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora decálogos y murales de prevención contra la trata y tráfico de personas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ninguna persona es mercancía: prevenimos la trata y el tráfico.',
      'Analizamos la trata y tráfico de personas y su prevención comunitaria.',
      'integrada',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El sistema monetario boliviano y el Banco Central de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='El sistema monetario boliviano y el Banco Central de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','6°',3,
      'El sistema monetario boliviano y el Banco Central de Bolivia',
      'Estudia la historia del dinero, la bolivianización, los instrumentos electrónicos de pago, la inflación y las funciones del Banco Central de Bolivia con sus políticas monetaria y cambiaria. Sirve para comprender el valor del dinero y ejercer una ciudadanía económica informada.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de preguntas cotidianas (¿cuántos panes compra hoy un boliviano?, ¿por qué usamos pagos con QR?) y jugamos a una feria simulada para experimentar cómo suben los precios cuando circula demasiado dinero. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el SISTEMA MONETARIO: la historia del dinero, la bolivianización, los instrumentos electrónicos de pago, la inflación y las funciones del BCB con sus políticas monetaria y cambiaria, para entender la economía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una infografía de las funciones del Banco Central de Bolivia y una línea de tiempo de la moneda boliviana, del trueque al pago digital, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del dinero y el BCB? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la estabilidad de precios y el uso responsable de nuestro dinero. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el uso responsable del dinero y la estabilidad económica del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la bolivianización, la inflación y las funciones del Banco Central de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora infografías del BCB y líneas de tiempo de la historia del dinero en Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del trueque al pago con QR: el dinero y el BCB en nuestra vida.',
      'Analizamos el sistema monetario boliviano y las funciones del BCB.',
      'ludica',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

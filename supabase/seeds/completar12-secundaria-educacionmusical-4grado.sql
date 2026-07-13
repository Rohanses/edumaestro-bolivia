-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Educación Musical · 4° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Educación Musical, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Música y danza de Latinoamérica: Bolivia, Peru y Ecuador
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=1
      AND titulo='Música y danza de Latinoamérica: Bolivia, Peru y Ecuador';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',1,
      'Música y danza de Latinoamérica: Bolivia, Peru y Ecuador',
      'Música y danza de Latinoamérica: Bolivia (huayño, cumbia, cueca), Peru (marinera, huayño, harawi) y Ecuador (sanjuanito, pasillo), con sus instrumentos, ritmos y caracteristicas culturales.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos que danzas de Latinoamérica conocemos (marinera, sanjuanito, huayño) y describimos sus movimientos, anotando en el cuaderno con ejemplos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA LATINOAMERICANA: Bolivia (huayno, cumbia, cueca), Peru (marinera, harawi), Ecuador (sanjuanito, pasillo), instrumentos, para valorar la diversidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un triptico sobre el Carnaval de Oruro con su importancia cultural, la Diablada y el reconocimiento UNESCO, socializando con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la música latinoaméricana? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la música latinoaméricana como patrimonio cultural compartido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la música y danza latinoaméricana como patrimonio cultural compartido.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la música y danza de Bolivia, Peru y Ecuador con sus instrumentos y ritmos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora trípticos informativos sobre festividades culturales como el Carnaval de Oruro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ritmos de Latinoamérica: Bolivia, Peru y Ecuador.',
      'Analizamos la música y danza de Bolivia, Peru y Ecuador.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Música y danza de Brasil, Paraguay y Argentina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=1
      AND titulo='Música y danza de Brasil, Paraguay y Argentina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',1,
      'Música y danza de Brasil, Paraguay y Argentina',
      'Música y danza de Brasil (samba, batuque), Paraguay (danza de la botella) y Argentina (tango), con sus orígenes africanos y europeos, instrumentos y reconocimiento como patrimonio de la humanidad.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos un fragmento de samba o tango e identificamos que instrumentos suenan y que ritmo tiene, anotando en el cuaderno nuestras observaciones con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA DEL SUR: Brasil (samba, batuque), Paraguay (danza botella), Argentina (tango, UNESCO), instrumentos y orígenes, para valorar la diversidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un mapa conceptual de la música de Latinoamérica con generos, instrumentos y países de origen, socializando en clase con participación ordenada y analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la música del sur? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la diversidad musical de Latinoamérica como riqueza cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la diversidad musical de Latinoamérica como riqueza cultural del continente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la música y danza de Brasil, Paraguay y Argentina con sus orígenes y caracteristicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora mapas conceptuales de la música latinoaméricana con generos e instrumentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del samba al tango: música de Brasil, Paraguay y Argentina.',
      'Analizamos la música y danza de Brasil, Paraguay y Argentina.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Revalorización de la música como elemento descolonizador
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=1
      AND titulo='Revalorización de la música como elemento descolonizador';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',1,
      'Revalorización de la música como elemento descolonizador',
      'Revalorización de la música como elemento descolonizador: reproducción de identidad, rescate de saberes ancestrales, eliminación de exclusión y discriminación, y danzas (Diablada, Chovena, Salay, Morenada, Tinku).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos y elegimos una expresión musical del Abya Yala y presentamos una breve coreografía con compañeros, anotando en el cuaderno que danza elegimos y por que. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA DESCOLONIZADORA: identidad, saberes ancestrales, exclusión, danzas (Diablada, Chovena, Salay, Morenada, Tinku), para revalorar nuestra cultura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos esbozamos un mapa conceptual sobre las danzas de las distintas regiones de Bolivia y lo presentamos en clase con participación creativa y respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la música descolonizadora? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la música como herramienta de revalorización cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la música como herramienta de revalorización cultural y descolonización.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la música como elemento descolonizador y las danzas representativas de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora mapas conceptuales sobre danzas bolivianas organizadas por región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Música que descoloniza: identidad y resistencia cultural.',
      'Analizamos la música como elemento descolonizador y las danzas bolivianas.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Técnica de interpretación vocal: reproducción, impostación y proyección
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=1
      AND titulo='Técnica de interpretación vocal: reproducción, impostación y proyección';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',1,
      'Técnica de interpretación vocal: reproducción, impostación y proyección',
      'Técnica vocal: reproducción de la voz (laringe, cuerdas vocales, pulmones), impostación (disposición precisa de organos), proyección (fuerza y dirección del sonido), y la importancia de la técnica vocal.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos sobre Luzmila Carpio y registramos que canción recordamos de ella, anotando en el cuaderno nuestra opinion sobre su misión de defensa de la identidad aymara-quechua. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la TÉCNICA VOCAL: reproducción (laringe, cuerdas vocales), impostación, proyección, afinación, apoyo diafragmatico, para mejorar nuestro canto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos una guia practica de técnica vocal con ejercicios de respiración, impostación, proyección y cuidados, socializando con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la técnica vocal? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el cuidado de la voz como instrumento musical unico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el cuidado de la voz como instrumento musical unico que requiere practica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la reproducción, impostación y proyección de la voz y su importancia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora guías prácticas de técnica vocal con ejercicios y cuidados para las cuerdas vocales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestra voz como instrumento: reproducción, impostación y proyección.',
      'Analizamos la técnica de interpretación vocal con sus componentes.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Anatomia del aparato fonador y respiración diafragmatica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=1
      AND titulo='Anatomia del aparato fonador y respiración diafragmatica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',1,
      'Anatomia del aparato fonador y respiración diafragmatica',
      'Anatomia del aparato fonador (laringe, pulmones, boca, cavidad oral) y respiración diafragmatica (uso del diafragma, beneficios: reduce estres, mejora oxigenación, relaja musculos, favorece ritmo cardiaco).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos ejercicios de respiración diafragmatica (elevar el abdomen con objetos de 1 kg) y anotamos en el cuaderno como sentimos el movimiento del diafragma al inhalar y exhalar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el APARATO FONADOR: laringe, pulmones, boca, respiración diafragmatica (estres, oxigenación, relajación, ritmo cardiaco), para cantar mejor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos ejercicios de respiración con los pasos indicados, inhalando y exhalando cinco veces, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el aparato fonador? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la respiración diafragmatica como base del canto saludable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la respiración diafragmatica como base del canto saludable y la proyección vocal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la anatomia del aparato fonador y los beneficios de la respiración diafragmatica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica ejercicios de respiración diafragmatica con los pasos descritos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cuerpo que canta: anatomia fonadora y respiración.',
      'Analizamos la anatomia del aparato fonador y la respiración diafragmatica.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Estructura de la escala mayor: grados, tono y semitono
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=1
      AND titulo='Estructura de la escala mayor: grados, tono y semitono';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',1,
      'Estructura de la escala mayor: grados, tono y semitono',
      'Estructura de la escala mayor con tonalidad de Do (Do Re Mi Fa Sol La Si Do), formula (T T S T T T S), escala menor (T S T T S T T), grados musicales, acordes, tono (T) y semitono (st).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Dibujamos la estructura de una escala mayor en el cuaderno con sus tonos y semitonos, y graficamos las notas Do Re Mi Fa Sol La Si Do con sus grados en numeros romanos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la ESCALA MAYOR: Do Re Mi Fa Sol La Si Do, formula (T T S T T T S), escala menor (T S T T S T T), grados (I a VIII), acordes, tono, semitono, para construir escalas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos dibujamos las doce escalas mayores o menores e investigamos sobre escalas musicales para fortalecer nuestro conocimiento, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la escala mayor? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la escala mayor como base de la música occidental. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la escala mayor como base de la música occidental y la construcción melódica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la estructura de la escala mayor, la escala menor, los grados y los acordes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Dibuja las doce escalas mayores o menores e investiga sobre su estructura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La escala mayor: grados, tonos y semitonos.',
      'Analizamos la estructura de la escala mayor con sus grados y intervalos.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Escalas diatónica y cromatica: diferencias y practica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=1
      AND titulo='Escalas diatónica y cromatica: diferencias y practica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',1,
      'Escalas diatónica y cromatica: diferencias y practica',
      'Escalas diatónicas (sin alteraciones, escala blanca) y cromaticas (con sostenidos o bemoles, doce notas), diferencias entre ambas, y practica con instrumentos musicales de preferencia.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Practicamos las escalas musicales con un instrumento de nuestra preferencia y anotamos en el cuaderno que diferencias notamos entre la escala diatónica y la cromatica. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las ESCALAS: diatónica (sin alteraciones), cromatica (doce notas con sostenidos o bemoles), practica instrumental, para leer partituras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos escalas con instrumentos y traslación de grados (tónica, dominante, sensible), socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las escalas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las escalas como base del aprendizaje instrumental. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las escalas diatónica y cromatica como base del aprendizaje instrumental.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las escalas diatónica y cromatica y sus diferencias prácticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica escalas con instrumentos y realiza la traslación de grados musicales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diatónica o cromatica: dos caminos para la escala.',
      'Analizamos las escalas diatónica y cromatica y practicamos con instrumentos.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Entonación de himnos y marchas patrioticas de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=1
      AND titulo='Entonación de himnos y marchas patrioticas de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',1,
      'Entonación de himnos y marchas patrioticas de Bolivia',
      'Entonación del Himno Nacional (reglas: quitarse gorra, cantar con fuerza, posición de firmes, quedarse inmovil), marchas bolivianas (Naval, La Patria, Colorados, Presidencial, Talacocha) y su historia.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Transcribimos el Himno Nacional de Bolivia con todas las estrofas y repasamos en idioma originario de nuestra región, anotando en el cuaderno con ejemplos de cada estrofa. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los HIMNOS Y MARCHAS: Himno Nacional (reglas, historia), marchas (Naval, La Patria, Colorados, Presidencial), para valorar el patriotismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos el compás del Himno Nacional con instrumentos de nuestra región y analizamos dos estrofas, socializando con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre himnos y marchas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el respeto a los himnos como expresión de patriotismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el respeto a los himnos y marchas como expresión de patriotismo y civismo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la entonación de himnos, marchas patrioticas y su historia en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica el compás del Himno Nacional con instrumentos autóctonos y analiza estrofas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantar con patriotismo: himnos y marchas de Bolivia.',
      'Analizamos la entonación de himnos y marchas patrioticas de Bolivia.',
      'cultural',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Signos de prolongación: ligadura, puntillo y calderon
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2
      AND titulo='Signos de prolongación: ligadura, puntillo y calderon';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',2,
      'Signos de prolongación: ligadura, puntillo y calderon',
      'Signos de prolongación musical: ligadura (une notas de misma entonación), puntillo (aumenta la mitad del valor), calderon (suspende el tiempo a voluntad), con ejemplos en el pentagrama.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Resolvemos ejercicios de enlace entre blancas y negras con ligadura, y nombramos los signos de prolongación en partituras, anotando en el cuaderno con ejemplos graficos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los SIGNOS DE PROLONGACIÓN: ligadura, puntillo (aumenta mitad), calderon (suspende el tiempo), tipos de calderon, para leer música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos resolvemos ejercicios de prolongación con ligaduras y puntillos en pentagramas, midiendo la duración con cronometro, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los signos de prolongación? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los signos de prolongación como recursos expresivos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los signos de prolongación como recursos expresivos de la lectura musical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la ligadura, el puntillo y el calderon como signos de prolongación musical.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Resuelve ejercicios de prolongación con ligaduras y puntillos en pentagramas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Alargar el sonido: ligadura, puntillo y calderon.',
      'Analizamos los signos de prolongación musical con ejemplos en pentagrama.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Compás compuesto 6/8, 9/8 y 12/8 con sincopa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2
      AND titulo='Compás compuesto 6/8, 9/8 y 12/8 con sincopa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',2,
      'Compás compuesto 6/8, 9/8 y 12/8 con sincopa',
      'Compás compuesto (subdivisión ternaria): 6/8 (dos tiempos), 9/8 (tres tiempos), 12/8 (cuatro tiempos), combinación de negras y corcheas con sincopa, y practica con palmeo y conteo.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Contamos los tiempos de compases de 6/8, 9/8 y 12/8 con palmeo en cada primer tiempo, y avanzamos realizando el conteo seguido del palmeo en cada compás. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el COMPAS COMPUESTO: 6/8 (dos tiempos), 9/8 (tres tiempos), 12/8 (cuatro tiempos), sincopa (rompe tiempos fuertes), para interpretar ritmos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos conteo y palmeo de compases compuestos con negras y corcheas, resolviendo ejercicios con ligaduras, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los compases compuestos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los compases compuestos como base de ritmos bolivianos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los compases compuestos como base de ritmos bolivianos como el taquirari.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los compases compuestos 6/8, 9/8, 12/8 y la sincopa con su practica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica conteo y palmeo de compases compuestos con figuras y ligaduras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Compases compuestos: 6/8, 9/8, 12/8 y sincopa.',
      'Analizamos los compases compuestos y la sincopa con practica rítmica.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Solfeo entonado en compases compuestos 6/8, 9/8 y 12/8
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2
      AND titulo='Solfeo entonado en compases compuestos 6/8, 9/8 y 12/8';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',2,
      'Solfeo entonado en compases compuestos 6/8, 9/8 y 12/8',
      'Solfeo entonado aplicado a compases compuestos 6/8, 9/8 y 12/8, con practica de clave de Sol, lectura de partituras y entonación de canciones en compás compuesto (Juan Enrique Jurado).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Entonamos la escala de Do con su respectivo tono y timbre en compás de 6/8, y repetimos las notas en figura de negra y corchea, anotando en el cuaderno la duración de cada figura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el SOLFEO EN COMPAS COMPUESTO: 6/8, 9/8, 12/8, clave de Sol, lectura de partituras, entonación de canciones (Juan Enrique Jurado), para interpretar con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos solfeamos una canción en compás compuesto con partitura, grabamos nuestra practica y la compartimos, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','Que aprendí sobre el solfeo compuesto? Como lo aprendí? Para que me sirve? Que dificultades tuve? Valoramos el solfeo como herramienta de interpretación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el solfeo como herramienta para interpretar música en compases compuestos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el solfeo entonado en compases compuestos 6/8, 9/8 y 12/8.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Solfea canciones en compás compuesto y graba prácticas para compartir.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Solfear en compás compuesto: 6/8, 9/8 y 12/8.',
      'Practicamos el solfeo entonado en compases compuestos con canciones.',
      'productiva',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Silabas rítmicas y practica de solfeo con clave de Sol
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2
      AND titulo='Silabas rítmicas y practica de solfeo con clave de Sol';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',2,
      'Silabas rítmicas y practica de solfeo con clave de Sol',
      'Silabas rítmicas como asociación de figuras y grupos rítmicos para facilitar la lectura musical, clave de Sol (posición de notas en pentagrama), y practica de solfeo con instrumentos de lectura.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Utilizamos silabas rítmicas para leer figuras y grupos rítmicos en partituras, y practicamos la clave de Sol identificando la posición de cada nota en el pentagrama. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las SILABAS RÍTMICAS: asociación de figuras, clave de Sol (segunda linea, violon, flauta, trompeta), para facilitar la lectura musical. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos la lectura de partituras con silabas rítmicas y clave de Sol, y resolvemos ejercicios de identificación de notas, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las silabas rítmicas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las silabas rítmicas como puente hacia la lectura musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las silabas rítmicas como puente hacia la lectura musical fluida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las silabas rítmicas y la clave de Sol con su posición en el pentagrama.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica la lectura de partituras con silabas rítmicas y clave de Sol.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Silabas que suenan: lectura rítmica y clave de Sol.',
      'Analizamos las silabas rítmicas y la clave de Sol para el solfeo.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Ritmos de Bolivia en compases compuestos: taquirari y chovena
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2
      AND titulo='Ritmos de Bolivia en compases compuestos: taquirari y chovena';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',2,
      'Ritmos de Bolivia en compases compuestos: taquirari y chovena',
      'Aplicación de compases compuestos en ritmos bolivianos: taquirari (2/4, ritmo del oriente), chovena (2/4, danza moxeña), con sus celulas rítmicas caracteristicas e instrumentos tipicos del oriente.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos un taquirari (Veracruz) y una chovena de nuestra región e identificamos el compás y los instrumentos, anotando en el cuaderno con ejemplos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los RITMOS DEL ORIENTE: taquirari (2/4), chovena (2/4, moxena), celulas rítmicas, instrumentos (guitarra, violin, tamboril), para valorar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos identificamos canciones de nuestro contexto en compases de 6/8, 9/8 y 12/8, y elaboramos un cuadro de ritmos bolivianos, socializando con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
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
    VALUES (v_cont_id,'Ritmos del oriente: taquirari y chovena en compás compuesto.',
      'Analizamos los ritmos del oriente boliviano aplicando compases compuestos.',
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
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2
      AND titulo='Música barroca de las Misiones Jesuiticas de Chiquitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',2,
      'Música barroca de las Misiones Jesuiticas de Chiquitos',
      'Música barroca de las Misiones Jesuiticas de Chiquitos: legado de los jesuitas, fusión de música barroca europea con expresiones indígenas, festivales de música de Chiquitos, y su valor patrimonial.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos un fragmento de música barroca de Chiquitos e identificamos que instrumentos suenan (violines, flautas), anotando en el cuaderno nuestras observaciones con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MÚSICA BARROCA DE CHIQUITOS: misiones jesuiticas, fusión europeo e indígena, festivales, valor patrimonial, para valorar nuestro legado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos la música barroca de Chiquitos y elaboramos un mapa mental del legado jesuitico en Bolivia, socializando en clase con participación respetuosa y analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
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
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2
      AND titulo='Origen del charango y su importancia en la música andina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',2,
      'Origen del charango y su importancia en la música andina',
      'Origen del charango como instrumento cordofono de Bolivia, su construcción (caparazon de quirquincho, madera), regiones donde se toca (Potosí, Oruro, La Paz), y su rol en la música andina.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos donde se encuentra el charango mas grande de Bolivia y registramos en el cuaderno que regiones lo tocan mas, con datos concretos y ejemplos de su construcción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el CHARANGO: cordofono, construcción (quirquincho, madera), regiones (Potosi, Oruro, La Paz), variantes, para valorar nuestro instrumento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos el origen del charango y elaboramos una infografía con su historia, construcción y regiones, socializando en clase con participación ordenada y orgullosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el charango? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el charango como símbolo de la música andina boliviana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el charango como símbolo de la música andina boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el origen, construcción y regiones del charango en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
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
-- T2 · Solfeo rezado y lectura musical con figuras y silencios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2
      AND titulo='Solfeo rezado y lectura musical con figuras y silencios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',2,
      'Solfeo rezado y lectura musical con figuras y silencios',
      'Solfeo rezado o hablado como lectura de notas sin entonar, practica con figuras musicales y silencios, y su importancia para familiarizarse con la lectura de partituras antes de cantar.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Leemos notas en el pentagrama sin entonarlas (solfeo rezado) e identificamos las figuras y silencios correspondientes, anotando en el cuaderno con ejemplos graficos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el SOLFEO REZADO: lectura sin entonar, figuras (redonda, blanca, negra, corchea), silencios, equivalencia, para familiarizarnos con partituras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos resolvemos ejercicios de lectura musical con figuras y silencios, y nombramos los signos de prolongación en partituras, socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el solfeo rezado? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el solfeo rezado como base de la lectura musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el solfeo rezado como base de la lectura musical antes de la entonación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el solfeo rezado, las figuras musicales y los silencios con su equivalencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Resuelve ejercicios de lectura musical con figuras, silencios y signos de prolongación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Leer antes de cantar: solfeo rezado y lectura musical.',
      'Practicamos el solfeo rezado y la lectura musical con figuras y silencios.',
      'investigativa',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ambiente musical: sonido de la naturaleza y música ambiental
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=3
      AND titulo='Ambiente musical: sonido de la naturaleza y música ambiental';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',3,
      'Ambiente musical: sonido de la naturaleza y música ambiental',
      'Sonido de la naturaleza (viento, agua, fauna), ambiente musical natural y su efecto en el bienestar, diferencia entre música ambiental natural y producida por instrumentos, y musicoterapia.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos tres sonidos naturales de nuestro entorno (viento, pajaros, agua) y registramos como nos sentimos al escucharlos, anotando ejemplos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el AMBIENTE MUSICAL: sonidos naturales (viento, agua, fauna), diferencia con instrumental, musicoterapia, bienestar, para valorar la naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos recreamos sonidos naturales con nuestra voz y objetos cotidianos, elegimos un ambiente y representamos sus sonidos, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el ambiente musical? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los sonidos naturales como fuente de bienestar y paz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los sonidos naturales como fuente de bienestar y conexión con la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el ambiente musical natural y su diferencia con la música instrumental.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Recrea sonidos naturales con voz y objetos cotidianos en armonía grupal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sonidos que sanan: ambiente musical y naturaleza.',
      'Analizamos el ambiente musical natural y su diferencia con la música instrumental.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Contaminación acustica y cuidados del aparato auditivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=3
      AND titulo='Contaminación acustica y cuidados del aparato auditivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',3,
      'Contaminación acustica y cuidados del aparato auditivo',
      'Contaminación acustica (exceso de ruidos molestos), decibelio o decibel (dB) como medida de intensidad, diferencia entre sonido musical y ruido, y cuidados del aparato auditivo para prevenir danos.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos una encuesta para identificar fuentes de ruido en nuestra comunidad y analizamos que tipo es mas molesto, anotando datos concretos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la CONTAMINACIÓN ACUSTICA: exceso de ruidos, decibelio (dB), sonido vs ruido, cuidados (reducir exposición, controlar volumen), para proteger el oido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos medimos el ruido con aplicaciones moviles, proponemos una campana para cuidar los oidos y creamos materiales informativos, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre la contaminación acustica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el cuidado del aparato auditivo como compromiso de salud. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el cuidado del aparato auditivo como compromiso de salud personal y comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la contaminación acustica, el decibelio y los cuidados del aparato auditivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Mide ruidos con aplicaciones y crea campañas informativas para cuidar los oidos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Proteger nuestros oidos: contaminación acustica y cuidados.',
      'Analizamos la contaminación acustica y los cuidados del aparato auditivo.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Interpretación de canciones con ostinatos rítmicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=3
      AND titulo='Interpretación de canciones con ostinatos rítmicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',3,
      'Interpretación de canciones con ostinatos rítmicos',
      'Ostinato rítmico como patron repetitivo que acompana una canción, figuras musicales con su duración, creación de un ostinato rítmico de acompañamiento a una melodía, y ensamble con objetos cotidianos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Analizamos las caracteristicas de una melodía y proponemos como acompanarla con objetos comunes (botellas, cajas, palos), anotando ejemplos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el OSTINATO RÍTMICO: patron repetitivo, figuras musicales, creación de acompanamiento, ensamble con objetos cotidianos, para enriquecer la música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos componemos una pieza en compás simple con corcheas y silencios inspirada en música boliviana, presentando su estructura, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los ostinatos rítmicos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los ostinatos como base de la música tradicional boliviana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los ostinatos rítmicos como base de la música tradicional y la creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el ostinato rítmico, las figuras musicales y su creación de acompañamiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Compone piezas musicales con ostinatos rítmicos y las presenta en grupo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Patrones que acompanan: ostinatos rítmicos en canciones.',
      'Creamos e interpretamos ostinatos rítmicos para acompañar canciones.',
      'creativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ensamble musical con articulaciones y matices o dinamicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=3
      AND titulo='Ensamble musical con articulaciones y matices o dinamicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',3,
      'Ensamble musical con articulaciones y matices o dinamicas',
      'Articulaciones musicales (staccato, legato, acento, tenuto, marcato), matices o dinamicas (pianissimo, piano, mezzoforte, forte), y ensamble de temas musicales con articulaciones y dinamicas.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos a que tipo de instrumentos pertenecen las imagenes (cuerda, viento, percusión) y escribimos su nombre, anotando ejemplos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las ARTICULACIONES Y MATICES: staccato, legato, acento, tenuto, marcato, dinamicas (pp, p, mf, f), para interpretar con expresión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos seleccionamos un tema musical, practicamos con partitura y ensamblamos coordinando melodías, socializando la interpretación con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las articulaciones y matices? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las articulaciones como expresión de la intención musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las articulaciones y matices como expresión de la intención musical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las articulaciones musicales, los matices o dinamicas y el ensamble.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Ensambla temas musicales con articulaciones y matices coordinando melodías.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Expresar con matices: articulaciones y dinamicas en el ensamble.',
      'Analizamos articulaciones y matices musicales para el ensamble.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Entonación de canones y conformación de coros a dos o tres voces
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=3
      AND titulo='Entonación de canones y conformación de coros a dos o tres voces';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',3,
      'Entonación de canones y conformación de coros a dos o tres voces',
      'Tesitura en la voz, canones como composición con melodía escalonada, canto coral, coros a dos voces (armonización por terceras paralelas) y coros a tres voces con mayor profundidad armónica.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos calentamiento vocal con arpegios y escalas, entonamos el himno del departamento y practicamos eco y resonancia, anotando como nos coordinamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los CANONES Y COROS: tesitura, canones, coros a dos voces (terceras paralelas), coros a tres voces (soprano, contralto, tenor, bajo), para armonizar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos canones propuestos por el profesor como inicio al coro a tres voces, y creamos la armonización de una canción a tres voces con aplicación de notación musical. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre canones y coros? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el canto coral como experiencia de cooperación y armonía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el canto coral como experiencia de cooperación, armonía y trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la tesitura, los canones y los coros a dos o tres voces con su armonización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica canones y crea armonizaciones de canciones a tres voces con notación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voces que se entrelazan: canones y coros a dos o tres voces.',
      'Formamos coros a dos o tres voces y practicamos canones.',
      'ludica',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Himnos y canciones patrioticas en lengua materna
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=3
      AND titulo='Himnos y canciones patrioticas en lengua materna';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',3,
      'Himnos y canciones patrioticas en lengua materna',
      'Cultura y lengua materna en Bolivia (36 naciones y pueblos), Himno del Estado Plurinacional en lengua materna (quechua, aymara, guaraní), y canciones patrioticas traducidas e interpretadas en lenguas originarias.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Entonamos el Himno Nacional y la canción patriotica «Viva mi Patria Bolivia» en nuestra lengua materna, reflexionando sobre las culturas de Bolivia y la diversidad linguistica. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la LENGUA MATERNA: 36 naciones, Himno en lengua materna (quechua, aymara, guarani), canciones patrioticas traducidas, para preservar la identidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos nos organizamos por voces, vocalizamos cuidando la pronunciación, practicamos la melodía individual y conjunta, y presentamos el himno en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre los himnos en lengua materna? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la lengua materna como expresión de identidad cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la lengua materna como expresión de identidad cultural y resistencia linguistica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la importancia de los himnos y canciones patrioticas en lengua materna.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Presenta himnos y canciones patrioticas entonados en lengua materna con pronunciación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantar en nuestra lengua: himnos y canciones en lengua materna.',
      'Practicamos himnos y canciones patrioticas en lengua materna.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Análisis de canciones latinoaméricanas con valores sociales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=3
      AND titulo='Análisis de canciones latinoaméricanas con valores sociales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',3,
      'Análisis de canciones latinoaméricanas con valores sociales',
      'Análisis de canciones latinoaméricanas (Latinoamérica de Calle 13, Luka de Suzanne Vega, Lo malo de ser bueno de Cuarteto de Nos) y su relación con valores éticos, morales y sociocomunitarios.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos Latinoamérica de Calle 13 e identificamos valores sobre identidad y resistencia, anotando frases que nos llamen la atención con reflexiones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las CANCIONES CON VALORES: Latinoamérica (identidad), Luka (protección infantil), Lo malo de ser bueno (ética), Ley 004, para reflexionar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos investigamos canciones sobre libertad, igualdad, equidad y justicia social, analizamos sus letras, socializando con participación crítica y respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre las canciones con valores? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la música como herramienta de transformación social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la música como herramienta de transformación social y promoción de valores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el contenido y los valores de canciones latinoaméricanas con mensaje social.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Investiga canciones con valores sociales y analiza sus letras en grupo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Canciones que transforman: valores en la música latinoaméricana.',
      'Analizamos canciones latinoaméricanas y los valores que transmiten.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Plan de actividad musical: componer y presentar una canción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=3
      AND titulo='Plan de actividad musical: componer y presentar una canción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','4°',3,
      'Plan de actividad musical: componer y presentar una canción',
      'Plan de actividad musical para componer una canción: titulo, objetivo, actividades (letra, melodía, ensamble, ensayo), tiempo, recursos (humanos, materiales, economicos), evaluación y presentación final.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Elegimos un titulo y un objetivo para nuestra canción (ej: Mi querida Bolivia) y registramos que queremos expresar, anotando en el cuaderno con detalles del plan y las actividades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el PLAN MUSICAL: titulo, objetivo, actividades (letra, melodía, ensamble, presentación), tiempo, recursos, evaluación, para componer canciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un plan musical completo para componer una canción con letra, melodía y ensamble, presentandolo en clase con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Qué aprendí sobre el plan musical? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la composición musical como expresión de creatividad y trabajo en equipo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la composición musical como expresión de creatividad y trabajo colaborativo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el plan de actividad musical con sus componentes, fases y recursos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora planes de actividad musical para componer y presentar canciones en grupo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Crear y presentar: plan de composición musical grupal.',
      'Elaboramos un plan completo para componer y presentar una canción.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

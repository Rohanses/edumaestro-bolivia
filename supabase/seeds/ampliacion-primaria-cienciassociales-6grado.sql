-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Sociales · 6° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los pueblos del Abya Yala y la invasión europea
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='Los pueblos del Abya Yala y la invasión europea';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','6°',1,
      'Los pueblos del Abya Yala y la invasión europea',
      'La organización política, social y convivencia de los pueblos del Abya Yala. Los principios de convivencia y las consecuencias de la invasión europea.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Nos preguntamos cómo vivían los pueblos de América antes de la llegada de los europeos: ¿estaban organizados?, ¿cómo convivían? Comparamos con lo que trajo la invasión. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos la ORGANIZACIÓN política y social de los pueblos del ABYA YALA (América) y sus PRINCIPIOS de convivencia (reciprocidad, comunidad), y las CONSECUENCIAS de la INVASIÓN EUROPEA sobre su vida, cultura y economía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos un cuadro comparativo: la vida de los pueblos antes y después de la invasión europea, con sus consecuencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los pueblos del Abya Yala? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora crítica y respetuosamente las culturas originarias de América.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende la organización del Abya Yala y el impacto de la invasión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Compara la vida de los pueblos antes y después de la invasión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'América antes de 1492.',
      'La organización de los pueblos del Abya Yala y el impacto de la invasión europea.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El rol de la Iglesia en la época colonial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1
      AND titulo='El rol de la Iglesia en la época colonial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','6°',1,
      'El rol de la Iglesia en la época colonial',
      'El rol de la Iglesia Católica en el proceso colonial. Los movimientos de resistencia de los pueblos originarios contra la exclusión y el sometimiento.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Observamos las iglesias coloniales de Bolivia: ¿por qué son tan grandes y antiguas? Conversamos qué papel tuvo la Iglesia en la Colonia y cómo resistieron los pueblos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos el ROL de la IGLESIA CATÓLICA en el proceso COLONIAL (evangelización, poder, cultura), y los MOVIMIENTOS DE RESISTENCIA de los pueblos originarios que mantuvieron sus creencias frente a la exclusión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos un análisis de dos miradas: el rol de la Iglesia y la resistencia de los pueblos, presentado en un cuadro con argumentos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el rol de la Iglesia colonial? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Analiza la historia con pensamiento crítico y respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el rol de la Iglesia y la resistencia en la Colonia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Analiza críticamente el proceso colonial y la resistencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Fe, poder y resistencia.',
      'El rol de la Iglesia en la Colonia y la resistencia de los pueblos originarios.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los Barones del Estaño y la Revolución de 1952
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='Los Barones del Estaño y la Revolución de 1952';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','6°',2,
      'Los Barones del Estaño y la Revolución de 1952',
      'Los Barones del Estaño y el saqueo de los minerales. La Revolución Nacional de 1952, sus conquistas (voto universal, reforma agraria) y los períodos dictatoriales.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Nos preguntamos quién se quedaba con la riqueza del estaño que salía de las minas. Leemos qué cambió con la Revolución de 1952 para los campesinos y las mujeres. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos a los BARONES DEL ESTAÑO y el SAQUEO de los minerales, y la REVOLUCIÓN NACIONAL DE 1952 con sus conquistas (VOTO UNIVERSAL, REFORMA AGRARIA, nacionalización de minas) y los períodos DICTATORIALES posteriores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos una línea de tiempo de la Revolución de 1952 con sus conquistas y un análisis de qué significó para el pueblo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la Revolución de 1952? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora las conquistas sociales del pueblo boliviano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el saqueo del estaño y las conquistas de 1952.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Ordena y explica los hechos de la Revolución de 1952.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El estaño, la revolución y la lucha.',
      'Los Barones del Estaño y las conquistas de la Revolución de 1952.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La prevención del bullying y la violencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2
      AND titulo='La prevención del bullying y la violencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','6°',2,
      'La prevención del bullying y la violencia',
      'Los mecanismos para prevenir el bullying en la escuela, la familia y la comunidad. Los tipos de violencia, sus causas y consecuencias, y la cultura de paz.',
      4, 4, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Conversamos con confianza: ¿qué es el bullying?, ¿lo hemos visto o vivido? Diferenciamos una broma de una agresión repetida, y hablamos de cómo nos hace sentir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos los TIPOS DE VIOLENCIA (física, verbal, psicológica, digital), sus CAUSAS y CONSECUENCIAS, y los MECANISMOS para PREVENIR el BULLYING en la escuela, la familia y la comunidad, construyendo una CULTURA DE PAZ. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos el protocolo antibullying del curso (qué hacer si ocurre, a quién acudir) y una campaña por el buen trato. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la prevención de la violencia? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Asume el buen trato y el rechazo a toda forma de violencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce los tipos de violencia y las formas de prevención.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Construye acuerdos y protocolos contra el bullying.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ni una forma de violencia.',
      'La prevención del bullying y los tipos de violencia, hacia una cultura de paz.',
      'integrada',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las formas de democracia en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='Las formas de democracia en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','6°',3,
      'Las formas de democracia en Bolivia',
      'El ejercicio de la democracia representativa, participativa y comunitaria en Bolivia. La concepción de la política como servicio al pueblo.',
      3, 4, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Comparamos cómo decidimos: a veces votamos por un representante, a veces decidimos todos en asamblea, a veces por consenso como en las comunidades. ¿Cuándo usamos cada forma? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos las formas de DEMOCRACIA en Bolivia: REPRESENTATIVA (elegimos autoridades), PARTICIPATIVA (decidimos directamente) y COMUNITARIA (por usos y costumbres), y la POLÍTICA como SERVICIO al pueblo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos representamos las tres formas de democracia con casos reales del país o la comunidad y decidimos un asunto del curso usando cada una. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las formas de democracia? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la democracia y la participación como servicio a todos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Distingue las formas de democracia y la política como servicio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Aplica las formas de democracia en decisiones del curso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas formas de decidir juntos.',
      'La democracia representativa, participativa y comunitaria y la política como servicio.',
      'investigativa',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El derecho al agua y el modelo económico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3
      AND titulo='El derecho al agua y el modelo económico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','6°',3,
      'El derecho al agua y el modelo económico',
      'El derecho universal al agua potable en el Estado Plurinacional. El modelo económico boliviano de redistribución y los pilares del desarrollo: Bolivia Digna y Soberana.',
      4, 4, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Nos preguntamos: ¿el agua debería ser un negocio o un derecho de todos? Conversamos qué debería hacer el país con la riqueza que produce: ¿para quién debe ser? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos el DERECHO UNIVERSAL al AGUA potable en el Estado Plurinacional, y el MODELO ECONÓMICO de REDISTRIBUCIÓN (que la riqueza llegue a todos) con los pilares de una BOLIVIA DIGNA y SOBERANA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos una propuesta de cómo garantizar el agua y repartir con justicia la riqueza en una comunidad, y la defendemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el derecho al agua y la economía? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Asume el agua como derecho y la justicia en la economía.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el derecho al agua y el modelo de redistribución.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Argumenta propuestas de justicia en el acceso al agua y la riqueza.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El agua y la riqueza para todos.',
      'El derecho al agua y el modelo económico de redistribución del país.',
      'investigativa',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

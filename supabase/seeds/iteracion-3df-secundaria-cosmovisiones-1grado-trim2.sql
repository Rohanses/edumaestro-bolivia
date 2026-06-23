-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3df — Secundaria · Cosmovisiones, Filosofía y Psicología · 1° · T2
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',2,1,
 'Desarrollamos una conciencia crítica frente a la violencia y la desigualdad mediante el estudio de los tipos de violencia con enfoque de género, la despatriarcalización y el desarrollo de la personalidad y las inteligencias, para promover una convivencia armónica y equitativa.',
 1, ARRAY['Educación en valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',2,1,
 'Analizamos críticamente los tipos de violencia con enfoque de género, los procesos de despatriarcalización y equidad y el desarrollo de la personalidad y las inteligencias múltiples, asumiendo actitudes de respeto e igualdad.',
 2, ARRAY['Educación en valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',2,
 'Tipos de violencia con enfoque de género',
 'Tipos de violencia con enfoque de género: violencia sicológica, física, sexual, económica y simbólica. El feminicidio: reconocimiento, prevención y rutas de protección.',
 1, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',2,
 'Despatriarcalización, equidad de género y convivencia armónica',
 'Despatriarcalización, equidad de género y convivencia armónica en el Estado Plurinacional de Bolivia. Relaciones de poder en las relaciones de género. Equidad de género e igualdad de oportunidades. Estereotipos que discriminan y perspectiva crítica de los roles impuestos.',
 2, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',2,
 'Fundamentos y desarrollo de la personalidad',
 'Fundamentos y desarrollo de la personalidad a partir de nuestra cultura. Análisis de la personalidad y sus teorías. Factores que influyen en su desarrollo: lo biológico, lo sicológico, el medio natural y social. La influencia del grupo etario en el desarrollo del yo social.',
 3, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',2,
 'Inteligencias múltiples',
 'Las inteligencias múltiples. ¿Qué es la inteligencia? Tipos de inteligencias y sus características y su aplicación en el aprendizaje y la vida.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "Reconozco y rechazo la violencia" ───────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=2 AND titulo='Tipos de violencia con enfoque de género';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','A partir de casos y noticias (con cuidado y respeto), los estudiantes identifican situaciones de violencia y conversan sobre cómo se manifiestan y a quiénes afectan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos los TIPOS de VIOLENCIA con ENFOQUE de GÉNERO: SICOLÓGICA, FÍSICA, SEXUAL, ECONÓMICA y SIMBÓLICA, y el FEMINICIDIO, sus señales y las rutas de protección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran una guía o afiche que identifica los tipos de violencia y las rutas de ayuda (instituciones, líneas de denuncia). (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cómo reconozco y rechazo la violencia? ¿A quién acudir? Valoramos una vida libre de violencia y el buen trato. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Rechaza toda forma de violencia y asume el buen trato y el respeto.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce los tipos de violencia con enfoque de género y el feminicidio.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora una guía que identifica los tipos de violencia y las rutas de protección.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Reconozco y rechazo la violencia','Los tipos de violencia con enfoque de género y las rutas de protección con una guía.','integrada',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Equidad de género y despatriarcalización" ───────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=2 AND titulo='Despatriarcalización, equidad de género y convivencia armónica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes identifican estereotipos y roles de género en publicidad, dichos y vida cotidiana, y debaten si son justos o impuestos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la DESPATRIARCALIZACIÓN, la EQUIDAD de GÉNERO y la igualdad de oportunidades, las relaciones de poder y los ESTEREOTIPOS, con una perspectiva crítica de los roles impuestos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes crean una campaña que cuestione un estereotipo de género y proponga relaciones más equitativas en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué roles me fueron impuestos? ¿Cómo construyo relaciones equitativas? Valoramos la equidad de género y la convivencia armónica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Promueve la equidad de género y cuestiona los estereotipos y roles impuestos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la despatriarcalización, la equidad de género y la perspectiva crítica de los roles.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Crea una campaña que cuestiona un estereotipo y promueve la equidad de género.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Equidad de género y despatriarcalización','La despatriarcalización y la equidad de género con una campaña contra los estereotipos.','integrada',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Cómo se forma mi personalidad" ──────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=2 AND titulo='Fundamentos y desarrollo de la personalidad';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes describen rasgos de su forma de ser y conversan sobre qué los influyó (familia, cultura, amistades, experiencias). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos los FUNDAMENTOS y el DESARROLLO de la PERSONALIDAD desde nuestra cultura: sus teorías y los FACTORES (lo biológico, lo sicológico, el medio natural y social) y la influencia del grupo etario en el yo social. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante elabora un mapa de los factores que influyeron en su personalidad y lo comparte en lo que desee. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué me hace ser quien soy? ¿Puedo seguir construyéndome? Valoramos el autoconocimiento y el desarrollo personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el autoconocimiento y asume su desarrollo personal con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las teorías y los factores que influyen en el desarrollo de la personalidad.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un mapa de los factores que influyeron en su personalidad.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Cómo se forma mi personalidad','Los fundamentos y factores del desarrollo de la personalidad con un mapa personal.','investigativa',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Mis múltiples inteligencias" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=2 AND titulo='Inteligencias múltiples';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes identifican en qué actividades se desenvuelven mejor (palabras, números, música, deporte, trato con otros) y descubren que hay distintas formas de ser inteligente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos qué es la INTELIGENCIA y las INTELIGENCIAS MÚLTIPLES (lingüística, lógico-matemática, espacial, musical, corporal, interpersonal, intrapersonal, naturalista) y sus características. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante elabora su perfil de inteligencias múltiples y propone cómo aprovecharlas en su estudio y su proyecto de vida. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cuáles son mis inteligencias más fuertes? ¿Cómo las uso? Valoramos la diversidad de capacidades de cada persona. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la diversidad de inteligencias y capacidades en sí mismo y en los demás.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la inteligencia y los tipos de inteligencias múltiples y sus características.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora su perfil de inteligencias múltiples y propone cómo aprovecharlas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Mis múltiples inteligencias','La inteligencia y las inteligencias múltiples con un perfil personal.','investigativa',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='1°' AND c.trimestre=2;

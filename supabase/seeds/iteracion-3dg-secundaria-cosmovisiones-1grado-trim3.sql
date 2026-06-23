-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dg — Secundaria · Cosmovisiones, Filosofía y Psicología · 1° · T3
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',3,1,
 'Desarrollamos la inteligencia emocional y las habilidades sociales mediante el conocimiento de las emociones, el autocontrol, la comunicación asertiva y la gestión de conflictos, para fortalecer las relaciones interpersonales y la convivencia armónica.',
 1, ARRAY['Educación en valores sociocomunitarios','Educación para la salud y la vida'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',3,1,
 'Aplicamos la inteligencia emocional, el autocontrol y las habilidades sociales (comunicación asertiva, empatía y escucha activa) en la gestión de emociones y la prevención de conflictos.',
 2, ARRAY['Educación en valores sociocomunitarios','Educación para la salud y la vida'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',3,
 'Inteligencia emocional: el cerebro y las emociones',
 'La inteligencia emocional. Fisiología del cerebro en relación con las emociones. Expresiones de pensamiento, sentimientos y emociones.',
 1, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',3,
 'Madurez y autocontrol emocional',
 'Madurez y equilibrio emocional para las relaciones interpersonales. Autocontrol y gestión de las emociones en la vida cotidiana.',
 2, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',3,
 'Desarrollo de habilidades sociales',
 'Desarrollo de habilidades sociales: comunicación asertiva, empatía y escucha activa.',
 3, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',3,
 'Gestión de emociones y prevención de conflictos',
 'Gestión y manejo de emociones para evitar conflictos. Manejo de la frustración y la rabia en la adolescencia para una convivencia armónica.',
 4, 6, 'Educación en valores sociocomunitarios', '');

-- ── SEQ 1 · C1 "El cerebro y mis emociones" ─────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=3 AND titulo='Inteligencia emocional: el cerebro y las emociones';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes recuerdan una situación que les generó una emoción fuerte y describen qué sintieron en el cuerpo y qué pensaron, notando la conexión entre cuerpo, mente y emoción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la INTELIGENCIA EMOCIONAL, la FISIOLOGÍA del CEREBRO en relación con las EMOCIONES y las EXPRESIONES de pensamiento, sentimientos y emociones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un "mapa de emociones" relacionando situaciones, reacciones del cuerpo y pensamientos, y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Reconozco lo que siento y por qué? Valoramos la inteligencia emocional para conocernos mejor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la inteligencia emocional como medio para conocerse y cuidarse.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la inteligencia emocional y la relación del cerebro con las emociones.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un mapa que relaciona situaciones, reacciones corporales y emociones.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'El cerebro y mis emociones','La inteligencia emocional y la fisiología de las emociones con un mapa de emociones.','investigativa',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Madurez y autocontrol" ──────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=3 AND titulo='Madurez y autocontrol emocional';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Ante situaciones que generan enojo o ansiedad, los estudiantes practican técnicas de autorregulación (respiración, pausa, reinterpretación) y comparten cómo se sintieron. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la MADUREZ y el EQUILIBRIO EMOCIONAL para las relaciones interpersonales y las estrategias de AUTOCONTROL y GESTIÓN de las EMOCIONES. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante arma su "caja de herramientas emocionales" con estrategias de autocontrol para distintas situaciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Controlo mis emociones o ellas me controlan? Valoramos el autocontrol como signo de madurez. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el autocontrol y el equilibrio emocional como parte de su madurez.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la madurez y el equilibrio emocional y las estrategias de autocontrol.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora y aplica estrategias de autocontrol y gestión de las emociones.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Madurez y autocontrol','La madurez emocional y el autocontrol con una caja de herramientas emocionales.','integrada',6,'basicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Habilidades sociales" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=3 AND titulo='Desarrollo de habilidades sociales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Mediante juegos de roles, los estudiantes practican decir lo que piensan con respeto (asertividad), ponerse en el lugar del otro (empatía) y escuchar sin interrumpir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos el DESARROLLO de HABILIDADES SOCIALES: la COMUNICACIÓN ASERTIVA, la EMPATÍA y la ESCUCHA ACTIVA, y su importancia en las relaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes preparan y representan una situación resuelta con habilidades sociales (en lugar de con agresión o evasión). (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Me comunico con asertividad y empatía? Valoramos las habilidades sociales para convivir mejor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Practica la asertividad, la empatía y la escucha activa en sus relaciones.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las habilidades sociales: comunicación asertiva, empatía y escucha activa.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Aplica habilidades sociales en la representación de una situación resuelta.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Habilidades sociales','La comunicación asertiva, la empatía y la escucha activa con juegos de roles.','integrada',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Gestiono conflictos sin violencia" ──────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=3 AND titulo='Gestión de emociones y prevención de conflictos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes analizan conflictos típicos de la adolescencia (frustración, rabia, presión de grupo) y proponen formas de manejarlos sin dañar a otros ni a sí mismos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la GESTIÓN y el MANEJO de EMOCIONES para EVITAR CONFLICTOS y el manejo de la FRUSTRACIÓN y la RABIA en la adolescencia para una convivencia armónica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes crean una guía de manejo de conflictos para el curso o un acuerdo de convivencia, y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cómo manejo mi frustración? ¿Resuelvo conflictos en paz? Valoramos la gestión emocional para una convivencia armónica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Gestiona sus emociones y resuelve conflictos de forma pacífica.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce estrategias de gestión de emociones y manejo de la frustración para evitar conflictos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Crea una guía de manejo de conflictos o un acuerdo de convivencia.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Gestiono conflictos sin violencia','La gestión de emociones y el manejo de la frustración con una guía de convivencia.','integrada',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='1°' AND c.trimestre=3;

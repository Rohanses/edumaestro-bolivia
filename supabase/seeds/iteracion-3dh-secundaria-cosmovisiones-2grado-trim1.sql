-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dh — Secundaria · Cosmovisiones, Filosofía y Psicología · 2° · T1
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',1,1,
 'Desarrollamos la comprensión del desarrollo humano mediante el estudio de la sicología evolutiva, los cambios de la adolescencia, las estrategias de afrontamiento y la prevención de la violencia, para fortalecer la resiliencia y el bienestar integral.',
 1, ARRAY['Educación para la salud y la vida','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',1,1,
 'Analizamos las etapas del desarrollo humano, los cambios físicos, sicológicos y sociales de la adolescencia, las estrategias de afrontamiento y los mecanismos de prevención de la violencia, asumiendo el cuidado integral de la vida.',
 2, ARRAY['Educación para la salud y la vida','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',1,
 'Evolución y desarrollo sicológico del ser humano',
 'La sicología del desarrollo humano y su contextualización en la intra e interculturalidad. Etapas del desarrollo humano (prenatal, postnatal, infancia, niñez, adolescencia, juventud, adultez, ancianidad). Aproximaciones del desarrollo humano y sicosocial (Freud, Erikson, Fromm, Piaget, Vigotsky y otros).',
 1, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',1,
 'Cambios físicos, sicológicos y sociales en la adolescencia',
 'La pubertad y la adolescencia (características sexuales primarias y secundarias). Problemas y desajustes sociales (suicidio, anorexia, bulimia, drogadicción, alcoholismo, violencia, abandono). Las TIC y su influencia en las relaciones (cutting, sexting, grooming, ningufoneo, nomofobia). La importancia del desarrollo emocional integral para el Vivir Bien.',
 2, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',1,
 'Estrategias de afrontamiento y resiliencia',
 'Estrategias de afrontamiento adaptativas y desadaptativas. La resiliencia y los hábitos de las personas resilientes. Manejo de la ansiedad y la depresión. Solución de conflictos y acompañamiento en la crisis adolescente.',
 3, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',1,
 'Despatriarcalización y prevención de la violencia',
 'Despatriarcalización y prevención de la violencia. Salud afectiva (confianza, afrontamiento, respeto) y patologías afectivas (obsesión, toxicidad, celos). Mecanismos de protección individual (factores de riesgo y autoconocimiento) y colectiva (instituciones y rutas de denuncia).',
 4, 6, 'Educación en valores sociocomunitarios', '');

-- ── SEQ 1 · C1 "Las etapas de la vida" ──────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=1 AND titulo='Evolución y desarrollo sicológico del ser humano';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes ordenan en una línea de vida las etapas del desarrollo humano y conversan sobre los cambios que viven en cada una, desde su propia cultura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la SICOLOGÍA del DESARROLLO HUMANO, las ETAPAS (prenatal a ancianidad) y las APROXIMACIONES de Freud, Erikson, Fromm, Piaget y Vigotsky, contextualizadas en la intra e interculturalidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un cuadro de las etapas del desarrollo con sus características y un aporte de un teórico, y lo exponen. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿En qué etapa estoy y qué cambios vivo? Valoramos el desarrollo humano como un proceso a lo largo de la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el desarrollo humano como un proceso integral a lo largo de la vida.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las etapas del desarrollo humano y las aproximaciones de los principales teóricos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un cuadro de las etapas del desarrollo con sus características.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Las etapas de la vida','La sicología del desarrollo y las etapas del ser humano con un cuadro de teóricos.','investigativa',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Mi adolescencia y sus desafíos" ─────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=1 AND titulo='Cambios físicos, sicológicos y sociales en la adolescencia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes conversan (con respeto y confidencialidad) sobre los cambios que viven en la adolescencia y los riesgos del entorno, incluyendo el uso de las TIC. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos los CAMBIOS físicos, sicológicos y sociales de la PUBERTAD y ADOLESCENCIA, los DESAJUSTES sociales (adicciones, trastornos, violencia) y los riesgos de las TIC (cutting, sexting, grooming, nomofobia), y el desarrollo emocional integral para el Vivir Bien. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran una campaña preventiva sobre un riesgo de la adolescencia (adicciones, ciberacoso, trastornos) con rutas de ayuda. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cómo cuido mi salud física, emocional y digital? Valoramos el desarrollo integral y la prevención. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el cuidado de su salud física, emocional y digital en la adolescencia.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce los cambios de la adolescencia, los desajustes sociales y los riesgos de las TIC.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora una campaña preventiva sobre un riesgo de la adolescencia con rutas de ayuda.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Mi adolescencia y sus desafíos','Los cambios y desajustes de la adolescencia y los riesgos de las TIC con una campaña preventiva.','integrada',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Resiliencia: me sobrepongo" ─────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=1 AND titulo='Estrategias de afrontamiento y resiliencia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes analizan cómo enfrentan los problemas y distinguen formas que ayudan (adaptativas) de las que dañan (desadaptativas), con ejemplos de su vida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos las ESTRATEGIAS de AFRONTAMIENTO (adaptativas y desadaptativas), la RESILIENCIA y sus hábitos, el manejo de la ANSIEDAD y la DEPRESIÓN y la solución de conflictos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante elabora un plan personal de afrontamiento resiliente para una dificultad real y lo comparte en lo que desee. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cómo enfrento las dificultades? ¿Soy resiliente? Valoramos la resiliencia y el cuidado de la salud mental. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la resiliencia y el cuidado de su salud mental ante las dificultades.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las estrategias de afrontamiento, la resiliencia y el manejo de la ansiedad y la depresión.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un plan personal de afrontamiento resiliente.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Resiliencia: me sobrepongo','Las estrategias de afrontamiento y la resiliencia con un plan personal.','integrada',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Relaciones sanas, protección y prevención" ──────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=1 AND titulo='Despatriarcalización y prevención de la violencia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes distinguen señales de relaciones afectivas sanas de las dañinas (toxicidad, celos, obsesión) e identifican a quién y dónde pedir ayuda. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la DESPATRIARCALIZACIÓN y la PREVENCIÓN de la VIOLENCIA: la SALUD AFECTIVA y las PATOLOGÍAS afectivas, y los MECANISMOS de PROTECCIÓN individual (factores de riesgo, autoconocimiento) y colectiva (instituciones, rutas de denuncia). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un directorio de protección (instituciones, líneas, pasos para denunciar) y una guía de relaciones sanas. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Reconozco una relación dañina y sé protegerme? Valoramos la salud afectiva y la prevención de la violencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Promueve relaciones afectivas sanas y asume mecanismos de protección frente a la violencia.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la salud y las patologías afectivas y los mecanismos de protección individual y colectiva.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un directorio de protección y una guía de relaciones sanas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Relaciones sanas, protección y prevención','La salud afectiva y los mecanismos de protección frente a la violencia con un directorio.','integrada',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='2°' AND c.trimestre=1;

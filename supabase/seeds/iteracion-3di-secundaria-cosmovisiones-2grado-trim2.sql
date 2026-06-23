-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3di — Secundaria · Cosmovisiones, Filosofía y Psicología · 2° · T2
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',2,1,
 'Desarrollamos relaciones afectivas saludables y responsables mediante el estudio de la identidad de género y la diversidad, las relaciones interpersonales y la salud sexual y reproductiva, para tomar decisiones responsables y prevenir la violencia.',
 1, ARRAY['Educación para la salud y la vida','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',2,1,
 'Asumimos relaciones afectivas sanas y responsables, comprendiendo la identidad de género y la diversidad, los riesgos de las relaciones tóxicas y la salud sexual y reproductiva con toma de decisiones informada.',
 2, ARRAY['Educación para la salud y la vida','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',2,
 'Identidad de género, diversidad y relaciones afectivas',
 'Identidad de género y diversidad sexual. Relaciones afectivas: el amor, el noviazgo, el enamoramiento y las relaciones sentimentales. Los mitos del amor romántico y su análisis crítico.',
 1, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',2,
 'Relaciones sanas: rupturas, riesgos y responsabilidad',
 'El manejo de las rupturas amorosas. Identificación de riesgos y peligros con parejas agresivas y relaciones tóxicas. El embarazo no planificado. La maternidad y paternidad responsable.',
 2, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',2,
 'Salud sexual y salud reproductiva',
 'Importancia de la salud sexual y reproductiva. Sexo, sexualidad y relaciones coitales. Infecciones de transmisión sexual: prevención y cuidado.',
 3, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',2,
 'Métodos anticonceptivos y toma de decisiones responsables',
 'Toma de decisiones, relaciones sexuales y métodos anticonceptivos. Diferencia entre preservativos y anticonceptivos. Métodos anticonceptivos: naturales, de barrera, hormonales y quirúrgicos.',
 4, 6, 'Educación para la salud y la vida', '');

-- ── SEQ 1 · C1 "Identidad, diversidad y amor sano" ──────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=2 AND titulo='Identidad de género, diversidad y relaciones afectivas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes analizan, con respeto, frases del "amor romántico" (los celos son amor, el amor todo lo aguanta) y debaten si son sanas o dañinas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la IDENTIDAD de GÉNERO y la DIVERSIDAD SEXUAL desde el respeto, las RELACIONES AFECTIVAS (amor, noviazgo, enamoramiento) y el análisis crítico de los MITOS del AMOR ROMÁNTICO. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes desmontan un mito del amor romántico y proponen una idea de relación sana que lo reemplace, en un afiche. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué es para mí una relación sana? ¿Respeto la diversidad? Valoramos el respeto, la igualdad y el buen trato en las relaciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Respeta la identidad de género y la diversidad y promueve relaciones afectivas sanas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la identidad de género, la diversidad y los mitos del amor romántico.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Desmonta un mito del amor romántico y propone una idea de relación sana.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Identidad, diversidad y amor sano','La identidad de género, la diversidad y los mitos del amor romántico con un afiche crítico.','integrada',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Relaciones sanas y responsables" ───────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=2 AND titulo='Relaciones sanas: rupturas, riesgos y responsabilidad';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes identifican señales de alarma en una relación (control, agresión, aislamiento) y conversan sobre cómo terminar una relación de forma sana. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos el MANEJO de las RUPTURAS amorosas, la identificación de RIESGOS con PAREJAS AGRESIVAS y relaciones TÓXICAS, el EMBARAZO NO PLANIFICADO y la MATERNIDAD y PATERNIDAD RESPONSABLE. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran una guía de "señales de una relación sana vs. una relación de riesgo" con rutas de ayuda. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Reconozco una relación de riesgo? ¿Asumo decisiones responsables? Valoramos las relaciones sanas y la responsabilidad afectiva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume relaciones afectivas sanas y responsables y rechaza la violencia en la pareja.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce los riesgos de las relaciones tóxicas y la maternidad y paternidad responsable.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora una guía de señales de relación sana vs. de riesgo con rutas de ayuda.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Relaciones sanas y responsables','El manejo de rupturas, los riesgos de relaciones tóxicas y la responsabilidad afectiva con una guía.','integrada',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Salud sexual y reproductiva" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=2 AND titulo='Salud sexual y salud reproductiva';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Con orientación del docente y materiales de salud, los estudiantes plantean dudas frecuentes sobre salud sexual y reproductiva en un buzón anónimo y se aclaran con información confiable. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la importancia de la SALUD SEXUAL y REPRODUCTIVA, la diferencia entre SEXO y SEXUALIDAD y la prevención de las INFECCIONES de TRANSMISIÓN SEXUAL. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran material informativo sobre la prevención de las ITS y el cuidado de la salud sexual y reproductiva. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cuido mi salud sexual y reproductiva con información? Valoramos el cuidado del cuerpo y la información confiable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el cuidado de su salud sexual y reproductiva con responsabilidad e información.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la importancia de la salud sexual y reproductiva y la prevención de las ITS.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora material informativo sobre la prevención de las ITS y el cuidado de la salud sexual.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Salud sexual y reproductiva','La importancia de la salud sexual y reproductiva y la prevención de las ITS con material informativo.','investigativa',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Decisiones informadas: métodos anticonceptivos" ─────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=2 AND titulo='Métodos anticonceptivos y toma de decisiones responsables';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Con información confiable, los estudiantes comparan distintos métodos anticonceptivos y conversan sobre la importancia de decidir con información y responsabilidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la TOMA de DECISIONES responsables, la diferencia entre PRESERVATIVOS y ANTICONCEPTIVOS y los MÉTODOS ANTICONCEPTIVOS (naturales, de barrera, hormonales y quirúrgicos). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un cuadro comparativo de los métodos anticonceptivos (tipo, cómo funciona, qué protege) con información confiable. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Tomo decisiones con información y responsabilidad? Valoramos la decisión informada y el respeto al propio proyecto de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume decisiones responsables e informadas respecto a su salud y su proyecto de vida.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce los métodos anticonceptivos y la diferencia entre preservativos y anticonceptivos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un cuadro comparativo de los métodos anticonceptivos con información confiable.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Decisiones informadas: métodos anticonceptivos','La toma de decisiones responsables y los métodos anticonceptivos con un cuadro comparativo.','investigativa',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='2°' AND c.trimestre=2;

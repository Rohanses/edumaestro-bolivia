-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3du — Secundaria · Cosmovisiones, Filosofía y Psicología · 6° · T2
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,1,
 'Desarrollamos la reflexión ética mediante el estudio del problema del hombre en Latinoamérica, la moral y la ética, los principios y normas y los debates éticos actuales, para asumir una postura crítica y propositiva ante los dilemas de la vida.',
 1, ARRAY['Educación en valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,1,
 'Analizamos el problema del hombre en Latinoamérica, la moral y la ética, los principios y normas y los debates éticos actuales, asumiendo una postura crítica para el Vivir Bien.',
 2, ARRAY['Educación en valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
 'El problema del hombre en Latinoamérica',
 'La problemática del ser humano en la época colonial. La controversia de Valladolid de 1551 entre Bartolomé de las Casas y Juan Ginés de Sepúlveda sobre la humanidad de los pueblos originarios.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
 'Moral y ética: vivir bien con los demás',
 'La diferencia entre moral y ética. El vivir bien con los demás: el individualismo y el colectivismo como formas de relación social.',
 2, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
 'Principios y normas éticas',
 'Los principios y las normas de la ética. El objetivismo, el subjetivismo y el relativismo como posturas frente a la validez de las normas morales.',
 3, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
 'Debates éticos actuales',
 'Los debates éticos actuales: la vida, la sociedad y las diversidades, la naturaleza, y la ciencia y la tecnología.',
 4, 6, 'Educación en valores sociocomunitarios', '');

-- ── SEQ 1 · C1 "La controversia de Valladolid" ──────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2 AND titulo='El problema del hombre en Latinoamérica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes recrean el debate de Valladolid asumiendo las posturas de Las Casas y Sepúlveda sobre la humanidad de los pueblos originarios. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la PROBLEMÁTICA del SER HUMANO en la ÉPOCA COLONIAL y la CONTROVERSIA de VALLADOLID de 1551 entre BARTOLOMÉ de las CASAS y JUAN GINÉS de SEPÚLVEDA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un análisis del debate y sus consecuencias para el reconocimiento de los pueblos originarios. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Por qué hubo que discutir la humanidad de los pueblos? Valoramos la dignidad de todos los seres humanos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Defiende la dignidad de todos los seres humanos y rechaza toda forma de deshumanización.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el problema del hombre en la época colonial y la controversia de Valladolid.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Analiza el debate de Valladolid y sus consecuencias para los pueblos originarios.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La controversia de Valladolid','El problema del hombre en la Colonia y la controversia de Valladolid con una recreación del debate.','cultural',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Moral y ética: vivir con los demás" ─────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2 AND titulo='Moral y ética: vivir bien con los demás';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes distinguen entre lo que "se acostumbra" (moral) y la reflexión sobre por qué algo es correcto (ética), con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la diferencia entre MORAL y ÉTICA y el VIVIR BIEN con los demás: el INDIVIDUALISMO y el COLECTIVISMO como formas de relación social. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes comparan el individualismo y el colectivismo y proponen un equilibrio para el Vivir Bien. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Vivo solo para mí o también para los demás? Valoramos la ética del Vivir Bien en comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume una ética del Vivir Bien que equilibra lo individual y lo comunitario.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la diferencia entre moral y ética y entre individualismo y colectivismo.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Compara el individualismo y el colectivismo y propone un equilibrio para el Vivir Bien.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Moral y ética: vivir con los demás','La diferencia entre moral y ética y el vivir bien (individualismo y colectivismo).','integrada',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Principios y normas éticas" ─────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2 AND titulo='Principios y normas éticas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes debaten si las normas morales son universales, dependen de cada persona o de cada cultura, con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos los PRINCIPIOS y NORMAS de la ética y las posturas del OBJETIVISMO, el SUBJETIVISMO y el RELATIVISMO frente a la validez de las normas morales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes analizan un caso moral desde el objetivismo, el subjetivismo y el relativismo y exponen sus diferencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Hay normas válidas para todos? Valoramos la reflexión ética sobre los principios y las normas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume una postura ética fundamentada sobre los principios y las normas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el objetivismo, el subjetivismo y el relativismo frente a las normas morales.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Analiza un caso moral desde el objetivismo, el subjetivismo y el relativismo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Principios y normas éticas','Los principios y normas y las posturas objetivista, subjetivista y relativista con un análisis.','investigativa',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Debates éticos de hoy" ──────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2 AND titulo='Debates éticos actuales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes eligen un debate ético actual (el cuidado de la vida, las diversidades, la naturaleza, la tecnología) y recogen argumentos de distintas posturas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos los DEBATES ÉTICOS ACTUALES: la VIDA, la SOCIEDAD y las DIVERSIDADES, la NATURALEZA y la CIENCIA y la TECNOLOGÍA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes organizan un debate argumentado sobre un dilema ético actual y elaboran una postura fundamentada. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cómo decido ante los dilemas de hoy? Valoramos la ética como guía ante los problemas actuales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume posturas éticas fundamentadas ante los dilemas actuales de la vida, la sociedad y la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce los debates éticos actuales sobre la vida, las diversidades, la naturaleza y la tecnología.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Organiza un debate argumentado sobre un dilema ético actual con una postura fundamentada.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Debates éticos de hoy','Los debates éticos actuales (vida, diversidades, naturaleza, tecnología) con un debate argumentado.','integrada',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='6°' AND c.trimestre=2;

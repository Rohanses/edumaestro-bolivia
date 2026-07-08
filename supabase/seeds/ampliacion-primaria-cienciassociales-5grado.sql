-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Sociales · 5° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La Guerra Federal entre liberales y conservadores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='La Guerra Federal entre liberales y conservadores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','5°',1,
      'La Guerra Federal entre liberales y conservadores',
      'La Guerra Federal entre liberales y conservadores como protagonistas. El traslado de la sede de gobierno y los cambios políticos de fines del siglo XIX.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Nos preguntamos por qué el gobierno de Bolivia está en La Paz si la capital es Sucre. Leemos qué grupos se enfrentaron y qué defendía cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos la GUERRA FEDERAL entre LIBERALES (con La Paz) y CONSERVADORES (con Sucre), sus causas, el papel de los pueblos indígenas y sus CONSECUENCIAS en la organización política del país. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos un cuadro comparativo de liberales y conservadores y un mapa de dónde estaban sus fuerzas, con las consecuencias de la guerra. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la Guerra Federal? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora el conocimiento crítico de la historia de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende las causas y consecuencias de la Guerra Federal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Compara los bandos y explica el resultado del conflicto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La guerra que movió la sede.',
      'La Guerra Federal entre liberales y conservadores y sus consecuencias.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las pérdidas territoriales de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='Las pérdidas territoriales de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','5°',1,
      'Las pérdidas territoriales de Bolivia',
      'El mapa de las pérdidas territoriales de Bolivia por guerras y vía diplomática. La usurpación del Litoral por Chile y las acciones heroicas de Genoveva Ríos y Juancito Pinto.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Comparamos un mapa de la Bolivia de la fundación con el actual: ¡era mucho más grande! Conversamos qué territorios se perdieron y quiénes los defendieron. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos las PÉRDIDAS TERRITORIALES de Bolivia por GUERRAS y por vía DIPLOMÁTICA, la usurpación del LITORAL por Chile, y las acciones heroicas de GENOVEVA RÍOS y JUANCITO PINTO en defensa de la patria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Cada estudiante elabora el mapa de las pérdidas territoriales de Bolivia con las fechas y un homenaje a un héroe o heroína de la defensa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las pérdidas territoriales? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la defensa de la patria y su territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce las pérdidas territoriales de Bolivia y sus héroes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Representa en el mapa las pérdidas territoriales del país.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El mapa que se fue achicando.',
      'Las pérdidas territoriales de Bolivia y los héroes que defendieron la patria.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las rebeliones indígenas en la República colonial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='Las rebeliones indígenas en la República colonial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','5°',2,
      'Las rebeliones indígenas en la República colonial',
      'El tributo indígena, la resistencia y las principales rebeliones de los pueblos indígenas en la República colonial. La organización social de la época.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Nos preguntamos: aunque Bolivia ya era república, ¿los pueblos indígenas eran libres e iguales? Leemos sobre el tributo que debían pagar y cómo resistieron. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos el TRIBUTO INDÍGENA y la ORGANIZACIÓN SOCIAL injusta de la República colonial, y las principales REBELIONES de los pueblos indígenas que resistieron el sometimiento y la explotación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos la ficha de una rebelión indígena con sus causas, protagonistas y qué reclamaban, y armamos el muro de la resistencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las rebeliones indígenas? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la lucha de los pueblos por la justicia y la dignidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el tributo indígena y las rebeliones de resistencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Investiga y presenta una rebelión indígena de la época.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La resistencia no se rindió.',
      'El tributo indígena y las rebeliones de los pueblos contra el sometimiento.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los líderes y héroes de los pueblos indígenas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='Los líderes y héroes de los pueblos indígenas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','5°',2,
      'Los líderes y héroes de los pueblos indígenas',
      'Los líderes, lideresas y héroes de las naciones y pueblos indígena originario campesinos en la historia de Bolivia y su lucha por los derechos.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Nombramos líderes indígenas que conocemos (Túpac Katari, Bartolina Sisa, Zárate Willka). ¿Qué hicieron?, ¿por qué los recordamos hoy? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos a los LÍDERES, LIDERESAS y HÉROES de los pueblos indígena originario campesinos (Túpac Katari, Bartolina Sisa, Zárate Willka y otros), su lucha por la LIBERTAD y los DERECHOS, y su legado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Cada estudiante elabora la biografía ilustrada de un líder o lideresa indígena con sus aportes, y armamos la galería de héroes del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los líderes indígenas? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora el legado de los líderes y lideresas indígenas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce a los líderes indígenas y su lucha por los derechos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Investiga y presenta la vida de un líder o lideresa indígena.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voces que no se callaron.',
      'Los líderes y lideresas indígenas que lucharon por los derechos de su pueblo.',
      'cultural',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las mujeres lideresas en la historia de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='Las mujeres lideresas en la historia de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','5°',3,
      'Las mujeres lideresas en la historia de Bolivia',
      'Las mujeres lideresas y sus aportes en la historia de Bolivia. Su rol en las luchas sociales, la política y la construcción del país, muchas veces invisibilizado.',
      3, 4, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Nos preguntamos por qué en los libros aparecen más hombres que mujeres si ellas también lucharon. Nombramos mujeres importantes de la historia y de nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos a las MUJERES LIDERESAS de Bolivia (Bartolina Sisa, Juana Azurduy, Adela Zamudio, Domitila Barrios y otras) y sus APORTES en las luchas, la política y la cultura, reconociendo su rol muchas veces invisibilizado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos un homenaje a las mujeres lideresas de Bolivia y de la comunidad, con sus aportes, para exponer en la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las mujeres lideresas? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora el aporte de las mujeres a la historia y rechaza su invisibilización.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce a las mujeres lideresas de Bolivia y sus aportes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Investiga y difunde el rol de las mujeres en la historia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ellas también hicieron historia.',
      'Las mujeres lideresas de Bolivia y sus aportes muchas veces olvidados.',
      'integrada',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La Asamblea Constituyente y el Estado Plurinacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='La Asamblea Constituyente y el Estado Plurinacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','5°',3,
      'La Asamblea Constituyente y el Estado Plurinacional',
      'Los antecedentes y acontecimientos de la Asamblea Constituyente para la refundación del Estado. La Constitución Política del Estado Plurinacional: modelo de Estado y derechos.',
      4, 4, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Conversamos: si un país necesita nuevas reglas justas para todos sus pueblos, ¿cómo se hacen? Leemos qué fue la Asamblea Constituyente y para qué sirvió. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos la ASAMBLEA CONSTITUYENTE que refundó el país, y la CONSTITUCIÓN POLÍTICA DEL ESTADO PLURINACIONAL de 2009: el nuevo MODELO DE ESTADO que reconoce a todos los pueblos y sus DERECHOS. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos un afiche de los cambios del Estado Plurinacional (pueblos reconocidos, derechos, lenguas) y qué significan para nosotros. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la Asamblea Constituyente? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora el Estado Plurinacional como pacto de todos los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende la Asamblea Constituyente y el Estado Plurinacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Explica los cambios que trajo la Constitución de 2009.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un nuevo pacto para todos.',
      'La Asamblea Constituyente y la fundación del Estado Plurinacional con su Constitución.',
      'investigativa',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

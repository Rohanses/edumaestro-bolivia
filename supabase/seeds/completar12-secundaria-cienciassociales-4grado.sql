-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Ciencias Sociales · 4° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Ciencias Sociales, 4° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La creación de la República de Bolivia (1825)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1
      AND titulo='La creación de la República de Bolivia (1825)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',1,
      'La creación de la República de Bolivia (1825)',
      'Aborda la batalla de Tumusla, el decreto del 9 de febrero de 1825 y la convocatoria a la Asamblea Deliberante de las cinco provincias de Charcas, junto a la exclusión de indígenas y mujeres. Sirve para comprender cómo nació nuestro Estado.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la batalla de Tumusla del 1 de abril de 1825, que puso fin a la resistencia realista, y dialogamos sobre por qué Casimiro Olañeta convenció a Sucre de convocar una asamblea propia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la CREACIÓN DE LA REPÚBLICA: la batalla de Tumusla, el decreto del 9 de febrero de 1825 y la Asamblea Deliberante de las cinco provincias, para comprender el origen de Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo del proceso fundacional (1824-1825) y un cuadro de los requisitos que excluían a indígenas y mujeres, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí sobre la creación de Bolivia? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo por qué nació la república en el año del Bicentenario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos el proceso fundacional de Bolivia como raíz de nuestra identidad plurinacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos el decreto del 9 de febrero y el rol de la Asamblea Deliberante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos líneas de tiempo y cuadros del proceso de creación de la república.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De Tumusla a la Asamblea: los primeros pasos de una nación.',
      'Reconstruimos cómo la Audiencia de Charcas decidió convertirse en un Estado.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Declaración de Independencia del 6 de agosto de 1825
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1
      AND titulo='La Declaración de Independencia del 6 de agosto de 1825';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',1,
      'La Declaración de Independencia del 6 de agosto de 1825',
      'Estudia el debate de la Asamblea entre unirse a Argentina, al Perú o ser Estado soberano, el Acta redactada por José Mariano Serrano, el origen del nombre de Bolivia y la defensa ante la incursión brasileña en Chiquitos. Sirve para valorar la soberanía nacional.',
      2, 6, 'Educación en valores sociocomunitarios y derechos humanos', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de las tres opciones que debatió la Asamblea el 28 de julio de 1825 (unirse a Argentina, al Perú o ser Estado soberano) y dialogamos sobre por qué se eligió la independencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la DECLARACIÓN DE INDEPENDENCIA: el Acta del 6 de agosto de 1825 de José Mariano Serrano, el nombre de Bolivia y la defensa de Chiquitos ante Brasil, para valorar la soberanía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un periódico mural del Bicentenario que exprese nuestro sentir patriótico y recree el debate de la Asamblea, y lo compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Declaración de Independencia? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la soberanía como conquista de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la independencia y la soberanía como fundamento del Estado boliviano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos el debate y el Acta de Independencia del 6 de agosto de 1825.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos periódicos murales que recrean el proceso de independencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nace un Estado soberano: el Acta que fundó Bolivia.',
      'Analizamos la decisión de la Asamblea de crear un país independiente.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Pretensiones de Perú y Argentina sobre Charcas y las republiquetas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1
      AND titulo='Pretensiones de Perú y Argentina sobre Charcas y las republiquetas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',1,
      'Pretensiones de Perú y Argentina sobre Charcas y las republiquetas',
      'Aborda las pretensiones territoriales de Perú y Argentina sobre la Audiencia de Charcas por su pasado virreinal y la desestructuración de las guerrillas o republiquetas, como la de Ayopaya de José Miguel Lanza. Sirve para comprender los desafíos del nuevo Estado.',
      3, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo Charcas dependió del Virreinato del Perú y del Río de la Plata, y dialogamos sobre por qué ambos países creían tener derechos sobre el territorio boliviano. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los DESAFÍOS FUNDACIONALES: las pretensiones de Perú y Argentina sobre Charcas y la desestructuración de las republiquetas de Ayopaya de José Miguel Lanza, para comprender la fragilidad inicial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos con recursos digitales un mapa de los virreinatos coloniales y las republiquetas, e investigamos la vida de un líder guerrillero, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos desafíos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la lucha de las republiquetas que hicieron posible la independencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la resistencia de las republiquetas como cimiento de la patria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos las pretensiones de Perú y Argentina y el rol de las republiquetas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas históricos y biografías de los líderes guerrilleros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un territorio disputado y las republiquetas olvidadas.',
      'Analizamos las amenazas territoriales y el fin de las guerrillas patriotas.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La consolidación de la república: tributo indígena y servidumbre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1
      AND titulo='La consolidación de la república: tributo indígena y servidumbre';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',1,
      'La consolidación de la república: tributo indígena y servidumbre',
      'Estudia el gobierno de Antonio José de Sucre, la consolidación del tributo indígena como principal fuente fiscal y la persistencia de la servidumbre pese al discurso de igualdad republicana. Sirve para analizar las contradicciones de la naciente república.',
      4, 6, 'Despatriarcalización y descolonización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la contradicción de una república que proclamaba igualdad pero seguía cobrando tributo a los indígenas, y dialogamos sobre cómo se financiaba el nuevo Estado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la CONSOLIDACIÓN REPUBLICANA: el gobierno de Sucre, el tributo indígena como principal ingreso fiscal y la persistencia de la servidumbre, para analizar sus contradicciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo entre los principios de igualdad de la república y la realidad del indígena tributario, y debatimos sus contradicciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estas contradicciones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo por qué la independencia no cambió la vida de los pueblos indígenas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos una mirada crítica frente a las desigualdades heredadas de la colonia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos el tributo indígena y la servidumbre en la primera república.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros comparativos entre el discurso y la realidad republicana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La república nueva con las cadenas coloniales viejas.',
      'Analizamos cómo la república mantuvo el tributo y la servidumbre indígena.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La política agraria de Bolívar y la caída de Sucre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1
      AND titulo='La política agraria de Bolívar y la caída de Sucre';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',1,
      'La política agraria de Bolívar y la caída de Sucre',
      'Aborda los decretos agrarios de Bolívar que buscaron abolir la propiedad comunal, los intentos de Sucre de limitar el poder de la Iglesia, la confabulación en su contra y la invasión peruana de Gamarra que impuso el Tratado de Piquiza. Sirve para comprender el fin del primer gobierno.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de los decretos de Bolívar que intentaron repartir tierras comunales y afectar a la Iglesia, y dialogamos sobre por qué generaron rechazo y debilitaron a Sucre. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el FIN DEL GOBIERNO DE SUCRE: la política agraria de Bolívar, el conflicto con la Iglesia, la confabulación interna y la invasión peruana que impuso el Tratado de Piquiza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un esquema de causas y consecuencias de la caída de Sucre, e investigamos el contenido del Tratado de Piquiza, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la caída de Sucre? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo la fragilidad del poder en los primeros años de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos el análisis crítico de nuestro pasado político como aprendizaje ciudadano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos las reformas de Bolívar y las causas de la caída de Sucre.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos esquemas de causa-efecto sobre el fin del primer gobierno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reformas frustradas y la salida forzada del primer presidente.',
      'Analizamos las reformas de Sucre y las causas de su caída.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Confederación Perú-Boliviana de Andrés de Santa Cruz
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1
      AND titulo='La Confederación Perú-Boliviana de Andrés de Santa Cruz';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',1,
      'La Confederación Perú-Boliviana de Andrés de Santa Cruz',
      'Estudia el proyecto integrador de Andrés de Santa Cruz, el Pacto Fundamental de Tacna de 1837, la estructura en tres Estados (Nor-Peruano, Sur-Peruano y Bolivia) y la figura del protector. Sirve para valorar un ambicioso proyecto de integración regional.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la idea de unir dos países en uno, y dialogamos sobre cómo Andrés de Santa Cruz proyectó la Confederación como forma de fortalecer la región andina. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la CONFEDERACIÓN PERÚ-BOLIVIANA: el Pacto Fundamental de Tacna de 1837, los tres Estados y la figura del protector, para valorar este proyecto de integración regional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de la Confederación con sus tres Estados y un organizador de su estructura política, que presentamos con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Confederación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la integración regional como aspiración vigente de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos los proyectos de integración regional como parte de nuestra historia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la estructura y los objetivos de la Confederación Perú-Boliviana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas y organizadores de la Confederación Perú-Boliviana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un solo cuerpo con tres Estados: el sueño de Santa Cruz.',
      'Analizamos el proyecto de integración de la Confederación Perú-Boliviana.',
      'investigativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La guerra de la Confederación y la batalla de Ingavi (1841)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1
      AND titulo='La guerra de la Confederación y la batalla de Ingavi (1841)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',1,
      'La guerra de la Confederación y la batalla de Ingavi (1841)',
      'Aborda la intervención de Chile y Argentina contra la Confederación, su disolución tras Yungay, la nueva invasión peruana de Gamarra y la victoria boliviana de Ingavi del 18 de noviembre de 1841, que consolidó la soberanía nacional. Sirve para valorar la defensa del territorio.',
      3, 6, 'Educación en valores sociocomunitarios y derechos humanos', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la amenaza de invasión que enfrentó Bolivia en 1841 y dialogamos sobre cómo José Ballivián organizó la defensa del territorio en la batalla de Ingavi. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la DEFENSA DE LA SOBERANÍA: la disolución de la Confederación, la invasión de Gamarra y la victoria de Ingavi del 18 de noviembre de 1841, para valorar la consolidación de Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una infografía de la batalla de Ingavi y sus consecuencias, y organizamos un breve debate sobre su importancia para la soberanía nacional. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de Ingavi? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando Ingavi como la batalla que aseguró la vida independiente de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la defensa de la soberanía como deber de todas y todos los bolivianos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la guerra de la Confederación y la trascendencia de Ingavi.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos infografías y argumentos sobre la batalla de Ingavi.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ingavi: la batalla que aseguró la existencia de Bolivia.',
      'Analizamos la defensa de la soberanía boliviana en la batalla de Ingavi.',
      'integrada',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El caudillismo militar y el despojo de las tierras comunales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1
      AND titulo='El caudillismo militar y el despojo de las tierras comunales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',1,
      'El caudillismo militar y el despojo de las tierras comunales',
      'Estudia el caudillismo militar del siglo XIX, el proyecto popular de Manuel Isidoro Belzu, el arrebato de tierras de Mariano Melgarejo, las leyes de ex vinculación contra el ayllu y la revolución igualitaria de Andrés Ibáñez. Sirve para comprender la lucha por la tierra y la igualdad.',
      4, 6, 'Despatriarcalización y descolonización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del despojo de tierras comunales que impulsó Melgarejo y de la consigna igualitaria de Andrés Ibáñez, y dialogamos sobre la lucha del ayllu por defender su territorio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el CAUDILLISMO MILITAR: el proyecto popular de Belzu, el despojo de tierras de Melgarejo, las leyes de ex vinculación y la revolución de Andrés Ibáñez, para comprender la lucha por la tierra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de los caudillos y sus políticas de tierra, y un breve ensayo sobre la resistencia comunal, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del caudillismo? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la lucha del ayllu por la tierra frente al despojo caudillista. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la lucha por la tierra y la igualdad como herencia de nuestros pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos el caudillismo, las leyes de ex vinculación y el ideal de Ibáñez.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros y ensayos sobre el despojo de tierras comunales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Caudillos, despojo y la rebeldía por la igualdad.',
      'Analizamos el caudillismo y el despojo de las tierras comunales indígenas.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los antecedentes de la Guerra del Pacífico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2
      AND titulo='Los antecedentes de la Guerra del Pacífico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',2,
      'Los antecedentes de la Guerra del Pacífico',
      'Aborda los tratados de límites de 1866 y 1874 con Chile, el Tratado de Alianza Defensiva con el Perú y el impuesto de los 10 centavos al salitre de 1878 como detonante del conflicto. Sirve para comprender las causas de la pérdida del litoral boliviano.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del impuesto de 10 centavos por quintal de salitre que Bolivia aplicó en 1878 a una empresa chilena-británica, y dialogamos sobre cómo se convirtió en pretexto de guerra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los ANTECEDENTES DEL PACÍFICO: los tratados de límites de 1866 y 1874, el Tratado de Alianza con el Perú y el impuesto de los 10 centavos, para comprender las causas del conflicto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa del litoral boliviano antes de la guerra y una línea de tiempo de los tratados, que exponemos con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos antecedentes? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que la riqueza del litoral fue causa profunda del conflicto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos una mirada crítica frente a las causas de la pérdida del litoral.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos los tratados de límites y el impuesto que detonó la guerra.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas y líneas de tiempo sobre los antecedentes del conflicto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diez centavos que encendieron la mecha de una guerra.',
      'Analizamos las causas que llevaron a la Guerra del Pacífico.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La Guerra del Pacífico: la campaña de Atacama y la marítima
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2
      AND titulo='La Guerra del Pacífico: la campaña de Atacama y la marítima';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',2,
      'La Guerra del Pacífico: la campaña de Atacama y la marítima',
      'Estudia la ocupación chilena de Antofagasta en 1879, la campaña terrestre de Atacama, la campaña marítima y la pérdida del acceso soberano al mar. Sirve para comprender el enclaustramiento y su impacto en la historia de Bolivia.',
      2, 6, 'Educación en valores sociocomunitarios y derechos humanos', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la ocupación chilena de Antofagasta el 14 de febrero de 1879 y dialogamos sobre cómo Bolivia perdió el control del desierto de Atacama y de su costa. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GUERRA DEL PACÍFICO: la campaña de Atacama, la campaña marítima y el inicio del enclaustramiento, para comprender la pérdida del litoral boliviano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de las campañas militares y una cronología ilustrada de 1879, que presentamos analizando sus consecuencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estas campañas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la memoria del mar como parte de la identidad boliviana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la memoria marítima como parte de nuestra identidad nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la campaña de Atacama y la campaña marítima de 1879.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas y cronologías de las campañas de la Guerra del Pacífico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del desierto al mar: el inicio de la pérdida del litoral.',
      'Analizamos las primeras campañas de la Guerra del Pacífico.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El desenlace de la Guerra del Pacífico y los tratados
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2
      AND titulo='El desenlace de la Guerra del Pacífico y los tratados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',2,
      'El desenlace de la Guerra del Pacífico y los tratados',
      'Aborda las campañas de Tarapacá, Tacna con la batalla del Alto de la Alianza, la campaña de Lima, el retiro boliviano y los tratados que pusieron fin a la guerra y sellaron el enclaustramiento marítimo. Sirve para comprender las consecuencias del conflicto.',
      3, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la batalla del Alto de la Alianza en Tacna de 1880, donde lucharon juntos bolivianos y peruanos, y dialogamos sobre por qué la guerra terminó con la pérdida del mar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el DESENLACE DEL PACÍFICO: las campañas de Tarapacá, Tacna y Lima, y los tratados que sellaron el enclaustramiento, para comprender las consecuencias del conflicto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de las campañas y sus resultados, e investigamos los tratados de tregua y de 1904, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del desenlace de la guerra? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo cómo el enclaustramiento marcó el destino económico de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos con sentido crítico las consecuencias históricas del enclaustramiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos las campañas finales y los tratados de la Guerra del Pacífico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros e investigaciones sobre el desenlace de la guerra.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El Alto de la Alianza y el fin de una guerra desigual.',
      'Analizamos las últimas campañas y los tratados de la Guerra del Pacífico.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los pasajes históricos ocultos de la Guerra del Pacífico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2
      AND titulo='Los pasajes históricos ocultos de la Guerra del Pacífico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',2,
      'Los pasajes históricos ocultos de la Guerra del Pacífico',
      'Estudia los episodios poco difundidos de la guerra: la participación indígena y de mujeres, los actos de heroísmo anónimo y las versiones silenciadas por la historia oficial. Sirve para descolonizar la memoria y valorar a los protagonistas olvidados.',
      4, 6, 'Educación en valores sociocomunitarios y derechos humanos', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de que la historia oficial olvidó a muchos protagonistas de la guerra, y dialogamos sobre el papel de indígenas, mujeres y pueblo en la defensa del litoral. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los PASAJES OCULTOS: la participación indígena y de mujeres, el heroísmo anónimo y las versiones silenciadas, para descolonizar la memoria de la Guerra del Pacífico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Redactamos en parejas, al estilo de una crónica ilustrada, el relato de un protagonista olvidado de la guerra, y lo compartimos en una galería del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos relatos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la memoria de quienes la historia oficial olvidó. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la memoria de los protagonistas anónimos de nuestra historia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Reconocemos los episodios ocultos y silenciados de la Guerra del Pacífico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Redactamos crónicas ilustradas sobre los protagonistas olvidados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las voces silenciadas de la guerra del mar.',
      'Recuperamos los relatos ocultos de la Guerra del Pacífico.',
      'creativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El auge de la plata y la oligarquía minera
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2
      AND titulo='El auge de la plata y la oligarquía minera';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',2,
      'El auge de la plata y la oligarquía minera',
      'Aborda el desarrollo de la minería de la plata en el siglo XIX con sus fases recesiva, de transición y de auge, junto al ascenso de la oligarquía minera y su influencia política. Sirve para comprender el modelo económico exportador de Bolivia.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo la minería de la plata volvió a florecer tras la independencia, y dialogamos sobre cómo los grandes mineros llegaron a controlar la economía y la política. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el AUGE DE LA PLATA: las fases recesiva, de transición y de auge de la minería, y el poder de la oligarquía minera, para comprender el modelo exportador boliviano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un gráfico de las fases de la minería de la plata y un mapa de los centros mineros, que presentamos con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del auge de la plata? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo cómo la riqueza minera concentró el poder en pocas manos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos una mirada crítica frente a la concentración de la riqueza minera.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos las fases del auge de la plata y el rol de la oligarquía minera.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos gráficos y mapas de la minería de la plata del siglo XIX.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La plata que resucitó y el poder de los mineros.',
      'Analizamos el auge de la plata y el poder de la oligarquía minera.',
      'investigativa',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La Matanza de Kuruyuki y la resistencia guaraní (1892)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2
      AND titulo='La Matanza de Kuruyuki y la resistencia guaraní (1892)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',2,
      'La Matanza de Kuruyuki y la resistencia guaraní (1892)',
      'Estudia la última gran rebelión guaraní del Chaco, liderada por Apiaguaiki Tumpa contra los hacendados karai, la desigual batalla de Kuruyuki de 1892 y su significado en la lucha por la libertad. Sirve para valorar la resistencia de los pueblos de tierras bajas.',
      2, 6, 'Despatriarcalización y descolonización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del liderazgo de Apiaguaiki Tumpa y de la lucha de hombres y mujeres guaraníes en Kuruyuki en 1892, y dialogamos sobre por qué prefirieron morir libres antes que ser esclavos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la MATANZA DE KURUYUKI: la rebelión guaraní contra los hacendados karai, el liderazgo de Apiaguaiki Tumpa y la batalla desigual de 1892, para valorar la resistencia del Chaco. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Investigamos en grupos la biografía de Apiaguaiki Tumpa y elaboramos un mapa conceptual y un mural sobre la resistencia guaraní, que compartimos con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de Kuruyuki? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la resistencia guaraní como memoria viva de la lucha por la libertad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la resistencia guaraní y la dignidad de los pueblos de tierras bajas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la Matanza de Kuruyuki y el liderazgo de Apiaguaiki Tumpa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas conceptuales y murales sobre la resistencia guaraní.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Kuruyuki: querembas libres frente al fusil karai.',
      'Valoramos la resistencia guaraní del Chaco en la Matanza de Kuruyuki.',
      'cultural',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La Guerra Federal de 1899 y el traslado de la sede a La Paz
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2
      AND titulo='La Guerra Federal de 1899 y el traslado de la sede a La Paz';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',2,
      'La Guerra Federal de 1899 y el traslado de la sede a La Paz',
      'Aborda las contradicciones entre el norte y el sur, la disputa por la capitalía, el conflicto militar de 1899 y la participación indígena de Pablo Zárate Willka, que terminó con Sucre como capital y La Paz como sede de gobierno. Sirve para comprender el reacomodo del poder.',
      3, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de por qué Sucre es la capital y La Paz la sede de gobierno, y dialogamos sobre cómo la Guerra Federal de 1899 enfrentó al norte y al sur del país. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GUERRA FEDERAL: las contradicciones norte-sur, la disputa por la capitalía, la participación indígena de Zárate Willka y el traslado de la sede a La Paz, para comprender el reacomodo del poder. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de causas y consecuencias de la Guerra Federal e investigamos el papel de Pablo Zárate Willka, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Guerra Federal? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo cómo esta guerra trasladó el eje del poder al occidente del país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos el análisis crítico de los conflictos regionales de nuestra historia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la Guerra Federal de 1899 y el rol de Zárate Willka.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros de causa-efecto sobre la Guerra Federal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Norte contra sur: la guerra que trasladó el poder.',
      'Analizamos la Guerra Federal y el traslado de la sede a La Paz.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El auge de la goma y la Guerra del Acre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2
      AND titulo='El auge de la goma y la Guerra del Acre';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',2,
      'El auge de la goma y la Guerra del Acre',
      'Estudia la explotación del caucho en la Amazonía, el trabajo esclavizado del siringuero mediante el enganche, los empresarios gomeros como Nicolás Suárez y Antonio Vaca Diez, la Bolivian Syndicate y la pérdida del Acre. Sirve para comprender la explotación amazónica y otra herida territorial.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del trabajo del siringuero, que extraía el látex del árbol de caucho en condiciones de esclavitud, y dialogamos sobre cómo el auge de la goma llevó a la pérdida del Acre. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el AUGE DE LA GOMA: la explotación del caucho, el enganche del siringuero, los empresarios gomeros y la Bolivian Syndicate, para comprender la pérdida del Acre. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa del Acre y las rutas gomeras y un cuadro sobre el enganche, y organizamos un debate sobre el costo humano y territorial de la goma. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del auge de la goma? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo cómo la riqueza de la goma se construyó sobre la explotación indígena. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Rechazamos toda forma de explotación laboral como la del enganche gomero.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos el auge de la goma, el enganche y la pérdida del Acre.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas y cuadros sobre la economía gomera amazónica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El llanto del siringuero y la pérdida del Acre.',
      'Analizamos el auge de la goma y la pérdida del territorio del Acre.',
      'investigativa',6,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La riqueza natural de Bolivia: recursos renovables y no renovables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3
      AND titulo='La riqueza natural de Bolivia: recursos renovables y no renovables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',3,
      'La riqueza natural de Bolivia: recursos renovables y no renovables',
      'Aborda la clasificación de los recursos naturales en renovables y no renovables, su importancia para el desarrollo y el caso del litio del Salar de Uyuni como recurso estratégico. Sirve para valorar y cuidar la riqueza natural del país.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de los recursos que usamos a diario (agua, sol, minerales) y del litio del Salar de Uyuni, y dialogamos sobre cuáles se regeneran y cuáles pueden agotarse. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los RECURSOS NATURALES: los renovables (sol, agua, viento) y los no renovables (minerales, litio del Salar de Uyuni), para valorar y cuidar la riqueza natural de Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro clasificatorio de los recursos de nuestra región y un mapa de los recursos estratégicos del país, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí sobre los recursos naturales? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprometiéndonos a cuidar los recursos no renovables para las futuras generaciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos y cuidamos la riqueza natural como patrimonio de las futuras generaciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Diferenciamos los recursos renovables de los no renovables y su importancia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros y mapas de los recursos naturales de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del sol al litio: la riqueza natural que nos sostiene.',
      'Clasificamos los recursos naturales de Bolivia y su importancia.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las actividades económicas y el uso de los recursos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3
      AND titulo='Las actividades económicas y el uso de los recursos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',3,
      'Las actividades económicas y el uso de los recursos',
      'Estudia las actividades económicas como producción e intercambio de bienes y servicios, la ley de la oferta y la demanda y el aprovechamiento sostenible de los recursos para el desarrollo. Sirve para comprender cómo se genera riqueza sin agotar la Madre Tierra.',
      2, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de las actividades económicas de nuestra comunidad (agricultura, comercio, artesanía) y dialogamos sobre cómo generan riqueza y empleo aprovechando los recursos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las ACTIVIDADES ECONÓMICAS: la producción e intercambio de bienes y servicios, la ley de la oferta y la demanda y el aprovechamiento sostenible, para comprender la generación de riqueza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa productivo de nuestra región con sus actividades económicas y proponemos formas de aprovechamiento sostenible, que socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las actividades económicas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que la economía debe generar bienestar sin dañar la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos el trabajo y la economía como medios para el bienestar comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos las actividades económicas y la ley de la oferta y la demanda.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas productivos y propuestas de aprovechamiento sostenible.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Producir y compartir sin agotar la Madre Tierra.',
      'Analizamos las actividades económicas y el uso sostenible de los recursos.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La identidad y la democracia intercultural en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3
      AND titulo='La identidad y la democracia intercultural en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',3,
      'La identidad y la democracia intercultural en Bolivia',
      'Aborda la identidad cultural, la democracia intercultural que integra lo occidental y lo originario, y los tres tipos de democracia reconocidos en Bolivia: directa y participativa, representativa y comunitaria. Sirve para valorar la democracia plural del Estado Plurinacional.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo elegimos autoridades en el colegio y en las comunidades, y dialogamos sobre las distintas formas de democracia que conviven en Bolivia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la DEMOCRACIA INTERCULTURAL: la democracia directa y participativa, la representativa y la comunitaria de las NyPIOCs, para valorar la democracia plural del Estado Plurinacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Organizamos en el curso una mesa de diálogo donde cada estudiante representa una identidad regional, y elaboramos un cuadro de los tres tipos de democracia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la democracia intercultural? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la democracia intercultural como diálogo entre culturas en igualdad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la diversidad cultural y la democracia intercultural como riqueza común.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos los tres tipos de democracia reconocidos en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros y mesas de diálogo sobre la democracia plural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres formas de decidir en un país diverso.',
      'Analizamos la identidad y la democracia intercultural boliviana.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los derechos de la Madre Tierra: tierra y territorio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3
      AND titulo='Los derechos de la Madre Tierra: tierra y territorio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',3,
      'Los derechos de la Madre Tierra: tierra y territorio',
      'Estudia el derecho de la Madre Tierra, la diferencia entre tierra y territorio desde la cosmovisión de los pueblos originarios y los mecanismos que garantizan el derecho al territorio, incluida la protección a pueblos en alta vulnerabilidad. Sirve para valorar la relación sagrada con la naturaleza.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo los pueblos originarios piden permiso a la tierra antes de sembrar o construir, y dialogamos sobre por qué la tierra es sagrada y distinta del territorio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los DERECHOS DE LA MADRE TIERRA: la tierra como madre sagrada, el territorio como espacio de identidad y los mecanismos que lo garantizan, para valorar la relación con la naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo entre tierra y territorio y un mapa de territorios indígenas y áreas protegidas de Bolivia, que exponemos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí sobre tierra y territorio? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando el respeto y la reciprocidad con la Madre Tierra como forma de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la relación sagrada y recíproca de los pueblos con la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Diferenciamos los conceptos de tierra y territorio desde la cosmovisión originaria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros comparativos y mapas de los territorios indígenas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La tierra como madre, el territorio como identidad.',
      'Interpretamos la diferencia entre tierra y territorio para los pueblos originarios.',
      'cultural',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El cuidado del medio ambiente y las leyes de la Madre Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3
      AND titulo='El cuidado del medio ambiente y las leyes de la Madre Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',3,
      'El cuidado del medio ambiente y las leyes de la Madre Tierra',
      'Aborda el uso indiscriminado de los recursos y la contaminación, las visiones del medio ambiente, el desarrollo sostenible y las leyes bolivianas de la Madre Tierra (Ley 071 de Derechos de la Madre Tierra y Ley Marco 300). Sirve para asumir el cuidado del planeta como responsabilidad.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de problemas ambientales de nuestra región (basura, contaminación de ríos, chaqueos) y dialogamos sobre cómo el uso indiscriminado de recursos afecta la vida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el CUIDADO AMBIENTAL: la contaminación, las visiones del medio ambiente, el desarrollo sostenible y las leyes de la Madre Tierra (Ley 071 y Ley Marco 300), para asumir el cuidado del planeta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un diagnóstico ambiental de nuestra comunidad y una propuesta de acciones sostenibles basada en las leyes de la Madre Tierra, que socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del cuidado ambiental? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprometiéndonos con acciones concretas para cuidar la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos el cuidado del medio ambiente como responsabilidad comunitaria y personal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos el desarrollo sostenible y las leyes de la Madre Tierra en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos diagnósticos ambientales y propuestas de acciones sostenibles.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Leyes que reconocen derechos a la Madre Tierra.',
      'Analizamos el cuidado ambiental y las leyes bolivianas de la Madre Tierra.',
      'investigativa',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El Vivir Bien: los saberes para una vida en armonía
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3
      AND titulo='El Vivir Bien: los saberes para una vida en armonía';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',3,
      'El Vivir Bien: los saberes para una vida en armonía',
      'Estudia el paradigma del Vivir Bien y sus saberes para la vida: saber crecer, alimentarse, danzar, trabajar, comunicarse, soñar, escuchar y pensar en armonía con la comunidad y la Madre Tierra. Sirve para orientar el proyecto de vida desde la cosmovisión de los pueblos.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de qué significa vivir bien y no solo vivir mejor, y dialogamos sobre saberes como saber alimentarse, saber escuchar y saber trabajar en nuestra vida diaria. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el VIVIR BIEN: los saberes de crecer, alimentarse, danzar, trabajar, comunicarse, soñar, escuchar y pensar, para vivir en armonía con la comunidad y la Madre Tierra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en parejas un decálogo ilustrado de los saberes del Vivir Bien aplicados a nuestra vida escolar y familiar, y lo compartimos en una galería del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de los saberes del Vivir Bien? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprometiéndonos a practicar los saberes del Vivir Bien en la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos los saberes del Vivir Bien como guía para la armonía comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Interpretamos los saberes que componen el paradigma del Vivir Bien.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos decálogos ilustrados de los saberes del Vivir Bien.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Saber vivir: crecer, compartir y estar en armonía.',
      'Interpretamos los saberes del Vivir Bien como forma de vida comunitaria.',
      'creativa',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los derechos de las mujeres y su desarrollo en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3
      AND titulo='Los derechos de las mujeres y su desarrollo en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',3,
      'Los derechos de las mujeres y su desarrollo en Bolivia',
      'Aborda los movimientos del feminismo, las sufragistas, la Declaración de los Derechos de la Mujer y el desarrollo de los derechos femeninos en Bolivia: el Ateneo Femenino de 1923, Adela Zamudio, el voto municipal de 1945 y la Federación Bartolina Sisa. Sirve para valorar la lucha por la igualdad de género.',
      3, 6, 'Despatriarcalización y descolonización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de mujeres que abrieron camino en Bolivia (Adela Zamudio, el Ateneo Femenino de 1923) y dialogamos sobre cómo se conquistaron derechos como el voto y la educación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los DERECHOS DE LAS MUJERES: el feminismo, las sufragistas, la Declaración de los Derechos de la Mujer y su desarrollo en Bolivia hasta las Bartolina Sisa, para valorar la igualdad de género. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo de los derechos de la mujer en Bolivia y una galería de mujeres destacadas, que compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de los derechos de las mujeres? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la lucha de las mujeres como conquista de derechos para toda la sociedad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la lucha de las mujeres por la igualdad como conquista de toda la sociedad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos el avance de los derechos de la mujer en el mundo y en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos líneas de tiempo y galerías sobre los derechos de las mujeres.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De las sufragistas a las Bartolinas: la lucha por la igualdad.',
      'Analizamos la lucha histórica por los derechos de las mujeres en Bolivia.',
      'investigativa',6,'mixto','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La despatriarcalización y la lucha contra la violencia hacia las mujeres
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3
      AND titulo='La despatriarcalización y la lucha contra la violencia hacia las mujeres';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','4°',3,
      'La despatriarcalización y la lucha contra la violencia hacia las mujeres',
      'Estudia el patriarcado y su vínculo con el colonialismo, el género como construcción social, el principio de dualidad y complementariedad del chachawarmi de los pueblos originarios y la lucha contra la violencia con la Ley Integral 348. Sirve para construir relaciones de igualdad y respeto.',
      4, 6, 'Educación en valores sociocomunitarios y derechos humanos', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de situaciones de desigualdad y violencia de género que observamos en nuestro entorno, y dialogamos sobre cómo el patriarcado colonial las naturalizó. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la DESPATRIARCALIZACIÓN: el patriarcado colonial, el género como construcción social, la dualidad complementaria del chachawarmi y la Ley Integral 348, para construir relaciones de igualdad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos con el curso un decálogo de normas de despatriarcalización para el aula y el hogar, y un mural sobre la complementariedad, que socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la despatriarcalización? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprometiéndonos a construir relaciones de igualdad y respeto entre mujeres y hombres. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos la igualdad y el respeto entre mujeres y hombres como valor comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la despatriarcalización, el chachawarmi y la Ley Integral 348.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos decálogos y murales que promueven la despatriarcalización.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Chachawarmi: complementariedad frente al patriarcado.',
      'Analizamos la despatriarcalización y la lucha contra la violencia de género.',
      'integrada',6,'basicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Cosmovisiones, Filosofía y Psicología · 6° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Cosmovisiones, Filosofía y Psicología, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Proyectos sociales: concepto, importancia y pasos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1
      AND titulo='Proyectos sociales: concepto, importancia y pasos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
      'Proyectos sociales: concepto, importancia y pasos',
      'Proyectos sociales como iniciativas para resolver problemas comunitarios, su importancia (mejora de condiciones, bienestar) y pasos para elaborarlos: identificar problema, objetivos, contexto, planificar, ejecutar, evaluar.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un problema de nuestra unidad educativa (falta de areas verdes, desorganización) y registramos por que es importante resolverlo en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los PROYECTOS SOCIALES: iniciativas, importancia (condiciones, bienestar), pasos (identificar, objetivos, planificar, ejecutar, evaluar), para transformar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un proyecto social para un problema de nuestra unidad educativa siguiendo los pasos y lo presentamos a la clase con participación comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los proyectos sociales? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos los proyectos sociales como compromiso de transformación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume los proyectos sociales como compromiso de transformación comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el concepto, importancia y pasos para elaborar proyectos sociales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora proyectos sociales para problemas de su unidad educativa con pasos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Transformar nuestra comunidad con proyectos sociales.',
      'Analizamos que son los proyectos sociales y los pasos para elaborarlos.',
      'productiva',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Investigación y método científico en proyectos sociales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1
      AND titulo='Investigación y método científico en proyectos sociales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
      'Investigación y método científico en proyectos sociales',
      'Investigación como proceso de descubrimiento de conocimientos, método científico (reproducibilidad, refutabilidad, objetividad, racionalidad, sistematicidad) y areas para proyectos sociales (pobreza, ambiente, violencia).',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un area donde nuestra comunidad necesita un proyecto (pobreza, ambiente, violencia) y registramos que investigariamos en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la INVESTIGACION Y METODO CIENTIFICO: reproducibilidad, refutabilidad, objetividad, sistematicidad, areas (pobreza, ambiente, violencia), para investigar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos seleccionamos un area de proyecto social, investigamos el problema con el método científico y elaboramos un informe preliminar, socializando con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la investigación y el método? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la investigación como base de proyectos efectivos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la investigación rigurosa como base de proyectos sociales efectivos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la investigación, el método científico y las areas para proyectos sociales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora informes preliminares de proyectos sociales aplicando el método científico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Investigar para transformar: método científico y proyectos.',
      'Analizamos la investigación, el método científico y las areas para proyectos sociales.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Plan Nacional de Desarrollo e integración de proyectos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1
      AND titulo='Plan Nacional de Desarrollo e integración de proyectos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
      'Plan Nacional de Desarrollo e integración de proyectos',
      'Plan Nacional de Desarrollo (PND) de Bolivia: cuatro pilares (Bolivia Productiva, Digna, Soberana, Democrática) y la integración estrategica de proyectos sociales con el PND para potenciar su impacto.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos a cual pilar del PND (Productiva, Digna, Soberana, Democrática) se relaciona nuestro proyecto social y registramos por que en el cuaderno con argumentos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos el PND: cuatro pilares (Productiva, Digna, Soberana, Democrática), Vivir Bien, integración estrategica de proyectos, para alinear proyectos con objetivos nacionales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual que relaciona nuestro proyecto social con uno o mas pilares del PND y lo socializamos en clase con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre el PND y la integración? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la alineación de proyectos con el PND como compromiso nacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la alineación de proyectos sociales con el PND como compromiso nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el PND, sus cuatro pilares y la integración estrategica de proyectos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales relacionando proyectos sociales con pilares del PND.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestros proyectos y el Plan Nacional de Desarrollo.',
      'Analizamos el PND de Bolivia y como integrar nuestros proyectos con sus pilares.',
      'productiva',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Antropología: definición, desarrollo y ramas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1
      AND titulo='Antropología: definición, desarrollo y ramas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
      'Antropología: definición, desarrollo y ramas',
      'Antropología como ciencia que estudia la naturaleza humana (biológica, cultural, social), su desarrollo histórico (Darwin, evolucionismo social) y ramas: biológica, sociocultural, arqueológica y linguistica.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos cual rama de la antropología (biológica, cultural, arqueológica, linguistica) nos llama mas la atención y registramos por que en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la ANTROPOLOGIA: ciencia del ser humano, desarrollo (Darwin), ramas (biológica, sociocultural, arqueológica, linguistica), para comprender al humano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual sobre las cuatro ramas de la antropología con ejemplos de Bolivia (Tiwanaku, lenguas) y lo socializamos con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la antropología? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la antropología como herramienta para comprender la diversidad humana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la antropología como herramienta para comprender la diversidad humana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la antropología, su desarrollo histórico y sus cuatro ramas principales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre las ramas de la antropología con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Estudiar al ser humano: que es la antropología y sus ramas.',
      'Analizamos la antropología, su desarrollo histórico y sus cuatro ramas principales.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Antropología filosófica y sabiduría andina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1
      AND titulo='Antropología filosófica y sabiduría andina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
      'Antropología filosófica y sabiduría andina',
      'Antropología filosófica como exploración de la esencia del ser humano, sus preguntas fundamentales (que somos, de donde venimos) y la sabiduría andina como visión holistica alternativa al antropocentrismo occidental.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre la pregunta «que significa ser humano?» desde nuestra cosmovisión y registramos nuestra respuesta en el cuaderno con ejemplos de nuestra cultura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la ANTROPOLOGIA FILOSOFICA: esencia del ser humano, preguntas fundamentales, sabiduría andina (holistica, complementariedad), para comprender al humano integral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un «Mapa Cultural» de Bolivia con cosmovisiones indígenas, influencias coloniales y pensamiento contemporaneo, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la antropología filosófica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la sabiduría andina como alternativa al antropocentrismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la sabiduría andina como alternativa al antropocentrismo occidental.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la antropología filosófica y la visión holistica de la sabiduría andina.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora Mapas Culturales de Bolivia con cosmovisiones y pensamiento filosófico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Que somos y de donde venimos: antropología filosófica andina.',
      'Analizamos la antropología filosófica y la visión holistica de la sabiduría andina.',
      'cultural',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Concepto de ser humano: idealismo y materialismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1
      AND titulo='Concepto de ser humano: idealismo y materialismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
      'Concepto de ser humano: idealismo y materialismo',
      'Concepto de ser humano desde el idealismo (Hegel: espiritu, libertad, razón; Kant: categorias mentales) y el materialismo (Marx: condiciones materiales, luchas de clases; Engels: materialismo histórico) como perspectivas complementarias.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos si nos consideramos mas cercanos al idealismo (ideas, espiritu) o al materialismo (condiciones materiales) y registramos por que en el cuaderno con argumentos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos el CONCEPTO DE SER HUMANO: idealismo (Hegel, espiritu, Kant, categorias), materialismo (Marx, condiciones materiales, Engels), para comprender al humano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un cuadro comparativo entre idealismo y materialismo con representantes, conceptos y problemas humanos, socializando en clase con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre idealismo y materialismo? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos ambas perspectivas como complementarias para entendernos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el idealismo y el materialismo como perspectivas complementarias del ser humano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el concepto de ser humano desde el idealismo y el materialismo con sus representantes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre idealismo y materialismo con conceptos y problemas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Espritu o materia: dos visiones del ser humano.',
      'Comparamos el idealismo y el materialismo como perspectivas sobre el ser humano.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ciencias humanas y funciones de la antropología filosófica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1
      AND titulo='Ciencias humanas y funciones de la antropología filosófica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
      'Ciencias humanas y funciones de la antropología filosófica',
      'Interacción de ciencias humanas (psicología, historia, arqueología, sociología) con la antropología filosófica y sus funciones: estudio integral, comprensión de la esencia, reflexión sobre el lugar humano e investigación cultural.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos cual ciencia humana (psicología, historia, arqueología, sociología) nos ayudo a entender mejor nuestra identidad y registramos como en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las CIENCIAS HUMANAS Y FUNCIONES: psicología, historia, arqueología, sociología, antropología (esencia, lugar humano, culturas), para comprender al ser humano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un organizador grafico sobre las funciones de la antropología filosófica con ejemplos de nuestra comunidad y lo socializamos en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las ciencias humanas? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos las ciencias humanas como autoconocimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las ciencias humanas como herramientas de autoconocimiento y comprensión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las ciencias humanas y las funciones de la antropología filosófica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora organizadores graficos sobre funciones de la antropología con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las ciencias que nos ayudan a comprender al ser humano.',
      'Analizamos las ciencias humanas y las funciones de la antropología filosófica.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Sabiduria andina y ser humano integral en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1
      AND titulo='Sabiduria andina y ser humano integral en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
      'Sabiduria andina y ser humano integral en Bolivia',
      'Sabiduria andina como comprensión holistica del ser humano (parte de un todo, equilibrio con naturaleza), contraste con el antropocentrismo, y el ser humano integral en el contexto plurinacional de Bolivia.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una practica de nuestra comunidad que refleje la sabiduría andina (ayni, respeto a la Pachamama) y registramos como nos hace humanos integrales en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la SABIDURIA ANDINA: ser humano parte de un todo, equilibrio con naturaleza, complementariedad, contexto plurinacional, para comprender al humano integral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un ensayo sobre como la sabiduría andina nos ayuda a ser humanos integrales en Bolivia hoy, con ejemplos de nuestra comunidad, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la sabiduría andina? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la sabiduría andina como guia para Vivir Bien. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la sabiduría andina como guia para Vivir Bien en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la sabiduría andina y su visión del ser humano integral en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos sobre la sabiduría andina y el ser humano integral con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ser humano integral: la visión de la sabiduría andina.',
      'Analizamos la sabiduría andina y el ser humano integral en el contexto boliviano.',
      'cultural',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Naturaleza humana: inteligencia, libertad y cultura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2
      AND titulo='Naturaleza humana: inteligencia, libertad y cultura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
      'Naturaleza humana: inteligencia, libertad y cultura',
      'Caracteristicas fundamentales del ser humano: inteligencia y adaptación (razonamiento, herramientas), libertad (decisiones conscientes, Sartre), culturalidad (creencias, valores, transmisión) y orientación vital.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos cual caracteristica humana (inteligencia, libertad, cultura) es mas importante para nosotros y registramos por que con un ejemplo de nuestra vida en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la NATURALEZA HUMANA: inteligencia (adaptación, herramientas), libertad (decisiones, Sartre), culturalidad (creencias), para comprender nuestra esencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual sobre las caracteristicas de la naturaleza humana con ejemplos de nuestra comunidad y lo socializamos con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la naturaleza humana? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos las caracteristicas humanas como base de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las caracteristicas humanas como base de su identidad y desarrollo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las caracteristicas fundamentales de la naturaleza humana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre naturaleza humana con ejemplos comunitarios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Que nos hace humanos: inteligencia, libertad y cultura.',
      'Analizamos las caracteristicas fundamentales de la naturaleza humana.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Libertad humana: derecho natural y dimensiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2
      AND titulo='Libertad humana: derecho natural y dimensiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
      'Libertad humana: derecho natural y dimensiones',
      'Libertad como atributo fundamental del ser humano, derecho natural (Locke, Declaración Universal 1948), autodeterminación y autonomía, relación con el Estado, y dimensiones: economica, civil y ética.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una decisión libre que tomamos recientemente y analizamos nuestra responsabilidad en el cuaderno, registrando que consecuencias tuvo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LIBERTAD HUMANA: derecho natural (Locke, 1948), autodeterminación, autonomía, dimensiones (economica, civil, ética), para ejercer nuestra libertad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un cuadro sobre las tres dimensiones de la libertad (economica, civil, ética) con ejemplos de nuestra vida y lo socializamos en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la libertad humana? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la libertad como derecho y responsabilidad cotidiana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la libertad como derecho y responsabilidad cotidiana con su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la libertad humana, el derecho natural, la relación con el Estado y sus dimensiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros sobre dimensiones de la libertad con ejemplos de su vida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Libres y responsables: la libertad como derecho humano.',
      'Analizamos la libertad humana como derecho natural y sus dimensiones.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Sentido y propósito de la existencia: Dasein y ser-en-el-mundo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2
      AND titulo='Sentido y propósito de la existencia: Dasein y ser-en-el-mundo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
      'Sentido y propósito de la existencia: Dasein y ser-en-el-mundo',
      'Sentido de la existencia segun Heidegger (Dasein, ser-ahi existente, capacidad de cuestionar el ser), ser-en-el-mundo (mundo construido y significativo) y la variabilidad del sentido (felicidad, religión, servicio).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre que le da sentido a nuestra vida (familia, estudio, comunidad) y registramos nuestra respuesta en el cuaderno con argumentos personales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos el SENTIDO DE LA EXISTENCIA: Dasein (Heidegger, ser-ahi), ser-en-el-mundo, cuestionar el ser, variabilidad (felicidad, religión, servicio), para buscar propósito. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En parejas escribimos una reflexión personal sobre el sentido de nuestra existencia y como lo encontramos, socializando en clase con participación sincera y respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre el sentido de la existencia? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la busqueda de sentido como compromiso de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la busqueda de sentido como compromiso de vida personal y comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el concepto de Dasein, ser-en-el-mundo y la variabilidad del sentido.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe reflexiones personales sobre el sentido de su existencia con argumentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El sentido de la vida: existir y buscar propósito.',
      'Analizamos el sentido y propósito de la existencia desde la filosofía de Heidegger.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Símbolo, mito y religión en la experiencia humana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2
      AND titulo='Símbolo, mito y religión en la experiencia humana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
      'Símbolo, mito y religión en la experiencia humana',
      'Símbolo como elemento que representa conceptos abstractos (Cassirer: animal simbólico), mito como narrativa alegorica que explica el mundo (Manco Kapac, Thor) y religión como sistema de creencias sobre lo divino.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un símbolo o mito de nuestra cultura (wiphala, chakana, Manco Kapac) y registramos que significa para nuestra comunidad en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos SIMBOLO, MITO Y RELIGION: símbolo (Cassirer, animal simbólico), mito (narrativa alegorica, Manco Kapac), religión (creencias), para dar sentido al mundo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un catalogo ilustrado de símbolos, mitos y prácticas religiosas de nuestra comunidad con su significado, socializando en clase con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre símbolo, mito y religión? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos los símbolos y mitos como portadores de sentido cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora los símbolos, mitos y religión como portadores de sentido cultural propio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el símbolo, el mito y la religión como formas de comprensión humana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora catalogos ilustrados de símbolos, mitos y prácticas de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Símbolos, mitos y religión: como damos sentido al mundo.',
      'Analizamos el símbolo, el mito y la religión como formas de comprensión humana.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Técnica, ciencia y cultura: creaciones humanas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2
      AND titulo='Técnica, ciencia y cultura: creaciones humanas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
      'Técnica, ciencia y cultura: creaciones humanas',
      'Técnica (métodos y herramientas, Galileo), ciencia (conocimiento organizado, empirico y racional) y cultura (manifestaciones materiales y subjetivas: lenguaje, creencias, arte, religión) como creaciones humanas fundamentales.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una creación técnica, científica o cultural de nuestra comunidad (agricultura, medicina, danza) y registramos que nos revela sobre el ser humano en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos TECNICA, CIENCIA Y CULTURA: técnica (métodos, Galileo), ciencia (empirico, racional), cultura (subjetiva, creencias), para comprender las creaciones humanas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual sobre técnica, ciencia y cultura con ejemplos de Bolivia (quipus, Tiwanaku, danzas) y lo socializamos con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre técnica, ciencia y cultura? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos las creaciones humanas como expresión de nuestra capacidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las creaciones humanas como expresión de nuestra capacidad y diversidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la técnica, la ciencia y la cultura como creaciones humanas fundamentales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre técnica, ciencia y cultura con ejemplos de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que creamos: técnica, ciencia y cultura humana.',
      'Analizamos la técnica, la ciencia y la cultura como creaciones del ser humano.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Cuerpo, corporalidad e identidad: problemas de género
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2
      AND titulo='Cuerpo, corporalidad e identidad: problemas de género';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
      'Cuerpo, corporalidad e identidad: problemas de género',
      'Cuerpo y corporalidad (movimiento, sensación, emoción), identidad corporal (cultura, experiencias, contexto social) y problemas de género en la filosofía: exclusión histórica de mujeres y crítica feminista (Simone de Beauvoir).',
      3, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre como nuestra cultura define el cuerpo y el género (roles, expectativas) y registramos dos ejemplos en el cuaderno con análisis crítico. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos CUERPO, CORPORALIDAD E IDENTIDAD: cuerpo (necesidades), corporalidad (movimiento), identidad (cultura), género (Beauvoir, feminismo), para comprender. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un informe sobre un problema de género en nuestra comunidad aplicando conceptos filosóficos (libertad, inclusión) y lo socializamos con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre cuerpo, identidad y género? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la equidad de género como compromiso ético y filosófico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la equidad de género como compromiso ético y filosófico en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la corporalidad, la identidad y los problemas de género en filosofía.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora informes sobre problemas de género aplicando conceptos filosóficos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestro cuerpo y nuestra identidad: género y filosofía.',
      'Analizamos la corporalidad, la identidad y los problemas de género en filosofía.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Antropología filosófica boliviana: colonialismo y descolonización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2
      AND titulo='Antropología filosófica boliviana: colonialismo y descolonización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
      'Antropología filosófica boliviana: colonialismo y descolonización',
      'Condición colonial en Bolivia (dominación cultural, imposición religiosa, conciencia colonial, explotación) y descolonización (reversión, plurinacionalidad, autonomía, liberación cultural, Constitución 2009).',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una expresión de colonialismo en nuestra comunidad (racismo, exclusión) y registramos como podemos descolonizarla en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos COLONIALISMO Y DESCOLONIZACION: condición colonial (dominación, religión), descolonización (reversión, plurinacionalidad, Constitución 2009), para liberar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos una infografía sobre el proceso de descolonización en Bolivia (cultural, politico, economico) y los desafios actuales, socializando con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre colonialismo y descolonización? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la descolonización como proceso continuo y personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la descolonización como proceso continuo y personal en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la condición colonial y el proceso de descolonización en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora infografías sobre descolonización en Bolivia con desafios actuales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Colonialismo y descolonización en Bolivia: nuestra historia.',
      'Analizamos la condición colonial y el proceso de descolonización en Bolivia.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Plurinacionalidad, autonomías y pueblo indígena en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=2
      AND titulo='Plurinacionalidad, autonomías y pueblo indígena en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',2,
      'Plurinacionalidad, autonomías y pueblo indígena en Bolivia',
      'Plurinacionalidad como reconocimiento de multiples naciones en un territorio (Const. 2009), autonomías indígenas, pueblo indígena y su participación politica, y la construcción del Estado Plurinacional desde la filosofía.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un pueblo indígena de nuestra región y registramos como participa en la vida politica del Estado Plurinacional en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la PLURINACIONALIDAD: multiples naciones, Const. 2009, autonomías indígenas, pueblo indígena, participación politica, para comprender el Estado Plurinacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa de Bolivia con sus pueblos indígenas y autonomías, analizando como se construye la plurinacionalidad, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la plurinacionalidad? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la plurinacionalidad como compromiso con la diversidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la plurinacionalidad como compromiso con la diversidad y la justicia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la plurinacionalidad, las autonomías y el pueblo indígena en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas de Bolivia con pueblos indígenas y autonomías con análisis.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas naciones, un Estado: la plurinacionalidad boliviana.',
      'Analizamos la plurinacionalidad, las autonomías y el pueblo indígena en Bolivia.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Tamayo, Arguedas y Reinaga: respuestas al hombre boliviano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=3
      AND titulo='Tamayo, Arguedas y Reinaga: respuestas al hombre boliviano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',3,
      'Tamayo, Arguedas y Reinaga: respuestas al hombre boliviano',
      'Respuestas filosóficas al problema del hombre boliviano: Franz Tamayo (energia nacional, pedagogia propia), Alcides Arguedas (análisis del hombre boliviano, psicología de razas) y Fausto Reinaga (indianismo, Revolución India).',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos cual filósofo (Tamayo, Arguedas, Reinaga) nos parece mas relevante para entender Bolivia hoy y registramos por que con dos razones en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las RESPUESTAS FILOSOFICAS: Tamayo (energia nacional, pedagogia), Arguedas (psicología de razas), Reinaga (indianismo, Revolución India), para entender. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un cuadro comparativo de los tres filósofos con sus conceptos clave y propuestas para Bolivia, socializando en clase con participación analitica y crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la plurinacionalidad? ¿Como lo aprendi? ¿Para que sirve? ¿Que dificultades tuve? Asumimos la plurinacionalidad como compromiso con la diversidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el pensamiento boliviano como compromiso con nuestra identidad y futuro.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las respuestas de Tamayo, Arguedas y Reinaga al problema del hombre boliviano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos sobre Tamayo, Arguedas y Reinaga con conceptos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar al boliviano: Tamayo, Arguedas y Reinaga.',
      'Analizamos las respuestas de tres filósofos bolivianos al problema del hombre boliviano.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ivanovic, chacha-warmi y equidad de género en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=3
      AND titulo='Ivanovic, chacha-warmi y equidad de género en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',3,
      'Ivanovic, chacha-warmi y equidad de género en Bolivia',
      'Emma Ivanovic (interculturalidad, lenguaje, semiotica), principio chacha-warmi (complementariedad hombre-mujer), equidad de género en Bolivia (Constitución 2009, Art. 14) y desafios contemporaneos de género.',
      2, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos como se vive el principio chacha-warmi (complementariedad) en nuestra familia o comunidad y registramos un ejemplo concreto en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos IVANOVIC Y CHACHA-WARMI: Ivanovic (interculturalidad, lenguaje), chacha-warmi (complementariedad), Constitución 2009 (Art. 14), para construir equidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos una poesia sobre la identidad cultural boliviana y el chacha-warmi, con un dibujo de su esencia, socializando con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Ivanovic y chacha-warmi? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la equidad de género como compromiso con el Vivir Bien. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la equidad de género como compromiso con el Vivir Bien y la complementariedad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la interculturalidad de Ivanovic, el chacha-warmi y la equidad de género en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora poesias y dibujos sobre chacha-warmi e identidad cultural boliviana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Chacha-warmi: complementariedad y equidad en Bolivia.',
      'Analizamos la interculturalidad de Ivanovic, el chacha-warmi y la equidad de género.',
      'cultural',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ser humano y contexto histórico en Latinoamérica: la colonia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=3
      AND titulo='Ser humano y contexto histórico en Latinoamérica: la colonia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',3,
      'Ser humano y contexto histórico en Latinoamérica: la colonia',
      'Comprensión del ser humano durante la colonia: influencia religiosa (cristianismo, Santo Tomás), pensamiento jerarquico (europeos, criollos, mestizos, indígenas), eurocentrismo y paternalismo colonial en América Latina.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Leemos un texto de un cronista colonial sobre los indígenas y analizamos como los describia, registrando nuestros comentarios críticos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos el SER HUMANO COLONIAL: religión (cristianismo, Tomas de Aquino), jerarquía (europeos, criollos, indígenas), eurocentrismo, Las Casas, para comprender. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un análisis crítico de un texto colonial sobre los indígenas contrastandolo con la visión de Las Casas, socializando en clase con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre el ser humano colonial? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el análisis crítico como herramienta contra el eurocentrismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el análisis crítico como herramienta contra el eurocentrismo y la discriminación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la visión del ser humano en la colonia, el eurocentrismo y el papel de Las Casas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora análisis críticos de textos coloniales contrastando con visiones humanistas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El ser humano bajo la colonia: jerarquías y eurocentrismo.',
      'Analizamos la comprensión del ser humano durante la epoca colonial en Latinoamérica.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Colonialismo, descolonización y Controversia de Valladolid
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=3
      AND titulo='Colonialismo, descolonización y Controversia de Valladolid';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',3,
      'Colonialismo, descolonización y Controversia de Valladolid',
      'Colonialismo en América Latina (politico, economico, cultural), proceso de descolonización (Bolivar, San Martin) y la Controversia de Valladolid (1551): Las Casas vs Sepulveda sobre la humanidad de los indígenas.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre que argumento (Las Casas: humanos con derechos vs Sepulveda: inferiores) nos parece mas justo y registramos por que en el cuaderno con argumentos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos COLONIALISMO Y VALLADOLID: colonialismo (politico, economico), descolonización (Bolivar, San Martin), Valladolid 1551 (Las Casas, Sepulveda), para comprender. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos una infografía sobre la descolonización en Bolivia (cultural, politico, economico) y los desafios actuales, socializando en clase con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Valladolid y descolonización? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la defensa de los derechos humanos como compromiso eterno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la defensa de los derechos humanos como compromiso eterno y universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el colonialismo, la descolonización y la Controversia de Valladolid de 1551.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora infografías sobre descolonización y desafios actuales con análisis crítico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'¿Son humanos los indígenas? la Controversia de Valladolid.',
      'Analizamos el colonialismo, la descolonización y el debate de Valladolid de 1551.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ética y moral: principios, individuo y sociedad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=3
      AND titulo='Ética y moral: principios, individuo y sociedad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',3,
      'Ética y moral: principios, individuo y sociedad',
      'Ética (reflexión filosófica sobre normas) y moral (normas sociales), diferencias clave, individualismo (autonomía, libertad) vs colectivismo (solidaridad, bien comun) y su impacto en la convivencia.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un dilema ético de nuestra vida (copiar, mentir) y analizamos que nos dictan la moral y la ética, registrando ambas perspectivas en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos ETICA Y MORAL: moral (normas, costumbres), ética (reflexión filosófica), individualismo (autonomía), colectivismo (bien comun), para decidir lo correcto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos analizamos un dilema ético de nuestra comunidad desde el individualismo y el colectivismo, elaborando un cuadro con ambas perspectivas, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre ética y moral? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la reflexión ética como guia de nuestras decisiones cotidianas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la reflexión ética como guia de sus decisiones cotidianas y comunitarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la ética, la moral, el individualismo y el colectivismo y sus diferencias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros de análisis de dilemas éticos desde individualismo y colectivismo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ética y moral: como decidimos lo correcto en sociedad.',
      'Analizamos la ética, la moral y la relación entre individuo y sociedad.',
      'investigativa',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Objetivismo, subjetivismo y relativismo moral
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=3
      AND titulo='Objetivismo, subjetivismo y relativismo moral';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',3,
      'Objetivismo, subjetivismo y relativismo moral',
      'Tres perspectivas sobre la moral: objetivismo (valores universales, razón), subjetivismo (moral individual, emociones) y relativismo (moral cultural, tolerancia), con sus caracteristicas, desafios y ejemplos.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos a cual perspectiva moral (objetivismo, subjetivismo, relativismo) nos acercamos mas y registramos por que con un ejemplo de nuestra vida en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las PERSPECTIVAS MORALES: objetivismo (valores universales), subjetivismo (moral individual), relativismo (moral cultural), para comprender el debate ético. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un cartel con una propuesta de acción sobre un problema ético de nuestra comunidad desde una perspectiva moral, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las perspectivas morales? ¿Como lo aprendi? ¿Para que sirve? ¿Que dificultades tuve? Asumimos el respeto por las diferencias morales como base de convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el respeto por las diferencias morales como base de la convivencia armonica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el objetivismo, subjetivismo y relativismo moral y sus caracteristicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora carteles con propuestas de acción sobre problemas éticos comunitarios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'¿Hay verdades morales universales? tres perspectivas.',
      'Analizamos el objetivismo, subjetivismo y relativismo moral y sus diferencias.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Debates éticos contemporaneos: diversidad, género y multiculturalismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=3
      AND titulo='Debates éticos contemporaneos: diversidad, género y multiculturalismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',3,
      'Debates éticos contemporaneos: diversidad, género y multiculturalismo',
      'Debates éticos contemporaneos: igualdad (justicia social, equidad sustantiva), género (discriminación laboral, violencia, expectativas) y multiculturalismo (convivencia en diversidad, derechos colectivos vs individuales).',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un debate ético de nuestra comunidad (discriminación, exclusión) y registramos como la igualdad o el multiculturalismo podrian resolverlo en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los DEBATES ETICOS: igualdad (justicia social, equidad), género (discriminación, violencia), multiculturalismo (diversidad, derechos), para convivir. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos una propuesta de acción sobre un problema ético de nuestra comunidad (género, discriminación) desde una perspectiva moral, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los debates éticos contemporaneos? ¿Como lo aprendi? ¿Para que sirve? ¿Que dificultades tuve? Asumimos la diversidad como riqueza y equidad como compromiso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la diversidad como riqueza y la equidad como compromiso ético y social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los debates éticos sobre igualdad, género y multiculturalismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora propuestas de acción sobre problemas éticos comunitarios con perspectiva moral.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Convivir en diversidad: igualdad, género y multiculturalismo.',
      'Analizamos los debates éticos contemporaneos sobre diversidad, género y multiculturalismo.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ciencia, tecnología e inteligencia artificial: dilemas éticos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=3
      AND titulo='Ciencia, tecnología e inteligencia artificial: dilemas éticos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',3,
      'Ciencia, tecnología e inteligencia artificial: dilemas éticos',
      'Dilemas éticos de la ciencia y tecnología: inteligencia artificial (responsabilidad, automatización, sesgos, superinteligencia), cambio climatico (responsabilidad individual vs colectiva, justicia climatica) y sus desafios.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre como usamos la IA en nuestra vida (estudios, redes) y registramos un beneficio y un riesgo en el cuaderno con ejemplos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los DILEMAS ETICOS: IA (responsabilidad, automatización, sesgos), cambio climatico (responsabilidad, justicia climatica), para usar tecnología con ética. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos creamos una guia con 10 reglas para usar la IA de manera responsable en nuestra vida estudiantil, socializando en clase con participación comprometida y crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los dilemas éticos de la tecnología? ¿Como lo aprendi? ¿Para que sirve? ¿Que dificultades tuve? Asumimos el uso responsable de la tecnología como compromiso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el uso responsable de la tecnología como compromiso ético y personal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los dilemas éticos de la IA, la tecnología y el cambio climatico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Crea guias con reglas para el uso responsable de la IA en la vida estudiantil.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La ética del futuro: IA, tecnología y cambio climatico.',
      'Analizamos los dilemas éticos de la IA, la tecnología y el cambio climatico.',
      'investigativa',6,'tecnológicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

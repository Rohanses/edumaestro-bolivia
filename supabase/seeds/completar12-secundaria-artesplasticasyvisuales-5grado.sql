-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Artes Plásticas y Visuales · 5° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 5to año de escolaridad, Artes Plásticas y Visuales, Educación Secundaria Comunitaria Productiva (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El dibujo técnico volumétrico para la producción tridimensional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1
      AND titulo='El dibujo técnico volumétrico para la producción tridimensional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',1,
      'El dibujo técnico volumétrico para la producción tridimensional',
      'Comprensión del dibujo técnico volumétrico aplicado a la producción tridimensional y la interpretación del contexto.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos cómo un objeto tridimensional del contexto puede representarse y luego producirse a partir de su dibujo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el DIBUJO TÉCNICO VOLUMÉTRICO como la representación que hace posible la PRODUCCIÓN TRIDIMENSIONAL; interpreta el contexto y comunica la forma, las medidas y el volumen de un objeto para que pueda fabricarse o construirse. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el dibujo volumétrico de un objeto del contexto pensado para su producción. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del dibujo volumétrico? ¿Cómo lo relacioné con la producción? ¿Para qué sirve? ¿Qué me costó? Comprendemos el dibujo como base de la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Proyecta con precisión y sentido productivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el dibujo volumétrico para la producción tridimensional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora el dibujo volumétrico de un objeto para su producción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del plano al objeto',
      'El dibujo volumétrico para la producción tridimensional.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La investigación y el glosario del quinto año
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1
      AND titulo='La investigación y el glosario del quinto año';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',1,
      'La investigación y el glosario del quinto año',
      'Aplicación de técnicas de investigación y elaboración del glosario del área para el año de escolaridad.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Investigamos términos técnicos de la geometría descriptiva y el diseño editorial y los organizamos con su definición. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la INVESTIGACIÓN reúne información de fuentes confiables, y el GLOSARIO recopila los términos del año; ambos consolidan el lenguaje técnico de la geometría descriptiva, el diseño editorial y la figura humana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el glosario del año con veinte términos técnicos del dibujo y el diseño. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí a investigar? ¿Cómo organicé el glosario? ¿Para qué sirve? ¿Qué término aprendí? Comprendemos el valor del lenguaje técnico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Investiga con rigor y organiza con método.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas de investigación y la función del glosario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora el glosario técnico del año.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Investigar y nombrar el arte',
      'Técnicas de investigación y glosario del año.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los fundamentos de la geometría descriptiva
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1
      AND titulo='Los fundamentos de la geometría descriptiva';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',1,
      'Los fundamentos de la geometría descriptiva',
      'Comprensión de la geometría descriptiva y de la representación de objetos mediante proyecciones.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Proyectamos un objeto sobre planos y descubrimos cómo se obtiene su representación desde distintos puntos de vista. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la GEOMETRÍA DESCRIPTIVA como la disciplina que representa objetos tridimensionales en el plano mediante PROYECCIONES; permite conocer la forma real de un objeto a partir de sus vistas y es la base del dibujo técnico y arquitectónico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos las proyecciones de un objeto sencillo sobre los planos de proyección. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la geometría descriptiva? ¿Cómo proyecté el objeto? ¿Para qué sirve? ¿Qué me costó? Comprendemos cómo se representa el espacio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con precisión y razonamiento espacial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los fundamentos de la geometría descriptiva y las proyecciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora las proyecciones de un objeto sobre los planos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Representar el espacio en el plano',
      'Fundamentos de la geometría descriptiva.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema diédrico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1
      AND titulo='El sistema diédrico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',1,
      'El sistema diédrico',
      'Aplicación del sistema diédrico para representar objetos mediante sus vistas en dos planos.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Representamos un objeto en el sistema diédrico obteniendo su vista de alzado y de planta sobre dos planos perpendiculares. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el SISTEMA DIÉDRICO como el método que representa un objeto sobre dos planos perpendiculares, el horizontal y el vertical, obteniendo la PLANTA y el ALZADO; permite conocer con exactitud las medidas y la forma real del objeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la planta y el alzado de un objeto sencillo en el sistema diédrico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del sistema diédrico? ¿Cómo obtuve las vistas? ¿Para qué sirve? ¿Qué me costó? Comprendemos la representación por vistas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con exactitud y método.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el sistema diédrico de representación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Representa un objeto obteniendo su planta y su alzado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos planos, una forma',
      'El sistema diédrico de representación.',
      'productiva',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema triédrico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1
      AND titulo='El sistema triédrico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',1,
      'El sistema triédrico',
      'Aplicación del sistema triédrico para representar objetos con sus tres vistas principales.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Representamos un objeto obteniendo sus tres vistas, alzado, planta y perfil, y comprobamos su correspondencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el SISTEMA TRIÉDRICO como la ampliación del diédrico con un tercer plano, que añade la vista de PERFIL a la planta y el alzado; las tres vistas se relacionan entre sí y describen por completo la forma del objeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos las tres vistas de un objeto en el sistema triédrico verificando su correspondencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del sistema triédrico? ¿Cómo relacioné las tres vistas? ¿Para qué sirve? ¿Qué me costó? Comprendemos la descripción completa de un objeto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con rigor y verifica la correspondencia de sus vistas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el sistema triédrico y sus tres vistas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Representa las tres vistas de un objeto y verifica su correspondencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres vistas de un objeto',
      'El sistema triédrico de representación.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El diseño editorial y la maquetación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1
      AND titulo='El diseño editorial y la maquetación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',1,
      'El diseño editorial y la maquetación',
      'Comprensión del diseño editorial y la maquetación de afiches, dípticos, trípticos y revistas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos revistas y trípticos e identificamos cómo se distribuyen el texto, las imágenes y los espacios en la página. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el DISEÑO EDITORIAL como la organización de textos e imágenes en publicaciones como AFICHES, DÍPTICOS, TRÍPTICOS y REVISTAS; la MAQUETACIÓN distribuye los elementos con retículas, márgenes y jerarquía para lograr claridad y equilibrio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la maquetación de un díptico o tríptico sobre un tema de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del diseño editorial? ¿Cómo maqueté la página? ¿Para qué sirve la retícula? ¿Qué me costó? Comprendemos la organización de una publicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Organiza la información con claridad y sentido estético.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el diseño editorial y la maquetación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora la maquetación de un díptico o tríptico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ordenar la página',
      'El diseño editorial y la maquetación.',
      'creativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La producción de papelería
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1
      AND titulo='La producción de papelería';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',1,
      'La producción de papelería',
      'Producción de papelería aplicando el diseño editorial a piezas de uso institucional y comunitario.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos piezas de papelería, como tarjetas, hojas membretadas y sobres, e identificamos sus elementos comunes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la PAPELERÍA como el conjunto de piezas impresas de una organización, tarjetas, hojas membretadas, sobres y carpetas; su diseño coherente, con logotipo, colores y tipografía constantes, refuerza la identidad y facilita la comunicación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un conjunto básico de papelería para una organización o proyecto de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la papelería? ¿Cómo mantuve la coherencia? ¿Para qué sirve? ¿Qué me costó? Comprendemos el diseño aplicado a la comunicación institucional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con coherencia y cuidado del detalle.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la producción de papelería en el diseño editorial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un conjunto de papelería con identidad coherente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diseño para el día a día',
      'La producción de papelería para el diseño editorial.',
      'productiva',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El pirograbado como técnica de impresión
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1
      AND titulo='El pirograbado como técnica de impresión';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',1,
      'El pirograbado como técnica de impresión',
      'Aplicación del pirograbado como técnica artística de impresión sobre materiales naturales.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos ejemplos de pirograbado y practicamos con seguridad el trazo controlado sobre una superficie de prueba. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el PIROGRABADO como la técnica que dibuja sobre madera, cuero u otros materiales mediante el calor de una punta metálica; controlando la temperatura y el tiempo se obtienen líneas y sombras; requiere precaución y cuidado de la seguridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pieza de pirograbado con un motivo de nuestra cultura sobre un material adecuado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del pirograbado? ¿Cómo controlé el trazo? ¿Para qué sirve la seguridad? ¿Qué me costó? Comprendemos una técnica que dibuja con calor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con seguridad, precaución y precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el pirograbado como técnica de impresión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una pieza de pirograbado con un motivo cultural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar con calor',
      'El pirograbado como técnica de impresión.',
      'creativa',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La antropometría y las proporciones del cuerpo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=2
      AND titulo='La antropometría y las proporciones del cuerpo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',2,
      'La antropometría y las proporciones del cuerpo',
      'Comprensión de la antropometría como estudio de las proporciones del cuerpo humano.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Medimos las partes del cuerpo y comparamos sus relaciones con la altura total para descubrir proporciones constantes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la ANTROPOMETRÍA como el estudio de las medidas y proporciones del cuerpo humano; establece que la altura equivale a un número de veces la cabeza, y que existen relaciones constantes entre las partes, base para representar la figura con veracidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un cuadro de las proporciones del cuerpo humano a partir de nuestras mediciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la antropometría? ¿Cómo medí las proporciones? ¿Para qué sirve? ¿Qué me sorprendió? Comprendemos las proporciones del cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa y mide con rigor y objetividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la antropometría y las proporciones del cuerpo humano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un cuadro de proporciones a partir de mediciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las medidas del cuerpo',
      'La antropometría y las proporciones del cuerpo.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El canon ideal de la figura humana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=2
      AND titulo='El canon ideal de la figura humana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',2,
      'El canon ideal de la figura humana',
      'Aplicación del canon ideal de la figura humana femenina y masculina en sus distintas vistas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Trazamos la figura humana usando la cabeza como unidad de medida, dividiendo la altura en el número de cabezas del canon. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el CANON IDEAL como la proporción de referencia de la figura humana, que suele medir entre siete y ocho cabezas de altura; se aplica a la figura FEMENINA y MASCULINA en sus vistas de FRENTE, PERFIL y POSTERIOR para lograr equilibrio y veracidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el dibujo de la figura humana aplicando el canon ideal en una de sus vistas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del canon? ¿Cómo usé la cabeza como medida? ¿Para qué sirve? ¿Qué me costó? Comprendemos la proporción ideal de la figura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Representa la figura humana con proporción y respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el canon ideal de la figura humana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Dibuja la figura humana aplicando el canon ideal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El modelo de proporción',
      'El canon ideal de la figura humana.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La figura humana en movimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=2
      AND titulo='La figura humana en movimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',2,
      'La figura humana en movimiento',
      'Representación de la figura humana en movimiento captando su dinamismo y equilibrio.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos y hacemos bocetos rápidos de compañeros en distintas poses de movimiento, captando su línea de acción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la FIGURA HUMANA EN MOVIMIENTO se representa a partir de la LÍNEA DE ACCIÓN, que expresa la dirección y el dinamismo de la pose; el eje de equilibrio, la torsión y las proporciones se mantienen aunque el cuerpo se flexione. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una serie de bocetos de la figura humana en distintas poses de movimiento. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la figura en movimiento? ¿Cómo capté la línea de acción? ¿Para qué sirve? ¿Qué me costó? Comprendemos la representación del cuerpo dinámico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa con agilidad y representa con expresividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la representación de la figura humana en movimiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora bocetos de la figura humana en distintas poses.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cuerpo en acción',
      'La figura humana en movimiento.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La valoración tonal de la figura humana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=2
      AND titulo='La valoración tonal de la figura humana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',2,
      'La valoración tonal de la figura humana',
      'Aplicación de la valoración tonal para dar volumen a la figura humana con luces y sombras.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos cómo la luz incide sobre una figura y ubicamos sus zonas de luz, penumbra y sombra antes de valorarla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la VALORACIÓN TONAL de la figura humana como la aplicación de luces y sombras que le dan VOLUMEN; se identifican la luz, el medio tono, la sombra propia y la sombra proyectada, y se representan con gradaciones que modelan el cuerpo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el dibujo valorado de una figura humana aplicando luces y sombras. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la valoración tonal? ¿Cómo ubiqué las sombras? ¿Para qué sirve? ¿Qué me costó? Comprendemos cómo dar volumen a la figura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con dedicación para lograr volumen y realismo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la valoración tonal de la figura humana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Valora una figura humana con luces y sombras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dar volumen al cuerpo',
      'La valoración tonal de la figura humana.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La caricatura de la figura humana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=2
      AND titulo='La caricatura de la figura humana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',2,
      'La caricatura de la figura humana',
      'Creación de caricaturas de la figura humana exagerando rasgos y proporciones con respeto.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Identificamos el rasgo o la proporción más característica de una figura y la exageramos manteniendo el parecido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la CARICATURA de la figura humana como la representación que EXAGERA los rasgos y las proporciones del cuerpo con sentido del humor, conservando el parecido y el respeto; es un recurso expresivo y crítico muy usado en la ilustración. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la caricatura de un personaje exagerando su figura con respeto. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la caricatura? ¿Cómo exageré la figura? ¿Para qué sirve? ¿Qué me costó? Comprendemos un recurso expresivo de la ilustración. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Usa el humor con respeto y sin ofender.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la caricatura de la figura humana como recurso expresivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una caricatura de la figura humana con respeto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Exagerar el cuerpo',
      'La caricatura de la figura humana.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La figura humana en el ámbito comunitario
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=2
      AND titulo='La figura humana en el ámbito comunitario';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',2,
      'La figura humana en el ámbito comunitario',
      'Representación de la figura humana en escenas de la vida y el trabajo comunitario.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos escenas de trabajo, fiesta o vida cotidiana de nuestra comunidad y elegimos una para representar la figura humana en acción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la REPRESENTACIÓN de la figura humana se aplica a DIVERSOS ÁMBITOS SOCIOCOMUNITARIOS: el trabajo, las fiestas, el deporte y la vida cotidiana; integrar la figura en su contexto expresa la identidad y las vivencias de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una composición con figuras humanas en una escena de la vida de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al representar la comunidad? ¿Cómo integré las figuras? ¿Para qué sirve? ¿Qué escena elegí? Comprendemos el arte como registro de la vida comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora y representa las vivencias de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la representación de la figura humana en contextos comunitarios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una composición con figuras humanas en una escena comunitaria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cuerpo en la comunidad',
      'La figura humana en escenas comunitarias.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La psicología del color
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=2
      AND titulo='La psicología del color';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',2,
      'La psicología del color',
      'Comprensión de la psicología del color y de las sensaciones y significados que transmiten los colores.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Asociamos colores con emociones y situaciones, y comparamos qué significa cada color en distintos contextos culturales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la PSICOLOGÍA DEL COLOR como el estudio de las sensaciones y significados que los colores transmiten: el rojo la energía, el azul la calma, el verde la naturaleza; estos significados varían según el CONTEXTO cultural y se aprovechan en el arte y el diseño. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un mapa de la psicología del color con las sensaciones que transmite cada color y un ejemplo de uso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la psicología del color? ¿Cómo asocié color y emoción? ¿Para qué sirve? ¿Qué me sorprendió? Comprendemos el poder expresivo del color. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Emplea el color con intención y sensibilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la psicología del color y sus significados según el contexto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un mapa de la psicología del color y sus usos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los colores y las emociones',
      'La psicología del color en diferentes contextos.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La pintura al óleo: técnicas y aplicaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=2
      AND titulo='La pintura al óleo: técnicas y aplicaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',2,
      'La pintura al óleo: técnicas y aplicaciones',
      'Aplicación de las técnicas básicas de la pintura al óleo para crear obras con color y volumen.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Practicamos la aplicación del óleo por capas, la mezcla en la paleta y el empaste, observando su lento secado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la PINTURA AL ÓLEO como una técnica de secado lento que permite mezclar en la tela, trabajar por capas y lograr transiciones suaves y empastes; sus aplicaciones abarcan el retrato, el paisaje y la figura humana con gran riqueza de color. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pequeña obra al óleo, o con una técnica que lo simule, aplicando capas y mezclas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del óleo? ¿Cómo trabajé por capas? ¿Para qué sirve su secado lento? ¿Qué me costó? Comprendemos una técnica pictórica de gran tradición. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con paciencia y sensibilidad cromática.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas y aplicaciones de la pintura al óleo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una obra aplicando capas y mezclas al óleo o su simulación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar con óleo',
      'La pintura al óleo, sus técnicas y aplicaciones.',
      'creativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los artistas plásticos nacionales del dibujo y la pintura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=3
      AND titulo='Los artistas plásticos nacionales del dibujo y la pintura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',3,
      'Los artistas plásticos nacionales del dibujo y la pintura',
      'Reconocimiento de los artistas plásticos nacionales del dibujo y la pintura y de sus aportes.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Investigamos la vida y la obra de artistas bolivianos del dibujo y la pintura y comentamos qué temas abordaron. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que los ARTISTAS PLÁSTICOS NACIONALES del DIBUJO y la PINTURA, como Guzmán de Rojas, Arturo Borda, María Luisa Pacheco y otros, expresaron la identidad, el paisaje y las luchas de Bolivia; conocer su obra fortalece el aprecio por el arte nacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una ficha de un artista nacional del dibujo o la pintura con su obra y su aporte. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estos artistas? ¿Cómo expresaron a Bolivia? ¿Para qué sirve conocerlos? ¿Cuál me gustó? Valoramos el arte nacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora y difunde el arte de los artistas de su país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el aporte de los artistas nacionales del dibujo y la pintura.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Documenta a un artista nacional y su aporte al arte.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Maestros del pincel',
      'Artistas nacionales del dibujo y la pintura.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los artistas nacionales de la arquitectura y la escultura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=3
      AND titulo='Los artistas nacionales de la arquitectura y la escultura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',3,
      'Los artistas nacionales de la arquitectura y la escultura',
      'Reconocimiento de los artistas nacionales de la arquitectura y la escultura y de sus obras.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Investigamos obras de arquitectura y escultura de artistas bolivianos y comentamos su presencia en las ciudades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que los ARTISTAS NACIONALES de la ARQUITECTURA y la ESCULTURA dieron forma a monumentos, edificios y obras públicas que expresan la identidad y la memoria del país; su obra convive con nosotros en plazas, edificios y espacios públicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una ficha de una obra arquitectónica o escultórica nacional con su autor y su significado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estos artistas? ¿Dónde vi sus obras? ¿Para qué sirve conocerlos? ¿Cuál me impresionó? Valoramos el arte que habita nuestras ciudades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora el patrimonio arquitectónico y escultórico de su país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el aporte de los artistas nacionales de la arquitectura y la escultura.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Documenta una obra arquitectónica o escultórica nacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Maestros del volumen',
      'Artistas nacionales de la arquitectura y la escultura.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La apreciación del arte de los pueblos de la región
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=3
      AND titulo='La apreciación del arte de los pueblos de la región';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',3,
      'La apreciación del arte de los pueblos de la región',
      'Apreciación e interpretación del arte de los pueblos originarios y campesinos de la región.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos manifestaciones artísticas de los pueblos originarios y campesinos de nuestra región e interpretamos su significado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el ARTE DE LOS PUEBLOS ORIGINARIOS Y CAMPESINOS de la región, en sus tejidos, cerámicas, danzas y pinturas, expresa su cosmovisión, su historia y su identidad; apreciarlo e interpretarlo con respeto fortalece el diálogo intercultural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una apreciación escrita e ilustrada de una manifestación artística de los pueblos de nuestra región. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí a apreciar? ¿Cómo interpreté el arte de mi región? ¿Para qué sirve? ¿Qué me gustó? Valoramos el arte de los pueblos de nuestra región. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Aprecia y respeta el arte de los pueblos de su región.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la apreciación e interpretación del arte de los pueblos de la región.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una apreciación de una manifestación artística de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El arte de nuestra región',
      'Apreciación del arte de los pueblos de la región.',
      'cultural',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los museos como espacios de arte
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=3
      AND titulo='Los museos como espacios de arte';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',3,
      'Los museos como espacios de arte',
      'Reconocimiento de los museos de arte más reconocidos de Bolivia y de su función cultural.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Investigamos qué museos de arte existen en Bolivia y qué obras y colecciones resguardan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que los MUSEOS son espacios que conservan, investigan y exhiben el patrimonio artístico; en Bolivia, museos como el Nacional de Arte y otros resguardan obras de distintas épocas; visitarlos, presencial o virtualmente, acerca a las personas al arte. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una guía de un museo de arte de Bolivia con sus obras destacadas y su ubicación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de los museos? ¿Qué resguardan? ¿Para qué sirven? ¿Cuál me gustaría visitar? Comprendemos el papel de los museos en el arte. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora los museos como espacios de conservación del arte.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la función de los museos de arte de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una guía de un museo de arte del país.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Guardianes del arte',
      'Los museos de arte de Bolivia y su función.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La escultura de la figura humana en arcilla y yeso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=3
      AND titulo='La escultura de la figura humana en arcilla y yeso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',3,
      'La escultura de la figura humana en arcilla y yeso',
      'Aplicación de técnicas de escultura de la figura humana en arcilla y yeso.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Modelamos una figura humana sencilla en arcilla partiendo de una estructura y cuidando las proporciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la ESCULTURA DE LA FIGURA HUMANA como la creación de su forma en tres dimensiones; en ARCILLA se modela añadiendo material sobre una estructura, y en YESO se puede vaciar o tallar; ambas requieren respetar el canon y las proporciones del cuerpo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una escultura sencilla de la figura humana en arcilla o yeso respetando sus proporciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la escultura de la figura? ¿Cómo cuidé las proporciones? ¿Para qué sirve la estructura? ¿Qué me costó? Comprendemos la escultura del cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con dedicación y respeto por las proporciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la escultura de la figura humana en arcilla y yeso.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una escultura de la figura humana respetando sus proporciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Esculpir el cuerpo',
      'La escultura de la figura humana en arcilla y yeso.',
      'productiva',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La escultura con alambre y papel maché
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=3
      AND titulo='La escultura con alambre y papel maché';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',3,
      'La escultura con alambre y papel maché',
      'Aplicación de técnicas escultóricas con alambre y papel maché para crear figuras con materiales del contexto.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Construimos la estructura de una figura con alambre y la recubrimos con papel maché para darle volumen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la ESCULTURA con ALAMBRE, que forma la estructura o el gesto de una figura, y con PAPEL MACHÉ, que la recubre y da volumen con papel y engrudo; son técnicas económicas y accesibles que aprovechan materiales del contexto y el reciclaje. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una figura con estructura de alambre recubierta de papel maché. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estas técnicas? ¿Cómo construí la estructura? ¿Para qué sirve reutilizar materiales? ¿Qué me costó? Comprendemos la escultura con materiales accesibles. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Aprovecha los materiales del contexto con creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la escultura con alambre y papel maché.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una figura con alambre y papel maché.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Esculpir con lo que hay',
      'La escultura con alambre y papel maché.',
      'productiva',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El modelado para emprendimientos socioculturales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=3
      AND titulo='El modelado para emprendimientos socioculturales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',3,
      'El modelado para emprendimientos socioculturales',
      'Aplicación del modelado y las artes aplicadas para generar emprendimientos socioculturales.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos qué objetos artísticos y artesanales podríamos producir y ofrecer como un emprendimiento en nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el MODELADO y las ARTES APLICADAS pueden dar lugar a EMPRENDIMIENTOS SOCIOCULTURALES: la producción de piezas decorativas, artesanías y objetos útiles con identidad genera ingresos, valora los saberes y fortalece la cultura de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una propuesta de emprendimiento sociocultural con un producto artístico, su proceso y su valor. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí sobre el emprendimiento? ¿Cómo uní arte y utilidad? ¿Para qué sirve? ¿Qué propuse? Comprendemos el arte como fuente de sustento y cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Emprende con creatividad y valora los saberes de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el modelado y las artes aplicadas como emprendimiento sociocultural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una propuesta de emprendimiento con un producto artístico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del arte al emprendimiento',
      'El modelado para emprendimientos socioculturales.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La exposición de arte del quinto año
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=3
      AND titulo='La exposición de arte del quinto año';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','5°',3,
      'La exposición de arte del quinto año',
      'Organización de una exposición que reúne y presenta las obras del año.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Seleccionamos y rotulamos nuestras obras del año y planificamos su exhibición en el espacio de la escuela. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la EXPOSICIÓN presenta al público las obras del año; requiere seleccionar los trabajos, rotularlos con título y técnica, ordenarlos con criterio y preparar un recorrido para los visitantes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Montamos la exposición del curso con las obras del año, sus fichas y un recorrido para la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al exponer? ¿Cómo seleccioné mis obras? ¿Para qué sirve mostrarlas? ¿Qué mejoraría? Celebramos el trabajo artístico del año. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora su producción y la comparte con orgullo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la organización de una exposición de arte.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Organiza y monta una exposición con las obras del año.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Compartimos nuestro arte',
      'Organización de una exposición de arte.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

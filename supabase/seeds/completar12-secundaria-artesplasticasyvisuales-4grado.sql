-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Artes Plásticas y Visuales · 4° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 4to año de escolaridad, Artes Plásticas y Visuales, Educación Secundaria Comunitaria Productiva (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El dibujo técnico volumétrico y la producción tecnológica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=1
      AND titulo='El dibujo técnico volumétrico y la producción tecnológica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',1,
      'El dibujo técnico volumétrico y la producción tecnológica',
      'Comprensión del dibujo técnico volumétrico aplicado a la producción tecnológica del contexto.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos piezas y productos tecnológicos y descubrimos cómo se representa su volumen en el papel. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el DIBUJO TÉCNICO VOLUMÉTRICO como la representación de objetos en tres dimensiones sobre el plano; permite comprender y producir piezas y objetos tecnológicos, mostrando su forma, sus caras y su volumen de manera comprensible. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el dibujo volumétrico de un objeto tecnológico sencillo mostrando sus tres dimensiones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del dibujo volumétrico? ¿Cómo representé el volumen? ¿Para qué sirve en la producción? ¿Qué me costó? Comprendemos el dibujo al servicio de la tecnología. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Proyecta con precisión y sentido productivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el dibujo técnico volumétrico y su aplicación productiva.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora el dibujo volumétrico de un objeto tecnológico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Representar el volumen',
      'El dibujo técnico volumétrico y la producción.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La investigación y el glosario del cuarto año
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=1
      AND titulo='La investigación y el glosario del cuarto año';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',1,
      'La investigación y el glosario del cuarto año',
      'Aplicación de técnicas de investigación y elaboración del glosario del área para el año de escolaridad.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Investigamos términos técnicos del dibujo volumétrico y el diseño y los organizamos con su definición e imagen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la INVESTIGACIÓN reúne información de fuentes confiables y la organiza, y el GLOSARIO recopila los términos del año; ambos consolidan el lenguaje técnico del dibujo volumétrico, la perspectiva y el diseño. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el glosario del año con veinte términos del dibujo volumétrico y el diseño gráfico. (Producción)','1 período') RETURNING id INTO v_prod_id;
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
-- T1 · Los cuerpos geométricos y su representación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=1
      AND titulo='Los cuerpos geométricos y su representación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',1,
      'Los cuerpos geométricos y su representación',
      'Reconocimiento de los cuerpos geométricos y de su representación en el dibujo técnico.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos y manipulamos cuerpos geométricos y descubrimos sus caras, aristas y vértices antes de representarlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos los CUERPOS GEOMÉTRICOS: los POLIEDROS, como el cubo y la pirámide, limitados por caras planas, y los REDONDOS, como el cilindro, el cono y la esfera; se representan mostrando sus caras visibles y ocultas con las líneas normalizadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la representación de tres cuerpos geométricos señalando sus caras, aristas y vértices. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de los cuerpos geométricos? ¿Cómo los representé? ¿Para qué sirve conocerlos? ¿Cuál me costó? Comprendemos las formas tridimensionales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa y representa las formas con precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los cuerpos geométricos y su representación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Representa cuerpos geométricos con sus elementos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las formas del espacio',
      'Los cuerpos geométricos y su representación.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema isométrico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=1
      AND titulo='El sistema isométrico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',1,
      'El sistema isométrico',
      'Aplicación del sistema isométrico para representar objetos en tres dimensiones con un solo criterio de medida.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Representamos un objeto sencillo en perspectiva isométrica ubicando sus tres ejes a la misma inclinación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el SISTEMA ISOMÉTRICO como una perspectiva axonométrica en la que los tres ejes forman ángulos iguales de 120 grados y se mide igual en cada uno; representa el volumen de forma clara y proporcionada, sin deformar las medidas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la representación isométrica de un objeto del contexto con sus medidas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del sistema isométrico? ¿Cómo ubiqué los ejes? ¿Para qué sirve? ¿Qué me costó? Comprendemos una forma clara de mostrar el volumen. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con precisión y método.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el sistema isométrico de representación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Representa un objeto en perspectiva isométrica con sus medidas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ver los tres lados por igual',
      'El sistema isométrico de representación.',
      'productiva',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los sistemas dimétrico y trimétrico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=1
      AND titulo='Los sistemas dimétrico y trimétrico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',1,
      'Los sistemas dimétrico y trimétrico',
      'Aplicación de los sistemas dimétrico y trimétrico como variantes de la representación axonométrica.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Comparamos la representación de un mismo objeto en isométrico, dimétrico y trimétrico y observamos sus diferencias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos los sistemas DIMÉTRICO, en el que dos ejes comparten la misma escala y uno difiere, y TRIMÉTRICO, en el que los tres ejes tienen escalas distintas; ofrecen vistas más naturales del objeto según la intención de la representación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la representación de un objeto en sistema dimétrico o trimétrico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estos sistemas? ¿En qué se diferencian del isométrico? ¿Para qué sirven? ¿Cuál me costó? Comprendemos las variantes de la axonometría. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Elige el sistema adecuado según la intención.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los sistemas dimétrico y trimétrico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Representa un objeto en sistema dimétrico o trimétrico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Otras formas de axonometría',
      'Los sistemas dimétrico y trimétrico.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La perspectiva caballera y militar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=1
      AND titulo='La perspectiva caballera y militar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',1,
      'La perspectiva caballera y militar',
      'Aplicación de la perspectiva caballera y militar para representar objetos con profundidad.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Representamos un objeto en perspectiva caballera manteniendo su frente real y proyectando la profundidad en diagonal. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la PERSPECTIVA CABALLERA, que conserva la cara frontal en verdadera magnitud y proyecta la profundidad en diagonal, y la MILITAR, que conserva la planta; ambas dan sensación de volumen y se usan en el dibujo técnico y arquitectónico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la representación de un objeto en perspectiva caballera con su profundidad proyectada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estas perspectivas? ¿Cómo proyecté la profundidad? ¿Para qué sirven? ¿Qué me costó? Comprendemos otras formas de mostrar el volumen. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Representa con precisión y sentido espacial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la perspectiva caballera y militar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Representa un objeto en perspectiva caballera.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dar profundidad al dibujo',
      'La perspectiva caballera y militar.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El diseño de logotipos: estilos y clasificación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=1
      AND titulo='El diseño de logotipos: estilos y clasificación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',1,
      'El diseño de logotipos: estilos y clasificación',
      'Comprensión del diseño de logotipos, sus estilos y su clasificación según su forma.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos logotipos conocidos y los clasificamos según sean de texto, de símbolo o combinados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el LOGOTIPO como el signo gráfico que identifica una marca u organización; se CLASIFICA en logotipo de texto, isotipo de símbolo, imagotipo combinado e isologo integrado; su ESTILO debe ser simple, memorable y coherente con lo que representa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Diseñamos un logotipo para una organización o proyecto de nuestra comunidad definiendo su tipo y estilo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del logotipo? ¿Cómo lo clasifiqué? ¿Para qué sirve? ¿Qué me costó? Comprendemos el diseño de marcas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Diseña con originalidad, síntesis y coherencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el diseño de logotipos, sus estilos y su clasificación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña un logotipo definiendo su tipo y su estilo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La marca en una imagen',
      'Diseño de logotipos, estilos y clasificación.',
      'creativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La aplicación de logotipos en la identidad corporativa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=1
      AND titulo='La aplicación de logotipos en la identidad corporativa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',1,
      'La aplicación de logotipos en la identidad corporativa',
      'Aplicación del logotipo a los distintos elementos de la identidad corporativa.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos cómo un mismo logotipo aparece en tarjetas, carteles y productos, y comprobamos la coherencia entre ellos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la IDENTIDAD CORPORATIVA como el conjunto coherente de aplicaciones del logotipo en tarjetas, papelería, carteles, redes y productos; el uso constante de colores, tipografías y proporciones construye el reconocimiento de la marca. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la aplicación de nuestro logotipo en al menos tres elementos de identidad corporativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la identidad corporativa? ¿Cómo mantuve la coherencia? ¿Para qué sirve? ¿Qué me costó? Comprendemos cómo se construye una marca. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con coherencia y cuidado del detalle.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la aplicación del logotipo en la identidad corporativa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica un logotipo en elementos de identidad corporativa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La marca en todas partes',
      'Aplicación del logotipo en la identidad corporativa.',
      'productiva',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El dibujo artístico y la identidad cultural
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=2
      AND titulo='El dibujo artístico y la identidad cultural';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',2,
      'El dibujo artístico y la identidad cultural',
      'Aplicación del dibujo artístico como expresión de la identidad cultural y la comunidad.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Dialogamos sobre qué rasgos de nuestra identidad cultural podríamos expresar mediante el dibujo artístico. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el DIBUJO ARTÍSTICO puede expresar la IDENTIDAD CULTURAL de una comunidad al representar sus rostros, sus vestimentas, sus paisajes y sus costumbres; el artista comunica pertenencia y valores a través de la composición y la técnica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un dibujo artístico que exprese un rasgo de la identidad cultural de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al expresar la identidad? ¿Cómo la representé? ¿Para qué sirve? ¿Qué elegí mostrar? Comprendemos el arte como expresión de pertenencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora y expresa la identidad cultural de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el dibujo artístico como expresión de la identidad cultural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea un dibujo que expresa un rasgo de la identidad cultural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar nuestra identidad',
      'El dibujo artístico y la identidad cultural.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El rostro humano en vistas: frente, perfil y tres cuartos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=2
      AND titulo='El rostro humano en vistas: frente, perfil y tres cuartos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',2,
      'El rostro humano en vistas: frente, perfil y tres cuartos',
      'Construcción del rostro humano masculino y femenino en sus vistas de frente, perfil y tres cuartos.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos las proporciones del rostro y trazamos sus ejes guía para ubicar los ojos, la nariz y la boca. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la CONSTRUCCIÓN DEL ROSTRO HUMANO a partir de un óvalo y ejes guía que ubican los rasgos según cánones de proporción; se representa de FRENTE, de PERFIL y de TRES CUARTOS, ajustando la posición de los rasgos en cada vista. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el dibujo de un rostro en sus tres vistas aplicando los ejes de proporción. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del rostro? ¿Cómo ubiqué los rasgos? ¿Para qué sirven los ejes? ¿Cuál vista me costó? Comprendemos la construcción del rostro humano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa con atención y representa con proporción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la construcción del rostro humano en sus vistas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Dibuja un rostro de frente, perfil y tres cuartos con proporción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar el rostro',
      'El rostro humano en sus distintas vistas.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El retrato y el autorretrato
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=2
      AND titulo='El retrato y el autorretrato';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',2,
      'El retrato y el autorretrato',
      'Creación de un retrato y un autorretrato aplicando la proporción y la expresión del rostro.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos nuestro rostro en un espejo y el de un compañero, y captamos sus rasgos característicos antes de dibujar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el RETRATO como la representación del rostro de una persona buscando su parecido y su carácter, y el AUTORRETRATO como el retrato de uno mismo; ambos requieren proporción, observación atenta y captar la expresión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un retrato de un compañero y un autorretrato aplicando la proporción del rostro. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del retrato? ¿Cómo capté el parecido? ¿Para qué sirve? ¿Qué me costó? Comprendemos la representación de las personas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa y representa a las personas con respeto y atención.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el retrato y el autorretrato y su técnica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea un retrato y un autorretrato con proporción y expresión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi rostro y el de los demás',
      'El retrato y el autorretrato.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La caricatura del rostro
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=2
      AND titulo='La caricatura del rostro';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',2,
      'La caricatura del rostro',
      'Creación de caricaturas del rostro exagerando rasgos con sentido del humor y respeto.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Identificamos el rasgo más característico de un rostro y lo exageramos manteniendo el parecido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la CARICATURA como la representación del rostro que EXAGERA los rasgos más característicos con sentido del humor; conserva el parecido y el respeto por la persona, y es un recurso expresivo y crítico del dibujo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la caricatura de un personaje conociendo y exagerando su rasgo más característico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la caricatura? ¿Cómo exageré el rasgo? ¿Para qué sirve el humor gráfico? ¿Qué me costó? Comprendemos un recurso expresivo del dibujo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Usa el humor con respeto y sin ofender a las personas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la caricatura como recurso expresivo del rostro.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una caricatura exagerando un rasgo con respeto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Exagerar con gracia',
      'La caricatura del rostro.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las técnicas básicas de la acuarela
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=2
      AND titulo='Las técnicas básicas de la acuarela';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',2,
      'Las técnicas básicas de la acuarela',
      'Aplicación de las técnicas básicas de la acuarela para lograr transparencias y degradados.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Practicamos la aguada, la humedad sobre húmedo y sobre seco, y observamos las transparencias y los degradados que producen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la ACUARELA como una pintura al agua TRANSPARENTE; sus TÉCNICAS BÁSICAS son la aguada plana, el HÚMEDO SOBRE HÚMEDO, que difumina, y el HÚMEDO SOBRE SECO, que define bordes; el blanco lo aporta el papel, no la pintura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una carta de técnicas básicas de acuarela con degradados y transparencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la acuarela? ¿Cómo logré las transparencias? ¿Para qué sirven las técnicas? ¿Cuál me costó? Comprendemos el manejo de esta pintura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con delicadeza y paciencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas básicas de la acuarela.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica las técnicas básicas de la acuarela en degradados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar con agua y color',
      'Técnicas básicas de la acuarela.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La combinación de técnicas en acuarela
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=2
      AND titulo='La combinación de técnicas en acuarela';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',2,
      'La combinación de técnicas en acuarela',
      'Aplicación de la combinación de técnicas de acuarela para enriquecer la expresión de una obra.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Combinamos en un mismo trabajo la aguada, el húmedo sobre húmedo, la reserva de blancos y detalles a pincel seco. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la COMBINACIÓN DE TÉCNICAS en acuarela enriquece la obra: se reservan los blancos, se aplican fondos con húmedo sobre húmedo, se definen detalles con húmedo sobre seco y se añaden texturas; el orden y el control del agua son claves. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pequeña obra en acuarela que combine al menos tres técnicas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al combinar técnicas? ¿Cómo reservé los blancos? ¿Para qué sirve combinarlas? ¿Qué me costó? Comprendemos la riqueza de la acuarela. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Planifica su obra y trabaja con orden.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la combinación de técnicas en acuarela.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una obra en acuarela combinando varias técnicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Unir técnicas para crear',
      'Combinación de técnicas en acuarela.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La acuarela en las vivencias de la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=2
      AND titulo='La acuarela en las vivencias de la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',2,
      'La acuarela en las vivencias de la comunidad',
      'Creación de obras en acuarela que reflejan las vivencias, los rostros y los paisajes de la comunidad.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Elegimos una vivencia, un rostro o un paisaje de nuestra comunidad que quisiéramos representar en acuarela. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la ACUARELA se aplica a TEMÁTICAS VARIADAS que reflejan las VIVENCIAS de la comunidad, como rostros, paisajes, animales y vegetales; la elección del tema y de la paleta transmite el sentir y la identidad del lugar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una obra en acuarela sobre una vivencia o un paisaje de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al pintar la comunidad? ¿Cómo elegí el tema? ¿Para qué sirve? ¿Qué transmití? Comprendemos el arte como registro de la vida comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora y representa las vivencias de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la aplicación de la acuarela a temáticas de la comunidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una obra en acuarela sobre una vivencia de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar lo que vivimos',
      'La acuarela aplicada a las vivencias de la comunidad.',
      'creativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La acuarela por la inclusión y la diversidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=2
      AND titulo='La acuarela por la inclusión y la diversidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',2,
      'La acuarela por la inclusión y la diversidad',
      'Creación de composiciones en acuarela que promueven la inclusión y rechazan el racismo y la discriminación.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Dialogamos sobre situaciones de discriminación y qué mensaje de inclusión podríamos transmitir con una obra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el ARTE puede promover la INCLUSIÓN y la DIVERSIDAD y rechazar el racismo y la discriminación; una composición en acuarela puede representar la unidad en la diferencia, la igualdad y el respeto entre las personas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una composición en acuarela con un mensaje de inclusión y rechazo a la discriminación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí sobre la inclusión? ¿Cómo la representé? ¿Para qué sirve el arte con este mensaje? ¿Qué propuse? Comprendemos el arte que promueve la igualdad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Rechaza la discriminación y promueve la inclusión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte como medio para promover la inclusión y la diversidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una composición en acuarela con un mensaje de inclusión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar la igualdad',
      'La acuarela por la inclusión y la diversidad.',
      'creativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La arquitectura y la escultura originarias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=3
      AND titulo='La arquitectura y la escultura originarias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',3,
      'La arquitectura y la escultura originarias',
      'Reconocimiento de la arquitectura y la escultura de las culturas originarias de nuestro contexto.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos construcciones y esculturas de las culturas originarias de nuestra región e identificamos sus formas y materiales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que las CULTURAS ORIGINARIAS desarrollaron una ARQUITECTURA adaptada a su entorno, con piedra, adobe y paja, y una ESCULTURA con sentido religioso y simbólico; ambas expresan su cosmovisión y su relación con la naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una ficha ilustrada de una obra arquitectónica o escultórica originaria de nuestro contexto. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de este arte? ¿Cómo se adaptó al entorno? ¿Para qué sirve conocerlo? ¿Qué me impresionó? Valoramos el arte de las culturas originarias. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora el arte y la cosmovisión de las culturas originarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la arquitectura y la escultura de las culturas originarias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Documenta una obra originaria de su contexto y su significado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Construir y esculpir con identidad',
      'La arquitectura y la escultura originarias.',
      'cultural',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los tejidos y la cerámica originarios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=3
      AND titulo='Los tejidos y la cerámica originarios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',3,
      'Los tejidos y la cerámica originarios',
      'Reconocimiento de los tejidos y la cerámica de las culturas originarias como expresiones de identidad.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos tejidos y cerámicas originarias e identificamos sus iconografías, colores y significados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que los TEJIDOS y la CERÁMICA originarios conservan saberes ancestrales; sus iconografías, colores y formas transmiten la cosmovisión, la historia y la identidad de cada pueblo, y son un patrimonio vivo que se sigue produciendo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una reproducción de una iconografía textil o cerámica originaria con una ficha de su significado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estos textiles y cerámicas? ¿Qué transmiten sus iconografías? ¿Para qué sirve conservarlos? ¿Qué me gustó? Valoramos estos saberes ancestrales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora los saberes textiles y cerámicos de sus pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los tejidos y la cerámica originarios como expresión de identidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Reproduce una iconografía originaria y explica su significado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hilos y barro con historia',
      'Los tejidos y la cerámica originarios.',
      'cultural',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El arte plumario y la cestería de los pueblos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=3
      AND titulo='El arte plumario y la cestería de los pueblos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',3,
      'El arte plumario y la cestería de los pueblos',
      'Reconocimiento del arte plumario, las máscaras y la cestería de los pueblos como expresiones artísticas.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos piezas de arte plumario, máscaras y cestería de los pueblos e identificamos sus materiales y usos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el ARTE PLUMARIO, las MÁSCARAS y la CESTERÍA de los pueblos, especialmente de tierras bajas, emplean materiales naturales como plumas, fibras y semillas; se usan en danzas, rituales y la vida cotidiana, y expresan identidad y habilidad artesanal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pieza sencilla de cestería o una máscara inspirada en las expresiones de los pueblos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estas expresiones? ¿Cómo usan los materiales naturales? ¿Para qué sirven? ¿Qué me gustó? Valoramos el arte de los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora el arte y la habilidad artesanal de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte plumario, las máscaras y la cestería de los pueblos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una pieza de cestería o una máscara inspirada en los pueblos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El arte de las manos',
      'El arte plumario, las máscaras y la cestería.',
      'cultural',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El arte colonial en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=3
      AND titulo='El arte colonial en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',3,
      'El arte colonial en Bolivia',
      'Reconocimiento del arte colonial en Bolivia y de la fusión de las tradiciones europea y originaria.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos templos, pinturas y esculturas coloniales de Bolivia e identificamos elementos europeos y originarios. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el ARTE COLONIAL en Bolivia como el que surgió tras la conquista, al servicio de la Iglesia; fusionó la técnica europea con la mano y la sensibilidad de los artistas originarios, dando lugar a templos, pinturas y tallas de estilo propio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una ficha de una obra colonial boliviana identificando sus elementos europeos y originarios. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del arte colonial? ¿Cómo se fusionaron las tradiciones? ¿Para qué sirve conocerlo? ¿Qué me impresionó? Comprendemos el arte del período colonial. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Analiza el arte con sentido crítico e histórico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte colonial boliviano y su fusión cultural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Analiza una obra colonial identificando sus elementos culturales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El encuentro de dos mundos',
      'El arte colonial en Bolivia.',
      'investigativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El barroco mestizo boliviano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=3
      AND titulo='El barroco mestizo boliviano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',3,
      'El barroco mestizo boliviano',
      'Reconocimiento del barroco mestizo como estilo propio del arte colonial andino.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos las fachadas y retablos del barroco mestizo e identificamos los motivos andinos, como el sol, las aves y las plantas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el BARROCO MESTIZO como el estilo que floreció en las iglesias del altiplano y los valles; sobre las formas recargadas del barroco europeo, los artistas andinos incorporaron motivos propios, sirenas, soles, aves y plantas nativas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una reproducción de un detalle del barroco mestizo destacando sus motivos andinos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del barroco mestizo? ¿Qué motivos andinos reconocí? ¿Para qué sirve conocerlo? ¿Qué me gustó? Valoramos un estilo artístico propio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Se identifica con el arte propio de su territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el barroco mestizo como estilo del arte colonial andino.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Reproduce un detalle del barroco mestizo con sus motivos andinos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un barroco con rostro andino',
      'El barroco mestizo boliviano.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El modelado de máscaras y bustos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=3
      AND titulo='El modelado de máscaras y bustos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',3,
      'El modelado de máscaras y bustos',
      'Aplicación del modelado para crear máscaras y bustos vinculados a las artes originarias y el contexto.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Planificamos una máscara o un busto inspirado en las expresiones de nuestra cultura y elegimos los materiales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el MODELADO de MÁSCARAS y BUSTOS crea formas tridimensionales del rostro y la figura; se parte de una estructura, se añade el material, se definen los rasgos y se decoran; en Bolivia, las máscaras tienen gran valor en las danzas y rituales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una máscara o un busto modelado inspirado en las expresiones de nuestra cultura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del modelado de rostros? ¿Cómo definí los rasgos? ¿Para qué sirven las máscaras? ¿Qué me costó? Comprendemos la escultura del rostro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con dedicación y valora las expresiones de su cultura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el modelado de máscaras y bustos y su valor cultural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una máscara o un busto inspirado en su cultura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rostros con volumen',
      'El modelado de máscaras y bustos.',
      'productiva',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los títeres y el arte textil del contexto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=3
      AND titulo='Los títeres y el arte textil del contexto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',3,
      'Los títeres y el arte textil del contexto',
      'Elaboración de títeres y objetos textiles como artesanías productivas del contexto y las artes originarias.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Diseñamos un títere o un objeto textil sencillo inspirado en las artesanías y las historias de nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que los TÍTERES y el ARTE TEXTIL son ARTESANÍAS PRODUCTIVAS que unen creatividad y utilidad; el títere da vida a personajes para narrar, y el textil produce objetos con iconografía propia; ambos fortalecen las artes originarias y pueden generar ingresos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un títere o un objeto textil inspirado en las artesanías de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al crear artesanías? ¿Cómo uní arte y utilidad? ¿Para qué sirven? ¿Qué me costó? Comprendemos el arte productivo del contexto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora las artesanías como expresión y sustento de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los títeres y el arte textil como artesanías productivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea un títere o un objeto textil inspirado en su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Arte que se usa',
      'Los títeres y el arte textil del contexto.',
      'productiva',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La exposición de arte del cuarto año
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='4°' AND trimestre=3
      AND titulo='La exposición de arte del cuarto año';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','4°',3,
      'La exposición de arte del cuarto año',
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

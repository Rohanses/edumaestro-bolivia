-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Artes Plásticas y Visuales · 6° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 6to año de escolaridad, Artes Plásticas y Visuales, Educación Secundaria Comunitaria Productiva (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El dibujo arquitectónico y sus proyectos comunitarios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1
      AND titulo='El dibujo arquitectónico y sus proyectos comunitarios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',1,
      'El dibujo arquitectónico y sus proyectos comunitarios',
      'Comprensión del dibujo arquitectónico como herramienta para crear proyectos aplicados a la comunidad.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos planos de construcciones de nuestra comunidad y descubrimos qué información brindan para levantarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el DIBUJO ARQUITECTÓNICO como la representación técnica de edificaciones que permite proyectar espacios; en la COMUNIDAD sirve para diseñar viviendas, plazas y equipamientos que respondan a las necesidades y el contexto de las personas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el croquis de un proyecto arquitectónico sencillo que responda a una necesidad de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del dibujo arquitectónico? ¿Cómo respondí a una necesidad? ¿Para qué sirve? ¿Qué me costó? Comprendemos el dibujo al servicio de la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Proyecta pensando en las necesidades de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el dibujo arquitectónico y sus proyectos comunitarios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora el croquis de un proyecto arquitectónico para su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar para construir',
      'El dibujo arquitectónico y sus proyectos comunitarios.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La investigación y el glosario del sexto año
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1
      AND titulo='La investigación y el glosario del sexto año';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',1,
      'La investigación y el glosario del sexto año',
      'Aplicación de técnicas de investigación y elaboración del glosario del área para el año de escolaridad.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Investigamos términos del dibujo arquitectónico y el diseño digital y los organizamos con su definición. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la INVESTIGACIÓN reúne información de fuentes confiables, y el GLOSARIO recopila los términos del año; ambos consolidan el lenguaje técnico del dibujo arquitectónico, el diseño digital y la historia del arte. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el glosario del año con veinte términos técnicos del área. (Producción)','1 período') RETURNING id INTO v_prod_id;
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
-- T1 · Las escalas gráficas en el dibujo arquitectónico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1
      AND titulo='Las escalas gráficas en el dibujo arquitectónico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',1,
      'Las escalas gráficas en el dibujo arquitectónico',
      'Aplicación de las escalas gráficas para representar edificaciones en su proporción real.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Reducimos las medidas reales de un espacio a una escala y comprobamos que las proporciones se mantienen en el dibujo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la ESCALA como la relación entre las medidas del dibujo y las reales; las ESCALAS GRÁFICAS, como 1:50 o 1:100, permiten representar edificaciones grandes en el papel manteniendo sus proporciones, indispensables en el plano arquitectónico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el plano a escala de un espacio conocido aplicando una escala gráfica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de las escalas? ¿Cómo mantuve las proporciones? ¿Para qué sirven? ¿Qué me costó? Comprendemos cómo representar lo grande en el papel. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con exactitud y proporción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las escalas gráficas en el dibujo arquitectónico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora el plano a escala de un espacio conocido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar a escala',
      'Las escalas gráficas en el dibujo arquitectónico.',
      'productiva',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La planta arquitectónica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1
      AND titulo='La planta arquitectónica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',1,
      'La planta arquitectónica',
      'Comprensión y elaboración de la planta arquitectónica como vista superior de una edificación.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Interpretamos la planta de una vivienda e identificamos sus ambientes, sus muros, sus puertas y ventanas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la PLANTA ARQUITECTÓNICA como la vista superior de una edificación cortada horizontalmente; muestra la distribución de los ambientes, los muros, las puertas y las ventanas con su simbología, y es el plano fundamental de todo proyecto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la planta arquitectónica de una vivienda sencilla con su distribución y simbología. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la planta? ¿Cómo distribuí los ambientes? ¿Para qué sirve? ¿Qué me costó? Comprendemos el plano fundamental de la arquitectura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Proyecta espacios con criterio funcional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la planta arquitectónica y su simbología.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora la planta de una vivienda sencilla.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La vista desde arriba',
      'La planta arquitectónica.',
      'productiva',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las fachadas y los cortes arquitectónicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1
      AND titulo='Las fachadas y los cortes arquitectónicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',1,
      'Las fachadas y los cortes arquitectónicos',
      'Comprensión y elaboración de las fachadas y los cortes como vistas complementarias del proyecto.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Comparamos la planta con la fachada y el corte de una edificación y descubrimos qué muestra cada vista. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la FACHADA como la vista frontal o lateral de una edificación, que muestra su aspecto exterior, y el CORTE como la vista de su interior al seccionarla verticalmente, que muestra las alturas y los niveles; ambos complementan la planta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la fachada y un corte de la vivienda cuya planta dibujamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de fachadas y cortes? ¿Qué muestra cada vista? ¿Para qué sirven? ¿Qué me costó? Comprendemos las vistas del proyecto arquitectónico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Representa con precisión y visión espacial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las fachadas y los cortes arquitectónicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora la fachada y un corte de una vivienda.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ver el frente y el interior',
      'Las fachadas y los cortes arquitectónicos.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las condiciones básicas de la obra arquitectónica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1
      AND titulo='Las condiciones básicas de la obra arquitectónica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',1,
      'Las condiciones básicas de la obra arquitectónica',
      'Comprensión de las condiciones básicas que debe cumplir una obra arquitectónica.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos una construcción del entorno y evaluamos si cumple con condiciones de solidez, función y estética. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos las CONDICIONES BÁSICAS de la obra arquitectónica: la FIRMEZA o solidez estructural, la UTILIDAD o función para la que se destina, y la BELLEZA o estética; toda obra debe además responder al contexto, el clima y los materiales disponibles. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la evaluación de una construcción de nuestro entorno según las condiciones básicas de la arquitectura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estas condiciones? ¿Cómo evalué la obra? ¿Para qué sirven? ¿Qué me costó? Comprendemos qué hace buena a una obra arquitectónica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Analiza las construcciones con criterio técnico y estético.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las condiciones básicas de la obra arquitectónica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Evalúa una construcción según las condiciones de la arquitectura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que toda obra necesita',
      'Condiciones básicas de la obra arquitectónica.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los símbolos y convenciones del plano arquitectónico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1
      AND titulo='Los símbolos y convenciones del plano arquitectónico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',1,
      'Los símbolos y convenciones del plano arquitectónico',
      'Reconocimiento de los símbolos y convenciones que permiten leer e interpretar un plano arquitectónico.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Interpretamos un plano identificando los símbolos de puertas, ventanas, muros, mobiliario e instalaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el PLANO ARQUITECTÓNICO usa SÍMBOLOS y CONVENCIONES normalizados para representar puertas, ventanas, muros, escaleras, mobiliario e instalaciones; conocerlos permite leer e interpretar cualquier plano de manera universal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una tabla de los símbolos arquitectónicos más frecuentes y los aplicamos en un plano sencillo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de los símbolos? ¿Cómo interpreté el plano? ¿Para qué sirven las convenciones? ¿Qué me costó? Comprendemos el lenguaje del plano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Interpreta con rigor y comunica con claridad técnica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los símbolos y convenciones del plano arquitectónico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica los símbolos arquitectónicos en un plano sencillo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El lenguaje del plano',
      'Símbolos y convenciones del plano arquitectónico.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La maqueta arquitectónica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1
      AND titulo='La maqueta arquitectónica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',1,
      'La maqueta arquitectónica',
      'Elaboración de una maqueta arquitectónica que representa un proyecto en tres dimensiones.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Convertimos las vistas de un proyecto en un modelo tridimensional a escala usando materiales sencillos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la MAQUETA ARQUITECTÓNICA como la representación tridimensional a escala de un proyecto; permite visualizar los volúmenes, los espacios y las relaciones entre las partes, y comunica la idea de forma comprensible para toda la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la maqueta de un proyecto arquitectónico sencillo a partir de sus planos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la maqueta? ¿Cómo pasé del plano al volumen? ¿Para qué sirve? ¿Qué me costó? Comprendemos la representación tridimensional del proyecto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Construye con precisión y aprovecha los materiales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la maqueta arquitectónica como representación tridimensional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora la maqueta de un proyecto a partir de sus planos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El proyecto en volumen',
      'La maqueta arquitectónica.',
      'productiva',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las artes gráficas y los emprendimientos sociales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2
      AND titulo='Las artes gráficas y los emprendimientos sociales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',2,
      'Las artes gráficas y los emprendimientos sociales',
      'Comprensión de las artes gráficas como base de emprendimientos sociales y procesos tecnológicos.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos emprendimientos de nuestro entorno y descubrimos cómo el diseño gráfico apoya su comunicación y sus ventas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que las ARTES GRÁFICAS impulsan EMPRENDIMIENTOS SOCIALES al crear marcas, empaques y publicidad; junto a los PROCESOS TECNOLÓGICOS de impresión y diseño digital, permiten producir y comunicar productos y servicios con identidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la propuesta gráfica básica, marca y publicidad, para un emprendimiento social de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del diseño para emprender? ¿Cómo apoya al emprendimiento? ¿Para qué sirve? ¿Qué propuse? Comprendemos el diseño como motor productivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Emprende con creatividad y sentido social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las artes gráficas como base de emprendimientos sociales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora la propuesta gráfica para un emprendimiento social.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diseñar para emprender',
      'Artes gráficas, procesos tecnológicos y emprendimientos.',
      'productiva',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El diseño digital de imagen
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2
      AND titulo='El diseño digital de imagen';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',2,
      'El diseño digital de imagen',
      'Aplicación de herramientas de edición digital para crear y modificar imágenes.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Editamos una imagen en una herramienta digital ajustando color, recorte y composición para un fin comunicativo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la EDICIÓN DIGITAL DE IMAGEN como el uso de programas para crear, retocar y componer imágenes; permite ajustar el color, el brillo, el recorte y combinar elementos; su uso ético exige respetar la autoría y no alterar la realidad con fines engañosos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una composición digital editando y combinando imágenes para un mensaje de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la edición digital? ¿Cómo compuse la imagen? ¿Para qué sirve usarla con ética? ¿Qué me costó? Comprendemos la creación digital de imágenes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Usa las herramientas digitales con ética y responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la edición digital de imagen y su uso ético.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una composición digital para un mensaje comunitario.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Crear y editar en pantalla',
      'Edición digital de imagen.',
      'productiva',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El dibujo artístico y los acontecimientos socioculturales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2
      AND titulo='El dibujo artístico y los acontecimientos socioculturales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',2,
      'El dibujo artístico y los acontecimientos socioculturales',
      'Aplicación del dibujo artístico para producir y socializar acontecimientos socioculturales de la comunidad.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Elegimos un acontecimiento sociocultural de nuestra comunidad, una fiesta, una feria o una conmemoración, para representarlo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el DIBUJO ARTÍSTICO puede PRODUCIR y SOCIALIZAR los ACONTECIMIENTOS SOCIOCULTURALES de la comunidad, registrando sus fiestas, ferias y luchas; el arte se vuelve memoria y voz colectiva que comparte lo que vive el pueblo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un dibujo artístico que represente y comunique un acontecimiento sociocultural de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al representar la comunidad? ¿Cómo socialicé el acontecimiento? ¿Para qué sirve? ¿Qué elegí? Comprendemos el arte como memoria colectiva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora y comunica los acontecimientos de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el dibujo artístico como registro sociocultural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea un dibujo que representa un acontecimiento de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar lo que vivimos juntos',
      'El dibujo artístico y los acontecimientos socioculturales.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El dibujo artístico por la despatriarcalización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2
      AND titulo='El dibujo artístico por la despatriarcalización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',2,
      'El dibujo artístico por la despatriarcalización',
      'Creación de obras que promueven la despatriarcalización y la igualdad entre mujeres y hombres.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Dialogamos sobre relaciones de desigualdad y qué imagen de igualdad podríamos transmitir con una obra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el ARTE puede promover la DESPATRIARCALIZACIÓN al representar relaciones de igualdad entre mujeres y hombres, cuestionar los estereotipos y visibilizar el aporte de las mujeres; una obra puede proponer nuevas formas de convivencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una obra que promueva la igualdad y cuestione los estereotipos de género. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí sobre la despatriarcalización? ¿Cómo la representé? ¿Para qué sirve el arte con este mensaje? ¿Qué propuse? Comprendemos el arte como promotor de igualdad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Promueve la igualdad entre mujeres y hombres.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte como medio para la despatriarcalización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una obra que promueve la igualdad de género.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar la igualdad',
      'El dibujo artístico por la despatriarcalización.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El dibujo artístico contra el racismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2
      AND titulo='El dibujo artístico contra el racismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',2,
      'El dibujo artístico contra el racismo',
      'Creación de obras que rechazan el racismo y valoran la diversidad de los pueblos.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Reflexionamos sobre situaciones de racismo y qué mensaje de respeto y diversidad podríamos transmitir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el ARTE puede rechazar el RACISMO y la discriminación al valorar la diversidad de los pueblos, representar la igualdad y visibilizar la riqueza de todas las culturas; una obra puede sensibilizar y promover el respeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una obra que rechace el racismo y valore la diversidad de los pueblos de Bolivia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí sobre el respeto? ¿Cómo lo representé? ¿Para qué sirve el arte con este mensaje? ¿Qué propuse? Comprendemos el arte que promueve el respeto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Rechaza el racismo y valora la diversidad cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte como medio para rechazar el racismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una obra que valora la diversidad y rechaza el racismo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar el respeto',
      'El dibujo artístico contra el racismo.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La pintura mural: técnica y proceso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2
      AND titulo='La pintura mural: técnica y proceso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',2,
      'La pintura mural: técnica y proceso',
      'Comprensión de la técnica y el proceso de la pintura mural como expresión artística comunitaria.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos murales de nuestro entorno y descubrimos qué preparación y técnica requiere pintar sobre una gran superficie. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la PINTURA MURAL como la que se realiza sobre muros y grandes superficies; su PROCESO incluye la preparación del muro, el boceto a escala, el traslado del diseño y la aplicación de la pintura; es un arte público y colectivo de fuerte impacto comunitario. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el proyecto de un mural para nuestra escuela con su boceto y su plan de trabajo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del mural? ¿Cómo se prepara? ¿Para qué sirve el arte público? ¿Qué me costó? Comprendemos la pintura mural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja en equipo y valora el arte público.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la técnica y el proceso de la pintura mural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora el proyecto de un mural con su boceto y plan.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar en grande',
      'La pintura mural: técnica y proceso.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El mural temático y decorativo en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2
      AND titulo='El mural temático y decorativo en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',2,
      'El mural temático y decorativo en la comunidad',
      'Creación de un mural temático o decorativo que embellece y comunica en la comunidad.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Definimos el tema y el lugar de un mural para nuestra escuela o comunidad y organizamos el trabajo colectivo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el MURAL TEMÁTICO transmite un mensaje sobre la identidad, la historia o los valores, y el DECORATIVO embellece un espacio; ambos se planifican con la comunidad, se ejecutan en equipo y transforman el entorno con arte. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Ejecutamos, sobre un soporte o muro autorizado, un mural temático o decorativo diseñado en grupo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al hacer el mural? ¿Cómo trabajamos en equipo? ¿Para qué sirve transformar el entorno? ¿Qué me costó? Comprendemos el arte que transforma la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Colabora y transforma su entorno con arte y compromiso.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el mural temático y decorativo como arte comunitario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Ejecuta en equipo un mural temático o decorativo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un mural para la comunidad',
      'El mural temático y decorativo comunitario.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La edición de video
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2
      AND titulo='La edición de video';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',2,
      'La edición de video',
      'Aplicación de técnicas básicas de edición de video para producir mensajes audiovisuales.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Editamos un video breve ordenando las tomas, agregando transiciones, texto y sonido para transmitir un mensaje. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la EDICIÓN DE VIDEO como el montaje de imágenes en movimiento para comunicar; incluye seleccionar y ordenar las tomas, aplicar transiciones, añadir texto y sonido, y exportar el resultado; es un lenguaje audiovisual de gran alcance. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un video breve sobre un tema de nuestra comunidad aplicando la edición básica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la edición de video? ¿Cómo ordené las tomas? ¿Para qué sirve? ¿Qué me costó? Comprendemos el lenguaje audiovisual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Comunica con responsabilidad a través del video.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas básicas de la edición de video.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un video breve sobre un tema de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Contar con imagen y movimiento',
      'Edición básica de video.',
      'productiva',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La historia contemporánea del arte en el contexto nacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3
      AND titulo='La historia contemporánea del arte en el contexto nacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',3,
      'La historia contemporánea del arte en el contexto nacional',
      'Comprensión de la historia contemporánea del arte y de sus manifestaciones en el contexto nacional.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos obras de arte contemporáneo boliviano y comentamos qué temas y técnicas nuevas presentan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la HISTORIA CONTEMPORÁNEA DEL ARTE abarca las manifestaciones de los últimos tiempos; en el CONTEXTO NACIONAL, artistas bolivianos exploran la identidad, la memoria y los problemas sociales con nuevos lenguajes, técnicas y soportes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una ficha de una obra o artista contemporáneo boliviano con su tema y su propuesta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del arte contemporáneo? ¿Qué temas aborda? ¿Para qué sirve conocerlo? ¿Qué me sorprendió? Comprendemos el arte de nuestro tiempo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Aprecia el arte contemporáneo de su país con apertura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la historia contemporánea del arte en el contexto nacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Documenta una obra o artista contemporáneo boliviano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El arte de nuestro tiempo',
      'Historia contemporánea del arte en el contexto nacional.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El arte moderno y las vanguardias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3
      AND titulo='El arte moderno y las vanguardias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',3,
      'El arte moderno y las vanguardias',
      'Reconocimiento del arte moderno y de las vanguardias artísticas que renovaron el arte del siglo XX.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos obras de distintas vanguardias y comentamos qué rompen respecto al arte anterior. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el ARTE MODERNO y las VANGUARDIAS como los movimientos que a inicios del siglo XX rompieron con la representación tradicional; el impresionismo, el cubismo, el surrealismo y la abstracción propusieron nuevas formas de ver y crear. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una ficha de una vanguardia artística con su propuesta y una obra representativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de las vanguardias? ¿Qué rompieron? ¿Para qué sirve conocerlas? ¿Cuál me gustó? Comprendemos la renovación del arte moderno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Se abre con respeto a las expresiones artísticas nuevas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte moderno y las vanguardias del siglo XX.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Documenta una vanguardia artística y su propuesta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Romper con la tradición',
      'El arte moderno y las vanguardias del siglo XX.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El arte contemporáneo y sus nuevos lenguajes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3
      AND titulo='El arte contemporáneo y sus nuevos lenguajes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',3,
      'El arte contemporáneo y sus nuevos lenguajes',
      'Reconocimiento del arte contemporáneo y de sus nuevos lenguajes y soportes.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos ejemplos de instalación, performance y arte digital y comentamos en qué se diferencian del arte tradicional. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el ARTE CONTEMPORÁNEO amplía los LENGUAJES y SOPORTES del arte: la instalación, la performance, el videoarte y el arte digital integran el espacio, el cuerpo y la tecnología, y priorizan la idea y la experiencia sobre la técnica tradicional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una propuesta de obra contemporánea, en formato de boceto o guion, con un nuevo lenguaje artístico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del arte contemporáneo? ¿Qué nuevos lenguajes usa? ¿Para qué sirven? ¿Qué me sorprendió? Comprendemos las nuevas formas de crear. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Explora nuevas formas de expresión con apertura y criterio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte contemporáneo y sus nuevos lenguajes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora la propuesta de una obra con un nuevo lenguaje artístico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuevas formas de crear',
      'El arte contemporáneo y sus nuevos lenguajes.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las expresiones culturales en el modelado y las artes aplicadas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3
      AND titulo='Las expresiones culturales en el modelado y las artes aplicadas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',3,
      'Las expresiones culturales en el modelado y las artes aplicadas',
      'Aplicación del modelado y las artes aplicadas para expresar las manifestaciones culturales de los pueblos.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Elegimos una manifestación cultural de nuestro pueblo, una danza, un mito o una festividad, para representarla en volumen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el MODELADO y las ARTES APLICADAS expresan las MANIFESTACIONES CULTURALES de los pueblos al representar sus danzas, personajes y símbolos en figuras, máscaras y objetos; conservan y difunden el patrimonio cultural en tres dimensiones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pieza modelada que represente una manifestación cultural de nuestro pueblo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al modelar la cultura? ¿Cómo la representé? ¿Para qué sirve? ¿Qué elegí? Valoramos las manifestaciones culturales de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora y difunde las manifestaciones culturales de su pueblo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el modelado y las artes aplicadas como expresión cultural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una pieza que representa una manifestación cultural de su pueblo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Modelar nuestra cultura',
      'El modelado y las artes aplicadas para las manifestaciones de los pueblos.',
      'productiva',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La orientación vocacional hacia las artes plásticas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3
      AND titulo='La orientación vocacional hacia las artes plásticas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',3,
      'La orientación vocacional hacia las artes plásticas',
      'Reflexión sobre la orientación vocacional hacia las artes plásticas y visuales y sus posibilidades.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Reflexionamos sobre nuestros intereses, habilidades y gustos artísticos y los relacionamos con posibles caminos de formación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la ORIENTACIÓN VOCACIONAL como el proceso de conocer los propios intereses y aptitudes para elegir un camino; en las ARTES PLÁSTICAS existen muchas vías, y descubrir la vocación requiere explorar, informarse y valorar las propias capacidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos nuestro perfil vocacional artístico con nuestros intereses, habilidades y una posible vía de formación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí sobre mi vocación? ¿Cómo reconocí mis habilidades? ¿Para qué sirve orientarse? ¿Qué descubrí? Comprendemos el valor de conocerse para decidir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Reflexiona sobre su futuro con honestidad y confianza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la orientación vocacional hacia las artes plásticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora su perfil vocacional artístico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descubrir mi vocación',
      'Orientación vocacional hacia las artes plásticas.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El campo laboral de las artes plásticas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3
      AND titulo='El campo laboral de las artes plásticas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',3,
      'El campo laboral de las artes plásticas',
      'Reconocimiento de las carreras, especializaciones y campos laborales de las artes plásticas y visuales.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Investigamos qué carreras y oficios existen en las artes plásticas y visuales y en qué ámbitos se desempeñan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que las ARTES PLÁSTICAS ofrecen diversas CARRERAS y ESPECIALIZACIONES: artes plásticas, diseño gráfico, arquitectura, ilustración, escultura, restauración y docencia; su CAMPO LABORAL abarca el arte, la publicidad, la educación y la producción cultural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un panorama de tres carreras o campos laborales del arte con su formación y su ámbito de trabajo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del campo laboral? ¿Qué carreras existen? ¿Para qué sirve conocerlas? ¿Cuál me atrae? Comprendemos las posibilidades profesionales del arte. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Proyecta su futuro con información y visión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las carreras y campos laborales de las artes plásticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un panorama de carreras y campos laborales del arte.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vivir del arte',
      'Carreras y campos laborales de las artes plásticas.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El portafolio artístico personal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3
      AND titulo='El portafolio artístico personal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',3,
      'El portafolio artístico personal',
      'Elaboración de un portafolio que reúne y presenta la producción artística personal.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Seleccionamos nuestras mejores obras de la secundaria y las organizamos con criterio para presentarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el PORTAFOLIO ARTÍSTICO como la colección organizada de las mejores obras de una persona; muestra su trayectoria, sus técnicas y su estilo; es fundamental para postular a estudios, exposiciones o trabajos en el campo del arte. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos nuestro portafolio artístico personal con una selección de obras y una breve presentación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al armar el portafolio? ¿Cómo seleccioné mis obras? ¿Para qué sirve? ¿Qué muestra de mí? Comprendemos la importancia de presentar nuestro trabajo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora su trayectoria y presenta su trabajo con orgullo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el portafolio artístico como presentación de la trayectoria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora su portafolio artístico personal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reunir mi obra',
      'El portafolio artístico personal.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La exposición artística final
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3
      AND titulo='La exposición artística final';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','6°',3,
      'La exposición artística final',
      'Organización de una exposición final que reúne la producción artística de la secundaria.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Planificamos en grupo una exposición que reúna las obras más significativas de nuestra formación artística. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la EXPOSICIÓN FINAL cierra la formación artística presentando al público las obras más significativas; requiere curaduría, montaje, rotulación y difusión, y celebra el recorrido y los logros de las y los estudiantes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Montamos la exposición artística final del curso con las obras seleccionadas, su curaduría y su difusión. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí en esta exposición? ¿Cómo seleccioné las obras? ¿Para qué sirve cerrar así? ¿Qué siento? Celebramos y compartimos el recorrido artístico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora su formación artística y la comparte con la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la organización de una exposición artística final.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Organiza y monta la exposición artística final de la secundaria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cerramos con una gran muestra',
      'Organización de la exposición artística final.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

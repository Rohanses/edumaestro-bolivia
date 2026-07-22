-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Sociales · 3° · T1/T2/T3 (+21 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 3er año de escolaridad, Educación Primaria Comunitaria Vocacional (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El ejercicio de la democracia: elegimos a nuestras autoridades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1
      AND titulo='El ejercicio de la democracia: elegimos a nuestras autoridades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',1,
      'El ejercicio de la democracia: elegimos a nuestras autoridades',
      'Comprensión de la democracia como forma de elegir autoridades mediante el voto, practicada en una elección real del curso.',
      1, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Organizamos la elección del comité del curso con candidaturas, propuestas, urna y voto secreto, y contamos los votos ante todos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos la DEMOCRACIA como el sistema en que la población elige a sus autoridades mediante el voto libre, secreto y universal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el acta de la elección del curso con los resultados y posesionamos al comité elegido ante el grupo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de la democracia? ¿Cómo fue votar? ¿Para qué sirve elegir? ¿Respetamos el resultado? Entendemos que decidir juntos exige respeto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Respeta el resultado de la votación aunque no coincida con su preferencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende la democracia y las características del voto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Participa en un proceso electoral escolar cumpliendo todas sus etapas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Votamos y elegimos',
      'La democracia y el voto en la elección de representantes.',
      'ludica',4,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La elección de dirigentes y autoridades departamentales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1
      AND titulo='La elección de dirigentes y autoridades departamentales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',1,
      'La elección de dirigentes y autoridades departamentales',
      'Identificación de las autoridades que se eligen a nivel municipal y departamental, sus periodos y las responsabilidades que asumen.',
      2, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Averiguamos con nuestras familias qué autoridades elegimos en nuestro municipio y departamento, y anotamos sus nombres y funciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos los NIVELES DE REPRESENTACIÓN: en el municipio se elige alcalde y concejales, y en el departamento gobernador y asambleístas, todos por voto popular. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un esquema de las autoridades de nuestro territorio con su cargo, su periodo y una responsabilidad principal. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestras autoridades? ¿Cómo se eligen? ¿Para qué sirven? ¿Cuál desconocía? Reconocemos cómo se organiza nuestro Estado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la participación ciudadana en la elección de sus autoridades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica las autoridades municipales y departamentales y su forma de elección.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Representa la estructura de autoridades de su municipio y departamento.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Quiénes nos representan',
      'Autoridades municipales y departamentales y su elección.',
      'investigativa',4,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El gobierno autónomo municipal y sus competencias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1
      AND titulo='El gobierno autónomo municipal y sus competencias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',1,
      'El gobierno autónomo municipal y sus competencias',
      'Reconocimiento de las competencias del gobierno autónomo municipal y de los servicios que presta a la población con su presupuesto.',
      3, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Recorremos o listamos las obras y servicios del municipio que usamos (calles, mercado, parque, recojo de basura) y conversamos sobre quién los financia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos la AUTONOMÍA MUNICIPAL: el municipio administra sus recursos y decide sobre salud, educación, caminos, agua y saneamiento en su territorio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos una propuesta del curso para el municipio, priorizando una necesidad de nuestra zona, y la presentamos con argumentos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí del municipio? ¿Cómo elegimos la prioridad? ¿Para qué sirve la autonomía? ¿Qué propusimos? Vemos que podemos incidir en lo público. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Se interesa por los asuntos públicos de su municipio y propone con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende las competencias del gobierno autónomo municipal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Formula y argumenta una propuesta de mejora para su municipio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que hace mi municipio',
      'Competencias y servicios del gobierno autónomo municipal.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La creación o fundación de mi municipio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1
      AND titulo='La creación o fundación de mi municipio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',1,
      'La creación o fundación de mi municipio',
      'Reconstrucción de la historia de la fundación del municipio con testimonios y documentos, ubicando el hecho en el tiempo.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Entrevistamos a una persona mayor o consultamos documentos sobre cuándo y cómo se fundó nuestro municipio, y anotamos los datos principales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos que la FUNDACIÓN de un municipio es el acto por el que se crea oficialmente, con una fecha, un motivo y personas que impulsaron su creación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Construimos la línea del tiempo de nuestro municipio con cuatro hitos y la exponemos en el mural de la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de la fundación? ¿Cómo investigué? ¿Para qué sirve conocer nuestro origen? ¿Qué dato me sorprendió? Valoramos la historia de nuestro territorio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la historia de su municipio y respeta los testimonios de las personas mayores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el proceso histórico de creación de su municipio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Investiga y representa en una línea de tiempo los hitos de su municipio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cómo nació mi municipio',
      'Historia de la fundación del municipio y su contexto.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Personalidades destacadas de mi municipio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1
      AND titulo='Personalidades destacadas de mi municipio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',1,
      'Personalidades destacadas de mi municipio',
      'Reconocimiento de las personas que aportaron al desarrollo del municipio en la educación, la salud, la cultura o la producción.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Identificamos con ayuda de la familia y la escuela a tres personas destacadas de nuestro municipio y averiguamos qué hicieron por la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos que las PERSONALIDADES DESTACADAS son quienes con su trabajo mejoraron la vida del municipio: maestros, médicos, artistas, dirigentes o productores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos una galería mural con la biografía breve e ilustrada de tres personalidades y la compartimos con la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de estas personas? ¿Cómo las investigué? ¿Para qué sirve reconocerlas? ¿Quién me inspiró? Valoramos a quienes construyen comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Reconoce y valora el aporte de las personas de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica personalidades destacadas de su municipio y su aporte.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Elabora biografías breves de personajes locales con información verificada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Gente que dejó huella',
      'Personalidades locales y su aporte al municipio.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La ganadería y la agricultura en mi provincia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1
      AND titulo='La ganadería y la agricultura en mi provincia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',1,
      'La ganadería y la agricultura en mi provincia',
      'Identificación de las actividades agrícolas y ganaderas de la provincia, sus productos y su importancia en la economía de las familias.',
      2, 4, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Investigamos qué se cultiva y qué animales se crían en nuestra provincia, y en qué época se siembra y se cosecha cada producto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos la AGRICULTURA como el cultivo de la tierra y la GANADERÍA como la cría de animales; ambas producen los alimentos que consumimos y generan ingresos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el mapa productivo de nuestra provincia señalando con símbolos qué se produce en cada zona. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de la producción? ¿Cómo la representé? ¿Para qué sirve a las familias? ¿Qué producto es el principal? Valoramos el trabajo del campo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora el trabajo de las familias productoras de su provincia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce las actividades agrícolas y ganaderas de su provincia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Representa en un mapa la producción de su territorio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que produce mi tierra',
      'Agricultura y ganadería de la provincia y sus productos.',
      'productiva',4,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La industria y la transformación de productos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1
      AND titulo='La industria y la transformación de productos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',1,
      'La industria y la transformación de productos',
      'Reconocimiento de las actividades industriales del municipio o la provincia que transforman materias primas en productos elaborados.',
      3, 4, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Seguimos el recorrido de un producto de nuestra región (la leche al queso, el trigo al pan, la lana al tejido) identificando cada transformación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos la INDUSTRIA como la actividad que transforma materias primas en productos elaborados, agregando valor y generando empleo en la región. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un esquema en cuatro pasos de la transformación de un producto local, desde la materia prima hasta la venta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de la industria? ¿Cómo seguí el proceso? ¿Para qué sirve transformar? ¿Qué producto elegí? Entendemos cómo se agrega valor al trabajo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora el trabajo de quienes transforman los productos de su región.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el proceso de transformación de materias primas en productos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Representa la cadena productiva de un producto de su contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la materia prima al producto',
      'Actividad industrial y transformación de materias primas.',
      'productiva',4,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fechas cívicas de mi departamento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2
      AND titulo='Fechas cívicas de mi departamento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',2,
      'Fechas cívicas de mi departamento',
      'Reconocimiento de las efemérides departamentales, su origen histórico y las formas en que la población las conmemora.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Elaboramos el calendario cívico departamental marcando las fechas principales e investigando qué hecho recuerda cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos las EFEMÉRIDES DEPARTAMENTALES como los aniversarios de hechos históricos del departamento: gestas libertarias, fundaciones y luchas sociales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Preparamos en grupos la exposición de una fecha cívica departamental con su contexto histórico y la presentamos en el acto de la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de estas fechas? ¿Cómo investigué? ¿Para qué las conmemoramos? ¿Cuál desconocía? Valoramos la historia de nuestro departamento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Participa con respeto en los actos cívicos de su departamento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica las principales efemérides de su departamento y su origen.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Investiga y expone el contexto histórico de una fecha cívica departamental.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las fechas de mi departamento',
      'Efemérides departamentales y su origen histórico.',
      'cultural',4,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las organizaciones sociales del municipio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2
      AND titulo='Las organizaciones sociales del municipio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',2,
      'Las organizaciones sociales del municipio',
      'Identificación de las organizaciones sociales del municipio (juntas vecinales, sindicatos, asociaciones) y de su papel en la vida comunitaria.',
      2, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Averiguamos qué organizaciones existen en nuestra zona, quiénes las integran y qué asuntos resuelven, entrevistando a un dirigente si es posible. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos las ORGANIZACIONES SOCIALES como agrupaciones de vecinos, trabajadores o productores que se unen para defender intereses comunes y gestionar mejoras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un directorio ilustrado de las organizaciones de nuestra zona con su nombre, sus integrantes y su función principal. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de las organizaciones? ¿Cómo las investigué? ¿Para qué sirven? ¿A cuál pertenece mi familia? Vemos que organizarse da fuerza. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la organización comunitaria como medio de participación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce las organizaciones sociales de su municipio y su función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Elabora un registro de las organizaciones de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Organizados somos más fuertes',
      'Organizaciones sociales del municipio y su función.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las organizaciones de la provincia y su articulación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2
      AND titulo='Las organizaciones de la provincia y su articulación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',2,
      'Las organizaciones de la provincia y su articulación',
      'Reconocimiento de cómo las organizaciones locales se articulan a nivel provincial para gestionar demandas de mayor alcance.',
      3, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Simulamos un encuentro provincial donde cada grupo representa a una comunidad y presenta una demanda para acordar prioridades comunes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos la ARTICULACIÓN: las organizaciones de cada comunidad se reúnen en instancias provinciales para gestionar obras y demandas que superan lo local. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el acta del encuentro simulado con las tres demandas priorizadas y los acuerdos alcanzados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de la articulación? ¿Cómo negociamos? ¿Para qué sirve unirse? ¿Qué demanda priorizamos? Entendemos el valor del acuerdo colectivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Negocia y acuerda con sus pares buscando el beneficio común.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende cómo se articulan las organizaciones a nivel provincial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Participa en asambleas simuladas priorizando demandas colectivas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la comunidad a la provincia',
      'Articulación de organizaciones a nivel provincial.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Prevención de riesgos de violencia en la escuela
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2
      AND titulo='Prevención de riesgos de violencia en la escuela';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',2,
      'Prevención de riesgos de violencia en la escuela',
      'Identificación de las formas de violencia que pueden darse en la escuela y de las rutas de denuncia y protección disponibles.',
      4, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Analizamos situaciones representadas en tarjetas y clasificamos cuáles son juego, cuáles son conflicto y cuáles constituyen violencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos las FORMAS DE VIOLENCIA: física, verbal, psicológica y digital; ninguna es aceptable y todas deben comunicarse a una persona adulta de confianza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos la ruta de protección del curso con los pasos a seguir y las personas a quienes acudir, y la colocamos visible en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre la violencia? ¿Cómo la distinguí del juego? ¿Para qué sirve denunciar? ¿A quién acudiría? Nos comprometemos con el buen trato. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Rechaza toda forma de violencia y protege a quien la sufre.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Distingue las formas de violencia y conoce las rutas de protección.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Elabora y aplica la ruta de protección ante situaciones de violencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una escuela sin violencia',
      'Prevención de la violencia escolar y rutas de protección.',
      'cultural',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El diálogo y el consenso en la toma de decisiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2
      AND titulo='El diálogo y el consenso en la toma de decisiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',2,
      'El diálogo y el consenso en la toma de decisiones',
      'Práctica del diálogo y la construcción de consensos para tomar decisiones colectivas en el aula y la comunidad.',
      1, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Enfrentamos al curso a una decisión real con posturas distintas y buscamos un acuerdo que todos puedan aceptar, sin recurrir de inmediato al voto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos el CONSENSO como el acuerdo alcanzado mediante el diálogo, donde todos ceden algo; a diferencia del voto, busca que nadie quede excluido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el acta del acuerdo alcanzado registrando las posturas iniciales y la solución construida entre todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí del consenso? ¿Cómo cedí? ¿Para qué sirve dialogar? ¿Qué acuerdo logramos? Descubrimos que conversar construye mejores decisiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Escucha las posturas distintas y busca acuerdos que incluyan a todos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende la diferencia entre decidir por consenso y por votación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Participa en la construcción de acuerdos colectivos mediante el diálogo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Decidimos conversando',
      'El diálogo y el consenso como métodos de decisión.',
      'ludica',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La función social de los medios de comunicación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2
      AND titulo='La función social de los medios de comunicación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',2,
      'La función social de los medios de comunicación',
      'Análisis de la función social de los medios: informar, educar y entretener, y reflexión sobre la responsabilidad de quien informa.',
      2, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Clasificamos programas y publicaciones que conocemos según su intención principal: informar, educar, entretener o vender. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos las FUNCIONES SOCIALES DE LOS MEDIOS: informan sobre lo que ocurre, educan difundiendo conocimiento y entretienen; siempre deben decir la verdad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Producimos el noticiero o la radio del curso con tres notas que cumplan una función distinta cada una, y lo presentamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de los medios? ¿Cómo clasifiqué los programas? ¿Para qué sirve informar bien? ¿Qué nota produje? Entendemos la responsabilidad de comunicar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Comunica información veraz y verifica antes de difundir.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Distingue las funciones sociales de los medios de comunicación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Produce mensajes informativos y educativos para su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Para qué sirven los medios',
      'Funciones sociales de los medios de comunicación.',
      'investigativa',4,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La participación de la niñez en las decisiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2
      AND titulo='La participación de la niñez en las decisiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',2,
      'La participación de la niñez en las decisiones',
      'Reconocimiento del derecho de niñas y niños a opinar y participar en las decisiones que les afectan en la familia y la escuela.',
      3, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Realizamos una consulta al curso sobre un aspecto de la vida escolar y sistematizamos las respuestas para presentarlas a la dirección. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos el DERECHO A LA PARTICIPACIÓN: niñas y niños pueden opinar sobre lo que les afecta y sus opiniones deben ser tomadas en cuenta según su edad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos y entregamos a la dirección el informe de la consulta con las propuestas del curso y hacemos seguimiento a la respuesta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de participar? ¿Cómo sistematizamos la consulta? ¿Para qué sirve nuestra opinión? ¿Nos escucharon? Descubrimos que tenemos voz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Expresa sus opiniones con argumentos y respeta las de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende su derecho a participar en las decisiones que le afectan.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Organiza una consulta y comunica sus resultados a las autoridades escolares.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestra voz también decide',
      'Derecho a la participación de la niñez.',
      'ludica',4,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ubicación geográfica de mi departamento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=3
      AND titulo='Ubicación geográfica de mi departamento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',3,
      'Ubicación geográfica de mi departamento',
      'Ubicación del departamento en el mapa de Bolivia, reconociendo sus límites, su extensión y las provincias que lo componen.',
      1, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Ubicamos en el mapa de Bolivia nuestro departamento, trazamos sus límites y señalamos con qué otros departamentos o países colinda. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos la UBICACIÓN GEOGRÁFICA mediante los puntos cardinales y los límites: al norte, al sur, al este y al oeste de nuestro territorio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el mapa de nuestro departamento con sus límites, sus provincias y su capital, rotulado correctamente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de la ubicación? ¿Cómo usé los puntos cardinales? ¿Para qué sirve? ¿Qué límite desconocía? Nos ubicamos mejor en nuestro país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Se interesa por conocer el territorio donde vive.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende la ubicación y los límites de su departamento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Elabora el mapa de su departamento con sus provincias y límites.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dónde está mi departamento',
      'Ubicación, límites y provincias del departamento.',
      'investigativa',4,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La fauna de mi provincia y su cuidado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=3
      AND titulo='La fauna de mi provincia y su cuidado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',3,
      'La fauna de mi provincia y su cuidado',
      'Identificación de las especies animales características de la provincia, su hábitat y las acciones para protegerlas.',
      2, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Investigamos qué animales silvestres habitan en nuestra provincia y cuáles están en riesgo, con ayuda de la familia y de imágenes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos la FAUNA como el conjunto de animales de un territorio: cada región de Bolivia tiene especies propias, algunas amenazadas por la caza y la pérdida de su hábitat. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos fichas ilustradas de cinco animales de nuestra provincia con su hábitat, su alimentación y una acción para protegerlos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestra fauna? ¿Cómo la investigué? ¿Para qué sirve protegerla? ¿Qué especie está en riesgo? Valoramos la biodiversidad de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Protege a los animales de su entorno y rechaza su maltrato.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica la fauna característica de su provincia y sus amenazas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Elabora fichas de especies locales con acciones de protección.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los animales de mi tierra',
      'Fauna característica de la provincia y su protección.',
      'investigativa',4,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El clima de mi región y su influencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=3
      AND titulo='El clima de mi región y su influencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',3,
      'El clima de mi región y su influencia',
      'Reconocimiento de las características del clima de la región y de cómo influye en la vestimenta, la vivienda, los cultivos y las actividades.',
      3, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Registramos durante dos semanas la temperatura y el estado del tiempo, y conversamos sobre cómo influye en lo que hacemos y vestimos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos el CLIMA como el conjunto de condiciones atmosféricas habituales de un lugar; determina los cultivos, la vestimenta y el tipo de vivienda. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un cuadro comparativo del clima de tres regiones de Bolivia y sus efectos en la vida de las familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí del clima? ¿Cómo lo registré? ¿Para qué sirve conocerlo? ¿En qué influye aquí? Entendemos la relación entre clima y cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Registra sus observaciones con constancia y honestidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el clima de su región y su influencia en la vida cotidiana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Compara climas de distintas regiones y sus efectos en las actividades.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El clima marca nuestra vida',
      'Clima regional y su influencia en la vida cotidiana.',
      'investigativa',4,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los recursos naturales de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=3
      AND titulo='Los recursos naturales de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',3,
      'Los recursos naturales de Bolivia',
      'Clasificación de los recursos naturales renovables y no renovables del país y reconocimiento de su importancia económica.',
      4, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Clasificamos con tarjetas los recursos de nuestro país (agua, bosques, gas, litio, minerales, suelo) según se agoten o puedan renovarse. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos los RECURSOS RENOVABLES como los que se regeneran si se usan con cuidado, y los NO RENOVABLES como los que se agotan, como el gas y los minerales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el mapa de recursos naturales de Bolivia ubicando los principales por región y señalando cuáles son renovables. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de los recursos? ¿Cómo los clasifiqué? ¿Para qué sirve saberlo? ¿Cuál hay en mi región? Valoramos la riqueza natural de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Asume una actitud responsable frente al uso de los recursos naturales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Clasifica los recursos naturales en renovables y no renovables.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Ubica en un mapa los principales recursos naturales del país.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La riqueza de nuestro suelo',
      'Recursos naturales renovables y no renovables de Bolivia.',
      'investigativa',4,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El uso responsable de los recursos naturales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=3
      AND titulo='El uso responsable de los recursos naturales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',3,
      'El uso responsable de los recursos naturales',
      'Reflexión sobre el aprovechamiento responsable de los recursos y sobre los efectos de su explotación desmedida en las comunidades.',
      1, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Analizamos casos cercanos de uso de recursos (agua, bosque, tierra) identificando cuáles son sostenibles y cuáles los agotan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos el USO RESPONSABLE: aprovechar los recursos sin comprometer los de las próximas generaciones, respetando los ciclos de la naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos la carta del curso a nuestra comunidad con cinco compromisos de uso responsable de los recursos y la difundimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí del uso responsable? ¿Cómo evalué los casos? ¿Para qué sirve cuidar? ¿Qué compromiso asumí? Pensamos en quienes vienen después. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Asume compromisos concretos de cuidado de los recursos de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el principio del aprovechamiento responsable de los recursos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Formula y difunde compromisos de sostenibilidad para su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Usar sin agotar',
      'Aprovechamiento responsable de los recursos naturales.',
      'investigativa',4,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Naciones y pueblos indígena originarios de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=3
      AND titulo='Naciones y pueblos indígena originarios de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',3,
      'Naciones y pueblos indígena originarios de Bolivia',
      'Reconocimiento de las naciones y pueblos indígena originario campesinos de Bolivia, su ubicación y sus expresiones culturales.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Ubicamos en el mapa de Bolivia las principales naciones y pueblos originarios y conversamos sobre cuál está presente en nuestra región. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos que Bolivia es un ESTADO PLURINACIONAL: reconoce a 36 naciones y pueblos indígena originario campesinos, cada uno con su lengua, territorio y cultura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el mapa cultural del curso ubicando pueblos originarios con una expresión cultural característica de cada uno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestros pueblos? ¿Cómo los ubiqué? ¿Para qué sirve reconocerlos? ¿A cuál pertenece mi familia? Valoramos nuestra plurinacionalidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la diversidad cultural de Bolivia y respeta todas sus culturas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce las naciones y pueblos originarios de Bolivia y su ubicación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Representa en un mapa cultural los pueblos originarios y sus expresiones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los pueblos que somos',
      'Naciones y pueblos originarios de Bolivia y su cultura.',
      'cultural',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las lenguas de las naciones originarias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=3
      AND titulo='Las lenguas de las naciones originarias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','3°',3,
      'Las lenguas de las naciones originarias',
      'Reconocimiento de las lenguas oficiales del Estado Plurinacional y valoración del plurilingüismo como riqueza cultural.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Aprendemos saludos y palabras básicas en las lenguas originarias presentes en nuestro curso o región y las practicamos entre todos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos que el Estado Plurinacional reconoce el CASTELLANO Y 36 LENGUAS ORIGINARIAS como idiomas oficiales, todas con el mismo valor y derecho a ser usadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el diccionario visual del curso con veinte palabras en lengua originaria, su significado y su ilustración. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestras lenguas? ¿Cómo pronuncié las palabras? ¿Para qué sirve conservarlas? ¿Cuál me gustó? Valoramos hablar más de una lengua. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora y usa con orgullo las lenguas originarias de su contexto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce el carácter plurilingüe del Estado Plurinacional de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Emplea vocabulario básico en una lengua originaria de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las lenguas que hablamos',
      'Lenguas oficiales de Bolivia y valoración del plurilingüismo.',
      'cultural',4,'basicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Ciencias Sociales · 2° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Ciencias Sociales, 2° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El origen y la organización territorial del Tawantinsuyu
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1
      AND titulo='El origen y la organización territorial del Tawantinsuyu';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',1,
      'El origen y la organización territorial del Tawantinsuyu',
      'Aborda las leyendas fundacionales (Manco Cápac y Mama Ocllo, hermanos Ayar), la Isla del Sol, los cuatro suyus, el Qhapaq Ñan y el Cusco. Sirve para valorar la integración territorial andina y sus vestigios en Bolivia.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de las leyendas que escuchamos en casa (Manco Cápac y Mama Ocllo en la Isla del Sol, los hermanos Ayar) y ubicamos en el mapa el Qhapaq Ñan que aún cruza Bolivia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el TAWANTINSUYU: los cuatro suyus, el Qhapaq Ñan, el Cusco como centro y sus obras en Bolivia (Samaipata, Incahuasi), para valorar su integración territorial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una maqueta o mapa del Qhapaq Ñan con los cuatro suyus y sus vestigios bolivianos, y la exponemos al curso explicando la red vial comunitaria. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí sobre el origen del Tawantinsuyu? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que su legado territorial vive en nuestro país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos con respeto la herencia territorial del Tawantinsuyu como legado plurinacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la organización en cuatro suyus, el Qhapaq Ñan y el rol del Cusco.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Ubicamos y representamos en mapas los vestigios incaicos presentes en Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del mito a los caminos: la tierra de los cuatro suyus.',
      'Reconstruimos cómo el Tawantinsuyu integró un vasto territorio del Abya Yala.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Organización social, política y económica del Tawantinsuyu
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1
      AND titulo='Organización social, política y económica del Tawantinsuyu';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',1,
      'Organización social, política y económica del Tawantinsuyu',
      'Estudia el Inca, la coya y los curacas, el ayllu y la marka, el control de pisos ecológicos, la mita comunitaria, el trueque y los quipus. Sirve para comprender la reciprocidad y la vida comunal andina.',
      2, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Observamos cómo en muchas comunidades aún se trabaja por turnos y en ayuda mutua (faenas, ayni) y lo comparamos con la mita comunitaria y el ayllu del Tawantinsuyu. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la ORGANIZACIÓN INCA: el Inca y la coya, el ayllu y la marka, los pisos ecológicos, la mita comunitaria, el trueque y los quipus, para entender su reciprocidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Construimos en grupos un quipu con cordeles y nudos para registrar datos de nuestro curso, y elaboramos un cuadro de la organización política, social y económica inca. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí sobre la vida comunal inca? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la reciprocidad como principio vigente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos la reciprocidad y el trabajo comunitario como valores heredados del ayllu.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Describimos la organización social, política y económica del Tawantinsuyu.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Representamos con un quipu y cuadros la administración andina y sus roles.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El ayllu, la reciprocidad y los nudos que cuentan.',
      'Analizamos cómo el Tawantinsuyu organizó el trabajo y la vida en comunidad.',
      'investigativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Principios y valores del Tawantinsuyu: Ama Suwa, Ama Llulla, Ama Qhilla
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1
      AND titulo='Principios y valores del Tawantinsuyu: Ama Suwa, Ama Llulla, Ama Qhilla';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',1,
      'Principios y valores del Tawantinsuyu: Ama Suwa, Ama Llulla, Ama Qhilla',
      'Profundiza en los principios ético-morales andinos (no ser ladrón, mentiroso ni flojo) y su vigencia como forma de vida comunitaria. Sirve para fortalecer valores sociocomunitarios en el aula.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de dilemas de nuestra convivencia diaria (una copia sin permiso, una tarea sin hacer, una mentira) y los contrastamos con los principios Ama Suwa, Ama Llulla y Ama Qhilla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los PRINCIPIOS ANDINOS: Ama Suwa (no robar), Ama Llulla (no mentir) y Ama Qhilla (no ser flojo), transmitidos de generación en generación, para guiar nuestro actuar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Creamos en parejas afiches o coplas sobre los tres principios y acordamos con el curso normas de convivencia sociocomunitaria inspiradas en ellos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos principios? ¿Cómo lo aprendí? ¿Para qué me sirven en mi comunidad? ¿Qué dificultades tuve? Cerramos comprometiéndonos a practicar la honestidad y el esfuerzo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Practicamos la honestidad, la veracidad y el amor al trabajo en la convivencia diaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Interpretamos el significado de Ama Suwa, Ama Llulla y Ama Qhilla.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos afiches y normas de aula que expresan los principios andinos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres normas milenarias para vivir bien juntos.',
      'Interpretamos los principios éticos del Tawantinsuyu y su vigencia hoy.',
      'creativa',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Culturas hidráulicas de la Amazonía: los Llanos de Moxos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1
      AND titulo='Culturas hidráulicas de la Amazonía: los Llanos de Moxos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',1,
      'Culturas hidráulicas de la Amazonía: los Llanos de Moxos',
      'Aborda las sociedades hidráulicas del Beni (400 a.C.-1200 d.C.): terraplenes, camellones, canales y lomas para dominar las inundaciones. Sirve para valorar la ingeniería y el uso sostenible del agua.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo enfrentamos hoy sequías e inundaciones en nuestra región y lo comparamos con los terraplenes, canales y camellones que construyó la cultura Moxos en el Beni. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las CULTURAS HIDRÁULICAS: terraplenes, camellones, canales y lomas de los Llanos de Moxos, contemporáneos de Tiwanaku, para valorar su ingeniería y manejo del agua. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos, con barro y materiales del lugar, una maqueta de terraplenes y camellones, y explicamos cómo permitían cultivar y transportarse entre inundaciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las culturas hidráulicas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando el uso sabio del agua como herencia amazónica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos el manejo sostenible del agua como sabiduría de los pueblos amazónicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la función de terraplenes, camellones, canales y lomas en Moxos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Construimos maquetas que reproducen la ingeniería hidráulica de tierras bajas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Camellones y canales: domar el agua sin dañarla.',
      'Descubrimos la ingeniería hidráulica de las culturas de tierras bajas.',
      'productiva',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Pueblos amazónicos: cayubabas, mojeños y casarabes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1
      AND titulo='Pueblos amazónicos: cayubabas, mojeños y casarabes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',1,
      'Pueblos amazónicos: cayubabas, mojeños y casarabes',
      'Estudia los pueblos de los Llanos de Moxos (cayubabas, mojeños, casarabes), su organización, movilidad territorial y el impacto de las epidemias coloniales. Sirve para reconocer la diversidad de tierras bajas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de los pueblos amazónicos que conocemos (mojeños, cayubabas de Beni) y averiguamos cómo vivían en aldeas autónomas antes de la llegada de los jesuitas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los PUEBLOS DE MOXOS: los cayubabas del Yata al Mamoré, los mojeños de raíz lingüística común y los casarabes de Loma Salvatierra, para reconocer su diversidad y complejidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Investigamos en grupos un pueblo amazónico y elaboramos una ficha ilustrada con su ubicación, organización y saberes, que compartimos en una feria del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos pueblos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos reconociendo la riqueza cultural de las tierras bajas bolivianas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Respetamos y valoramos la diversidad cultural de los pueblos amazónicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Identificamos a cayubabas, mojeños y casarabes y su forma de organización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos fichas de investigación sobre los pueblos de los Llanos de Moxos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Guardianes de la sabana: pueblos de los Llanos de Moxos.',
      'Investigamos la vida y organización de los pueblos amazónicos de Bolivia.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los guaraníes: Ñandereko, Ivi Maraëi, Tekohä y Arete Guasu
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1
      AND titulo='Los guaraníes: Ñandereko, Ivi Maraëi, Tekohä y Arete Guasu';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',1,
      'Los guaraníes: Ñandereko, Ivi Maraëi, Tekohä y Arete Guasu',
      'Aborda la cosmovisión guaraní (modo de ser, tierra sin mal, territorio), la fiesta del Arete Guasu y su historia de resistencia (Kuruyuqui, Apiaguaiki Tüpa). Sirve para valorar los valores guaraníes.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la fiesta del Arete Guasu del Chaco boliviano (la danza del tipoy, la lucha del yaguareté y el toro) y dialogamos sobre su vínculo con la Madre Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el ÑANDEREKO guaraní: sus valores (respeto a la naturaleza, libertad, espiritualidad, vivir bien), el Ivi Maraëi, el Tekohä y su lucha en Kuruyuqui, para valorar su cosmovisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro didáctico de los cuatro valores del Ñandereko y una máscara o dibujo del Arete Guasu, que presentamos explicando su significado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la cultura guaraní? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la búsqueda guaraní de la tierra sin mal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la filosofía guaraní del vivir bien en armonía con la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Interpretamos el Ñandereko, el Ivi Maraëi, el Tekohä y el Arete Guasu.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Representamos con cuadros y arte los valores y tradiciones guaraníes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La tierra sin mal: el corazón del pueblo guaraní.',
      'Interpretamos la filosofía de vida y la resistencia del pueblo guaraní.',
      'cultural',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Pueblos del Chaco: weenhayek, ayoreos y la organización guaraní
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1
      AND titulo='Pueblos del Chaco: weenhayek, ayoreos y la organización guaraní';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',1,
      'Pueblos del Chaco: weenhayek, ayoreos y la organización guaraní',
      'Estudia a los weenhayek y ayoreos (caza, recolección, reciprocidad con la naturaleza) y la organización guaraní (Tenta, Mburuvicha Guasu). Sirve para reconocer la relación recíproca con el entorno.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo los pueblos del Chaco (weenhayek del Pilcomayo, ayoreos u hombres de verdad) obtienen su alimento del bosque, y reflexionamos sobre su reciprocidad con la naturaleza. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los PUEBLOS DEL CHACO: weenhayek y ayoreos como cazadores y recolectores, y la organización guaraní en la Tenta y el Mburuvicha Guasu, para valorar su convivencia con el entorno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa del Chaco boliviano ubicando a weenhayek, ayoreos y guaraníes, con notas sobre su economía y organización, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de los pueblos chaqueños? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprometiéndonos a cuidar la Madre Tierra como ellos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos la reciprocidad con la naturaleza que practican los pueblos del Chaco.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Identificamos a weenhayek, ayoreos y la organización política guaraní.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas y notas sobre los pueblos chaqueños y su territorio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cazadores, recolectores y capitanes del Chaco.',
      'Conocemos otros pueblos chaqueños y su relación recíproca con la Madre Tierra.',
      'integrada',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Principios ético-morales y las 36 naciones en la CPE
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1
      AND titulo='Principios ético-morales y las 36 naciones en la CPE';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',1,
      'Principios ético-morales y las 36 naciones en la CPE',
      'Aborda el Art. 8 de la CPE (Suma Qamaña, Ñandereko, Teko Kavi, Ivi Maraëi, Qhapaj Ñan) y el reconocimiento de las NyPIOCs y las 36 naciones. Sirve para valorar el carácter plurinacional del Estado.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de nuestra propia diversidad de origen en el curso y de las 36 naciones reconocidas, y leemos el Art. 8 de la CPE para identificar qué valores asume nuestro Estado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los PRINCIPIOS DE LA CPE: Suma Qamaña, Ñandereko, Teko Kavi, Ivi Maraëi y Qhapaj Ñan, junto al reconocimiento de las NyPIOCs, para comprender el Estado Plurinacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos con el curso un mapa de Bolivia con las 36 naciones y un mural digital o impreso que relacione cada principio del Art. 8 con un valor de convivencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de los principios de la CPE? ¿Cómo lo aprendí? ¿Para qué me sirven en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la plurinacionalidad como riqueza común. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la plurinacionalidad y la igualdad entre las naciones que conforman Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Relacionamos los principios del Art. 8 de la CPE con las cosmovisiones indígenas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas y murales de las 36 naciones y sus valores éticos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los valores de nuestros pueblos hechos Constitución.',
      'Analizamos cómo la CPE asume los principios éticos de las naciones indígenas.',
      'investigativa',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La invasión europea al Abya Yala
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2
      AND titulo='La invasión europea al Abya Yala';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',2,
      'La invasión europea al Abya Yala',
      'Aborda la llegada de Colón en 1492, las causas de la expansión española, el impacto de las epidemias, la caída de Tenochtitlan y la captura de Atahuallpa. Sirve para comprender la invasión como ruptura histórica.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de comparar las epidemias que trajeron los invasores en 1492 (viruela, sarampión) con pandemias actuales, y dialogamos sobre cómo era la vida antes de la llegada de Colón. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la INVASIÓN EUROPEA: las causas de la expansión española, las epidemias, la caída de Tenochtitlan y la captura de Atahuallpa en Cajamarca, para comprender esta ruptura histórica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo ilustrada de la invasión (1492-1533) con los territorios invadidos y sus protagonistas, y la exponemos analizando sus consecuencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la invasión europea? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo por qué hablamos de invasión y no de conquista. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos una postura crítica frente a la invasión y sus consecuencias en el Abya Yala.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos las causas y etapas de la invasión europea al Abya Yala.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Construimos líneas de tiempo de la invasión con sus territorios y actores.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'1492: cuando dos mundos chocaron violentamente.',
      'Analizamos la invasión europea y el derrumbe de las culturas del Abya Yala.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La encomienda y el tributo indígenal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2
      AND titulo='La encomienda y el tributo indígenal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',2,
      'La encomienda y el tributo indígenal',
      'Estudia la encomienda, el repartimiento, el tributo indígena y la distorsión del curacazgo al servicio colonial. Sirve para comprender los mecanismos de explotación laboral impuestos a las comunidades.',
      2, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del testimonio de Tomás Katari reclamando ante las autoridades por los tributos abusivos, y dialogamos sobre qué era la encomienda y por qué los indígenas debían pagar tributo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la ENCOMIENDA: el encomendero, el repartimiento, el tributo indígenal y la distorsión del curacazgo, para comprender cómo se explotó y quebró la vida comunal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un esquema comparativo de las funciones del curaca antes y durante la colonia, y un cuadro de las cargas del tributo indígenal, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la encomienda? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la resistencia indígena frente a la explotación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Rechazamos toda forma de explotación laboral y valoramos la dignidad del trabajo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la encomienda, el tributo indígenal y la distorsión del curacazgo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos esquemas comparativos de las cargas coloniales sobre las comunidades.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Bajo el yugo del encomendero: trabajo y tributo forzados.',
      'Analizamos cómo la encomienda quebró la organización comunal indígena.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Evangelización, Inquisición y sincretismo religioso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2
      AND titulo='Evangelización, Inquisición y sincretismo religioso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',2,
      'Evangelización, Inquisición y sincretismo religioso',
      'Aborda la evangelización como aculturación, la Inquisición como represión, la destrucción de huacas y el sincretismo religioso (Virgen del Cerro). Sirve para comprender la resistencia espiritual indígena.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de imágenes como la Virgen del Cerro de Potosí y de iglesias construidas sobre huacas, y observamos cómo se mezclaron creencias andinas y católicas en nuestra región. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la EVANGELIZACIÓN: la aculturación, la Inquisición como represión, la destrucción de huacas y el sincretismo religioso, para comprender la resistencia espiritual de los pueblos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Analizamos en grupos una pintura o fiesta religiosa de nuestro contexto e identificamos sus elementos andinos y católicos, elaborando un breve ensayo sobre el sincretismo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la evangelización? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando cómo la espiritualidad indígena sobrevivió al sincretismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la resistencia espiritual y la diversidad religiosa de nuestros pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la evangelización, la Inquisición y el sincretismo religioso colonial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Analizamos obras y fiestas locales identificando elementos del sincretismo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Entre la cruz impuesta y la fe que resistió.',
      'Analizamos la evangelización forzada y el sincretismo religioso colonial.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La distorsión de la mita: Potosí y el Cerro Rico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2
      AND titulo='La distorsión de la mita: Potosí y el Cerro Rico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',2,
      'La distorsión de la mita: Potosí y el Cerro Rico',
      'Estudia la transformación de la mita comunitaria en trabajo forzado minero, las reformas de Toledo, las reducciones y la Casa de la Moneda. Sirve para comprender la explotación de Potosí y su costo humano.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la lectura sobre la plata potosina que enriqueció a Europa mientras los mitayos morían, y dialogamos sobre cómo la mita comunitaria se volvió trabajo forzado en el Cerro Rico. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la MITA COLONIAL: las reformas de Toledo, las reducciones, los tipos de mita y la Casa de la Moneda, para comprender la distorsión de un sistema comunitario en explotación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo de la mita en el Tawantinsuyu y en la colonia, y organizamos un debate sobre el costo humano de la plata de Potosí. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí sobre la mita? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la memoria de los mitayos y la crítica a la explotación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la memoria de los mitayos y rechazamos la explotación del ser humano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Contrastamos la mita comunitaria andina con la mita minera colonial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros comparativos y argumentos sobre la explotación en Potosí.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De turno comunitario a sentencia de muerte en la mina.',
      'Comparamos la mita andina con la mita minera colonial de Potosí.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Instituciones económicas coloniales: obrajes, monopolio e impuestos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2
      AND titulo='Instituciones económicas coloniales: obrajes, monopolio e impuestos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',2,
      'Instituciones económicas coloniales: obrajes, monopolio e impuestos',
      'Aborda los obrajes, el monopolio comercial, el reparto forzoso y los impuestos coloniales (almojarifazgo, alcabala, quinto real, diezmo). Sirve para comprender el saqueo económico de las colonias.',
      2, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de qué entendemos hoy por impuesto y monopolio, y lo comparamos con los obrajes textiles y el reparto forzoso que obligaban a los indígenas a producir y comprar por la fuerza. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las INSTITUCIONES COLONIALES: los obrajes, el monopolio comercial y los impuestos (almojarifazgo, alcabala, quinto real, diezmo), para comprender el saqueo de las colonias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo del tributo antes, durante y después de la colonia, e investigamos con recursos digitales el destino de la riqueza colonial. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la economía colonial? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo cómo el monopolio empobreció a nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos una mirada crítica frente al saqueo y la dependencia económica colonial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Identificamos los obrajes, el monopolio y los principales impuestos coloniales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros comparativos sobre los tributos en distintas épocas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Telares, impuestos y monopolio: el saqueo organizado.',
      'Analizamos las instituciones económicas que exprimieron a las colonias.',
      'investigativa',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La estructura social colonial: el sistema de castas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2
      AND titulo='La estructura social colonial: el sistema de castas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',2,
      'La estructura social colonial: el sistema de castas',
      'Estudia la sociedad de castas (españoles, criollos, mestizos, pueblos originarios, afrodescendientes), la pureza de sangre y el conflicto de Vicuñas y Vascongados. Sirve para analizar la discriminación colonial.',
      3, 6, 'Despatriarcalización y descolonización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la guerra entre Vicuñas y Vascongados en Potosí y dialogamos sobre por qué el origen de una persona determinaba sus derechos en la sociedad colonial. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las CASTAS COLONIALES: españoles, criollos, mestizos, pueblos originarios y afrodescendientes, y la idea de pureza de sangre, para analizar la discriminación institucionalizada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa mental de la estructura social colonial y creamos un cuento ambientado en la colonia que denuncie el racismo y la discriminación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del sistema de castas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprometiéndonos a rechazar toda forma de discriminación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Rechazamos el racismo y toda forma de discriminación heredada de la colonia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Describimos la estructura social de castas y la idea de pureza de sangre.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas mentales y relatos críticos sobre la desigualdad colonial.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Castas y pureza de sangre: la desigualdad hecha norma.',
      'Analizamos cómo la colonia jerarquizó a la sociedad según el origen.',
      'investigativa',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Testimonios de la barbarie: Bartolomé de las Casas y Guamán Poma
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2
      AND titulo='Testimonios de la barbarie: Bartolomé de las Casas y Guamán Poma';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',2,
      'Testimonios de la barbarie: Bartolomé de las Casas y Guamán Poma',
      'Aborda las crónicas de Bartolomé de las Casas y Guamán Poma de Ayala como denuncias de la explotación colonial y raíces de los derechos humanos. Sirve para valorar la memoria y la defensa de la dignidad.',
      4, 6, 'Educación en valores sociocomunitarios y derechos humanos', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la función de los cronistas durante la colonia y leemos fragmentos de Bartolomé de las Casas y Guamán Poma que denuncian los abusos en las minas y encomiendas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los TESTIMONIOS COLONIALES: la denuncia de las Casas desde la mirada europea y la de Guamán Poma desde la visión indígena, para valorarlos como raíz de los derechos humanos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Redactamos en parejas, al estilo de una crónica ilustrada, una denuncia sobre una injusticia colonial, y la compartimos en una galería del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos cronistas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la denuncia como defensa de la dignidad humana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la denuncia de la injusticia como defensa de la dignidad humana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Reconocemos el aporte de las Casas y Guamán Poma a los derechos humanos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Redactamos crónicas ilustradas que denuncian injusticias coloniales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La pluma que denunció la explotación colonial.',
      'Analizamos los testimonios que denunciaron los abusos de la colonia.',
      'creativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La plata de Potosí y la primera moneda mundial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2
      AND titulo='La plata de Potosí y la primera moneda mundial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',2,
      'La plata de Potosí y la primera moneda mundial',
      'Estudia la Casa de la Moneda, las macuquinas y el Real de a Ocho como primera moneda global, y la dinámica económica regional que Potosí generó. Sirve para comprender el rol de Bolivia en la economía mundial.',
      4, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de que el Real de a Ocho circuló de Egipto a Asia como primera moneda global, y dialogamos sobre cómo la plata de Potosí conectó a los continentes desde Bolivia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la ECONOMÍA DE POTOSÍ: la Casa de la Moneda, las macuquinas, el Real de a Ocho y el circuito regional (Yungas, Cochabamba), para comprender su impacto mundial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa del circuito económico potosino y un resumen ilustrado del recorrido mundial del Real de a Ocho, que exponemos con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la plata de Potosí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo el contraste entre riqueza mundial y miseria local. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos críticamente el rol de Potosí en la economía mundial y su costo humano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos el circuito de la plata potosina y el Real de a Ocho como moneda global.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas del circuito económico regional generado por Potosí.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El Real de a Ocho: cuando Potosí movía el mundo.',
      'Analizamos cómo la plata potosina se volvió la primera moneda global.',
      'investigativa',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La estructura administrativa de la colonia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3
      AND titulo='La estructura administrativa de la colonia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',3,
      'La estructura administrativa de la colonia',
      'Aborda el rey, el Consejo de Indias, los virreinatos, audiencias, cabildos y corregimientos, y la creación de la Real Audiencia de Charcas. Sirve para comprender el gobierno colonial que antecede a Bolivia.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la diferencia entre un rey y un presidente, y leemos cómo la corona española designaba virreyes, oidores y corregidores para gobernar el Abya Yala desde lejos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la ADMINISTRACIÓN COLONIAL: el rey, el Consejo de Indias, los virreinatos, audiencias, cabildos y corregimientos, y la Real Audiencia de Charcas, base de la futura Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos con el curso un mapa conceptual jerárquico de la estructura política colonial y ubicamos en un mapa la Real Audiencia de Charcas y sus intendencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la administración colonial? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo cómo Charcas prefiguró el territorio boliviano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos el conocimiento del pasado administrativo como raíz de nuestra nación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la jerarquía política colonial y el rol de la Audiencia de Charcas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas conceptuales y territoriales de la estructura colonial.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del rey al corregidor: la pirámide del poder colonial.',
      'Analizamos cómo España gobernó y controló las colonias americanas.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El ayllu y la hacienda
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3
      AND titulo='El ayllu y la hacienda';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',3,
      'El ayllu y la hacienda',
      'Estudia el ayllu y el ayni, la crisis de la encomienda, el surgimiento de la hacienda, el pongueaje y el yanaconazgo, y el tributo indígenal. Sirve para comprender la lucha por la tierra en el campo.',
      2, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del principio del ayni (si quieres que te ayuden, primero ayuda) que aún se practica en faenas comunitarias, y lo contrastamos con el trabajo de peones en las haciendas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el AYLLU Y LA HACIENDA: el ayni y la marka, la crisis de la encomienda, el surgimiento de la hacienda, el pongueaje y el yanaconazgo, para comprender la lucha por la tierra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo del ayllu, la encomienda y la hacienda, y dialogamos con la comunidad sobre la importancia actual de la tierra. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del ayllu y la hacienda? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la tierra como sustento de las comunidades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la tierra y el trabajo recíproco como fundamento de la vida comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Contrastamos el ayllu, la encomienda y la hacienda como formas de organizar la tierra.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos cuadros comparativos sobre las formas de tenencia de la tierra.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tierra comunal frente a tierra del patrón.',
      'Contrastamos el ayllu comunitario con la hacienda y sus servidumbres.',
      'productiva',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las misiones jesuíticas de Chiquitos y Moxos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3
      AND titulo='Las misiones jesuíticas de Chiquitos y Moxos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',3,
      'Las misiones jesuíticas de Chiquitos y Moxos',
      'Aborda las reducciones jesuíticas del oriente, su organización, el barroco mestizo y el legado musical, hoy patrimonio de la UNESCO. Sirve para valorar el encuentro cultural y el patrimonio del oriente boliviano.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de que las misiones de Chiquitos son Patrimonio de la UNESCO y escuchamos música barroca misional, dialogando sobre cómo mojeños y chiquitanos fusionaron su arte con el europeo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las MISIONES JESUÍTICAS: las reducciones de Chiquitos y Moxos, su organización, el barroco mestizo y el legado musical, para valorar este encuentro cultural del oriente boliviano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Ubicamos en grupos, en un mapa de Bolivia, las misiones chiquitanas y mojeñas y elaboramos un mapa conceptual con sus rasgos artísticos y su valor turístico, que exponemos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las misiones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando el patrimonio del oriente como parte de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos el patrimonio cultural de las misiones como identidad del oriente boliviano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la organización de las misiones y el barroco mestizo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos mapas y esquemas del legado misional de Chiquitos y Moxos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Barroco mestizo: el encuentro sonoro de dos mundos.',
      'Analizamos las misiones del oriente boliviano y su legado patrimonial.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El pueblo afroboliviano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3
      AND titulo='El pueblo afroboliviano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',3,
      'El pueblo afroboliviano',
      'Estudia la trata transatlántica, el trabajo en Potosí y los Yungas, los quilombos, la saya, las estrategias de resistencia afro y la monarquía afroboliviana. Sirve para reconocer al pueblo afroboliviano.',
      1, 6, 'Despatriarcalización y descolonización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la saya afroboliviana y sus tambores, y averiguamos cómo y por qué llegaron las comunidades africanas a Potosí y a los Yungas durante la colonia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el PUEBLO AFROBOLIVIANO: la trata transatlántica, el trabajo en Potosí y los Yungas, los quilombos, la saya y sus resistencias, para reconocer su aporte a nuestra cultura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Investigamos en grupos la canción Zumbi y el significado de palabras de origen africano, y elaboramos un mural sobre la resistencia y la cultura afroboliviana. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del pueblo afroboliviano? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la resistencia afro como parte de la identidad nacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Reconocemos y valoramos al pueblo afroboliviano como parte del Estado Plurinacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos la trata, la resistencia afro y el aporte cultural afroboliviano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos murales e investigaciones sobre la cultura afroboliviana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del tambor esclavizado a la saya libre.',
      'Reconocemos la historia y la resistencia del pueblo afroboliviano.',
      'cultural',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las reformas borbónicas y la reestructuración colonial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3
      AND titulo='Las reformas borbónicas y la reestructuración colonial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',3,
      'Las reformas borbónicas y la reestructuración colonial',
      'Aborda la expulsión de los jesuitas (1767), las intendencias, el aumento de impuestos y la creación del Virreinato del Río de la Plata. Sirve para comprender el descontento que anticipó las rebeliones.',
      2, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la imagen de España como una casa vieja que los Borbones quisieron reformar, y dialogamos sobre por qué subir impuestos y expulsar a los jesuitas generó tanto malestar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las REFORMAS BORBÓNICAS: la expulsión de los jesuitas, las intendencias, el aumento de impuestos y el Virreinato del Río de la Plata, para comprender el descontento colonial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Organizamos en grupos un debate sobre cómo las reformas borbónicas incidieron en el inicio de las rebeliones, e investigamos sus efectos en la Real Audiencia de Charcas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las reformas borbónicas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo cómo prepararon el terreno para la rebeldía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos una mirada crítica sobre las políticas que profundizaron la desigualdad colonial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos las reformas borbónicas y sus consecuencias en Charcas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Argumentamos en debates el vínculo entre las reformas y las rebeliones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reformar la casa vieja: el imperio aprieta más fuerte.',
      'Analizamos cómo las reformas borbónicas profundizaron el descontento colonial.',
      'investigativa',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Conflictos sociales en la colonia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3
      AND titulo='Conflictos sociales en la colonia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',3,
      'Conflictos sociales en la colonia',
      'Estudia los levantamientos de Antonio Gallardo, Alejo Calatayud, el Manifiesto de Agravios de Oruro (1739) y la revolución de 1781 en Oruro. Sirve para comprender la protesta de criollos y mestizos.',
      3, 6, 'Educación en valores sociocomunitarios y derechos humanos', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del Manifiesto de Agravios de Oruro (1739), llamado certificado de nacimiento de la insurrección boliviana, y dialogamos sobre por qué criollos y mestizos se rebelaron. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los CONFLICTOS COLONIALES: los levantamientos de Gallardo y Calatayud, el Manifiesto de Agravios y la revolución de 1781 en Oruro, para comprender la protesta social urbana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Investigamos en grupos a Antonio Gallardo, Alejo Calatayud y Sebastián Pagador, y elaboramos una galería de personajes con su aporte a la historia de Bolivia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de estos conflictos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando estas luchas como raíz de nuestros derechos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la lucha por la justicia como raíz de los derechos de nuestros pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Identificamos los principales conflictos sociales de la colonia y sus líderes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos galerías e investigaciones sobre los levantamientos coloniales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Chispas de rebeldía en las ciudades coloniales.',
      'Analizamos los conflictos sociales que anticiparon la independencia.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las grandes rebeliones indígenas de 1781
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3
      AND titulo='Las grandes rebeliones indígenas de 1781';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',3,
      'Las grandes rebeliones indígenas de 1781',
      'Aborda las rebeliones de Tomás Katari, Túpac Amaru II, Túpac Katari, Bartolina Sisa y Gregoria Apaza, y el cerco a La Paz. Sirve para valorar la resistencia indígena y el papel de las mujeres.',
      4, 6, 'Despatriarcalización y descolonización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del poema a Bartolina Sisa y del cerco de Túpac Katari a La Paz en 1781, y debatimos sobre el rol de la mujer en la lucha y sobre la larga marcha de Tomás Katari. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las GRANDES REBELIONES: Tomás Katari en Chayanta, Túpac Amaru II en el Cusco, y Túpac Katari con Bartolina Sisa cercando La Paz, para valorar la resistencia indígena. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos con el curso una línea de tiempo de las rebeliones de 1780-1781 y una exposición sobre las mujeres que lucharon, que compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las rebeliones indígenas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la resistencia como memoria viva de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valoramos la resistencia indígena y el papel de las mujeres en la lucha por la libertad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explicamos las grandes rebeliones de 1780-1781 y a sus principales líderes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elaboramos líneas de tiempo y exposiciones sobre las rebeliones indígenas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cerco a La Paz: volveré y seré millones.',
      'Valoramos las grandes rebeliones indígenas y el papel de las mujeres.',
      'integrada',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El debate sobre la colonia: ¿conquista o invasión?
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3
      AND titulo='El debate sobre la colonia: ¿conquista o invasión?';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','2°',3,
      'El debate sobre la colonia: ¿conquista o invasión?',
      'Aborda el debate conquista o invasión, la relación metrópoli-periferia, la dependencia y el legado colonial que aún persiste. Sirve para descolonizar la mirada histórica y valorar lo propio.',
      4, 6, 'Despatriarcalización y descolonización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la frase de Galeano sobre superar el colonialismo y la dependencia, y organizamos un juego de roles donde defendemos si lo ocurrido en 1492 fue conquista o invasión. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el DEBATE COLONIAL: conquista o invasión, la relación metrópoli-periferia, la dependencia económica y la herencia cultural que resistió, para descolonizar nuestra mirada histórica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro con la herencia cultural que la colonización no logró borrar, y cerramos con un debate argumentado sobre el legado colonial en Bolivia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí en este debate? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo por qué descolonizar la historia fortalece nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asumimos una mirada descolonizadora y valoramos la herencia cultural propia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Argumentamos el debate conquista o invasión y la relación metrópoli-periferia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Participamos en juegos de roles y debates sobre el legado colonial.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Poner la historia en debate para descolonizarla.',
      'Debatimos el legado de la colonia y descolonizamos nuestra mirada histórica.',
      'ludica',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3i — Secundaria · Biología-Geografía · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: los ecosistemas y la biodiversidad, el ser humano y la
--   salud, la población y la geografía humana de Bolivia, y el cuidado del
--   medio ambiente y la Madre Tierra.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','1°',3,1,
 'Desarrollamos la comprensión científica de la vida y del territorio mediante el estudio de los ecosistemas y la biodiversidad, el ser humano y la salud, la geografía humana de Bolivia y el cuidado del medio ambiente, para fortalecer la conciencia ambiental y el compromiso con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en ecosistemas, salud, geografía humana y ambiente. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','1°',3,1,
 'Investigamos los ecosistemas y la biodiversidad de Bolivia, el cuidado de la salud, la población y las actividades humanas y los problemas ambientales, asumiendo compromisos de conservación y desarrollo sostenible en armonía con la Madre Tierra.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en conservación y desarrollo sostenible. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','1°',3,
 'Los ecosistemas y la biodiversidad',
 'El ecosistema: factores bióticos y abióticos. Las relaciones entre los seres vivos: cadenas y redes tróficas (productores, consumidores, descomponedores). El flujo de energía y los ciclos de la materia. El equilibrio ecológico. La biodiversidad de Bolivia y sus ecosistemas. Las especies endémicas y en peligro. Las áreas protegidas como estrategia de conservación.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','1°',3,
 'El ser humano y la salud',
 'El ser humano como ser vivo: panorama de los sistemas del cuerpo (nutrición, relación, reproducción). La salud integral: física, mental y social. La alimentación equilibrada y la nutrición en la adolescencia. La prevención de enfermedades y la importancia de las vacunas. Los cambios de la pubertad y el autocuidado. La salud comunitaria.',
 2, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','1°',3,
 'La población y la geografía humana de Bolivia',
 'La población de Bolivia: distribución, crecimiento y densidad. La población urbana y rural. Las migraciones internas y externas. La división política: departamentos, provincias y municipios. Las actividades económicas y los recursos por región. La relación entre la población y el territorio. Los pueblos indígena originario campesinos.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','1°',3,
 'El cuidado del medio ambiente y la Madre Tierra',
 'Los problemas ambientales: contaminación, deforestación, pérdida de biodiversidad. El cambio climático y sus evidencias en Bolivia (retroceso de glaciares, sequías, inundaciones). Las 3R y la gestión de residuos. El desarrollo sostenible y el Vivir Bien (Suma Qamaña). Los derechos de la Madre Tierra (Ley 071). Las acciones locales de conservación y la ciudadanía ambiental.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La red de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=3 AND titulo='Los ecosistemas y la biodiversidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos un ecosistema boliviano (la puna, la amazonía) y los seres que lo habitan. Los estudiantes proponen "quién se come a quién" y arman una cadena. Conversamos sobre qué pasaría si desaparece un eslabón (por caza o deforestación). Conectamos con la biodiversidad única de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos el ECOSISTEMA (factores bióticos y abióticos) y las RELACIONES tróficas: cadenas y redes (productores, consumidores, descomponedores), el flujo de energía y los ciclos de la materia. Comprendemos el EQUILIBRIO ECOLÓGICO. Estudiamos la BIODIVERSIDAD de Bolivia, las especies endémicas y en peligro y las ÁREAS PROTEGIDAS como conservación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes construyen la red trófica de un ecosistema boliviano y analizan el efecto de la pérdida de un eslabón. Investigan un área protegida o una especie en peligro de Bolivia y elaboran una ficha-afiche con su importancia y amenazas. Presentan propuestas de conservación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ecosistemas y la biodiversidad? ¿Cómo lo aprendí? ¿Por qué el equilibrio ecológico es frágil? ¿Qué puedo hacer para proteger la biodiversidad de Bolivia? Valoramos la riqueza natural del país y nuestra responsabilidad de cuidarla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biodiversidad y el equilibrio de los ecosistemas de Bolivia y asume compromisos concretos de conservación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el ecosistema, las relaciones tróficas, el equilibrio ecológico y la biodiversidad y conservación en Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye redes tróficas, analiza el efecto de la pérdida de un eslabón e investiga un área protegida o especie en peligro.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La red de la vida',
    'Estudio de los ecosistemas y las redes tróficas de Bolivia con investigación de áreas protegidas y propuestas de conservación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cuerpo sano, vida plena"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=3 AND titulo='El ser humano y la salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos con respeto sobre los cambios que notan en su cuerpo y sus emociones a esta edad y sobre qué entienden por estar sano. Recogen de forma anónima dudas sobre la salud y la adolescencia. Analizan etiquetas de alimentos y conversan sobre la alimentación de los adolescentes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos al SER HUMANO como ser vivo y un panorama de los sistemas del cuerpo. Comprendemos la SALUD INTEGRAL (física, mental y social), la ALIMENTACIÓN equilibrada y la nutrición en la ADOLESCENCIA. Conocemos la PREVENCIÓN de enfermedades y la importancia de las VACUNAS, los cambios de la PUBERTAD y el autocuidado, y la salud comunitaria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Cada estudiante elabora un "plan de vida saludable" para la adolescencia (alimentación, actividad física, descanso, salud emocional). En grupos crean una campaña sobre un tema de salud (alimentación, vacunas, higiene, salud mental) para la comunidad escolar. Respondemos juntos, con respeto, las dudas recogidas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el ser humano y la salud? ¿Cómo lo aprendí? ¿Qué hábito de salud voy a mejorar en la adolescencia? ¿Por qué la salud es física, mental y social? Valoramos el cuidado integral de nuestro cuerpo y nuestras emociones al crecer. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora y asume el cuidado integral de su salud física, mental y social y aborda con madurez los cambios de la adolescencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la salud integral, la alimentación en la adolescencia, la prevención de enfermedades y los cambios de la pubertad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un plan de vida saludable y participa en una campaña de salud para la comunidad escolar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuerpo sano, vida plena',
    'Estudio de la salud integral y la adolescencia con un plan de vida saludable y una campaña de salud escolar.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Bolivia: su gente y su territorio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=3 AND titulo='La población y la geografía humana de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos datos y mapas de la población de Bolivia (dónde vive más gente, ciudades grandes, zonas despobladas). Los estudiantes conversan sobre por qué la gente migra del campo a la ciudad y sobre las actividades económicas de su región. Conectamos la población con el territorio y sus recursos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la POBLACIÓN de Bolivia: distribución, crecimiento y densidad; población URBANA y RURAL; las MIGRACIONES internas y externas. Repasamos la DIVISIÓN POLÍTICA (departamentos, provincias, municipios). Conocemos las ACTIVIDADES ECONÓMICAS y los recursos por región y la relación población-territorio, y los pueblos indígena originario campesinos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes elaboran gráficos sobre la población de Bolivia (urbana/rural, por departamento) e interpretan los datos. Investigan las actividades económicas de una región y las representan en un mapa temático. Analizan las causas y efectos de la migración campo-ciudad y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la población y la geografía humana de Bolivia? ¿Cómo lo aprendí? ¿Por qué la gente se concentra en ciertas zonas y migra? ¿Cómo se relaciona la población con su territorio y recursos? Valoramos la diversidad humana de Bolivia y el equilibrio entre la población y la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad humana de Bolivia y reflexiona críticamente sobre la relación entre la población, el territorio y los recursos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la distribución de la población, las migraciones, la división política y las actividades económicas de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora e interpreta gráficos y mapas temáticos de la población y la economía de Bolivia y analiza la migración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia: su gente y su territorio',
    'Estudio de la población y la geografía humana de Bolivia con gráficos, mapas temáticos y análisis de la migración.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Guardianes de la Madre Tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=3 AND titulo='El cuidado del medio ambiente y la Madre Tierra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos noticias e imágenes sobre problemas ambientales de Bolivia (deforestación en la Amazonía, retroceso de glaciares, contaminación de ríos, incendios). Los estudiantes identifican causas y consecuencias y conversan sobre cómo afectan a la vida y a las comunidades. Reflexionan sobre su propia huella ambiental. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos los PROBLEMAS AMBIENTALES (contaminación, deforestación, pérdida de biodiversidad) y el CAMBIO CLIMÁTICO con sus evidencias en Bolivia. Conocemos las 3R y la gestión de residuos, el DESARROLLO SOSTENIBLE y el VIVIR BIEN (Suma Qamaña), los DERECHOS DE LA MADRE TIERRA (Ley 071) y las acciones locales de conservación y la ciudadanía ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes diseñan un PROYECTO ambiental para su escuela o comunidad (gestión de residuos, ahorro de agua/energía, reforestación, huerto) con objetivos y acciones concretas, y lo presentan. Cada estudiante asume compromisos personales de ciudadanía ambiental. Si es posible, ejecutan una acción concreta. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre el cuidado del medio ambiente y la Madre Tierra? ¿Cómo lo aprendí? ¿Qué problema ambiental me preocupa más y cómo puedo aportar? ¿Qué significa el Vivir Bien en armonía con la naturaleza? Valoramos nuestro rol como guardianes de la Madre Tierra y ciudadanos ambientales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume una ciudadanía ambiental responsable y el compromiso de cuidar la Madre Tierra desde el Vivir Bien.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los problemas ambientales y el cambio climático en Bolivia, las 3R, el desarrollo sostenible y los derechos de la Madre Tierra.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Diseña y presenta un proyecto ambiental para su escuela o comunidad y asume compromisos de ciudadanía ambiental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Guardianes de la Madre Tierra',
    'Estudio de los problemas ambientales y el desarrollo sostenible con un proyecto ambiental para la escuela o comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '1°' AND c.trimestre = 3;

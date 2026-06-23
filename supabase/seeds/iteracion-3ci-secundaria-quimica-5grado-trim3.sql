-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ci — Secundaria · Química · 5° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: la química analítica cualitativa y cuantitativa, la
--   química ambiental y el análisis del agua, el aire y el suelo, y la
--   química industrial y los recursos de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','5°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la química analítica cualitativa y cuantitativa, la química ambiental y la química industrial de Bolivia, a través de la experimentación, para comprender el análisis de la materia y promover su aprovechamiento responsable y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en química analítica, ambiental e industrial. Verbo: Desarrollamos.'),
('Secundaria','Química','5°',3,1,
 'Investigamos las técnicas de análisis cualitativo y cuantitativo, el análisis ambiental del agua, el aire y el suelo y la química industrial de los recursos de Bolivia, mediante experimentos, para relacionar la química con la salud, la producción y el cuidado del ambiente al concluir el quinto grado.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','5°',3,
 'La química analítica cualitativa',
 'La química analítica y su importancia. El análisis cualitativo: la identificación de las sustancias y sus componentes. Las reacciones de identificación (ensayos a la llama, precipitación, formación de color). El reconocimiento de cationes y aniones (nociones). Los indicadores. La cromatografía como técnica de separación e identificación. Las técnicas de laboratorio y las normas de seguridad. La aplicación del análisis cualitativo en la salud, la industria y el ambiente.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',3,
 'La química analítica cuantitativa',
 'El análisis cuantitativo: la determinación de la cantidad de una sustancia. La gravimetría (medición de masa) y la volumetría (medición de volumen). La titulación o valoración ácido-base y redox. El punto de equivalencia y los indicadores. Los cálculos en el análisis cuantitativo. La precisión, la exactitud y el manejo de los errores. El análisis instrumental (espectrofotometría, nociones). La aplicación del análisis cuantitativo en el control de calidad.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',3,
 'La química ambiental',
 'La química del ambiente: el agua, el aire y el suelo. Los contaminantes químicos y sus efectos. El análisis de la calidad del agua (pH, dureza, oxígeno disuelto, contaminantes). El análisis del aire y la contaminación atmosférica. La contaminación del suelo y los agroquímicos. El tratamiento de aguas y de residuos. La química verde y la prevención de la contaminación. El monitoreo ambiental y su importancia en Bolivia. La química al servicio del cuidado del ambiente.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','5°',3,
 'La química industrial y los recursos de Bolivia',
 'La industria química y los grandes procesos de producción. La química aplicada a la transformación de los recursos de Bolivia: la minería y la metalurgia, los hidrocarburos y la petroquímica, el litio y las baterías, la industria alimentaria y agroindustrial. El valor agregado y la industrialización. El control de calidad y la normativa. La química verde en la industria. La química al servicio del desarrollo productivo, soberano y sostenible de Bolivia.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Identificar la materia: análisis cualitativo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=3 AND titulo='La química analítica cualitativa';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos un ensayo a la llama (los colores característicos de distintos metales) y una cromatografía de tinta. Los estudiantes ven cómo la química permite "descubrir" qué hay en una muestra. Recuperan los indicadores y las reacciones de 3°-4° y descubren la química analítica cualitativa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA ANALÍTICA y el ANÁLISIS CUALITATIVO: la identificación de sustancias, las REACCIONES de identificación (ENSAYOS A LA LLAMA, precipitación, color), el reconocimiento de CATIONES y ANIONES, los INDICADORES y la CROMATOGRAFÍA como técnica de separación e identificación. Estudiamos las técnicas de laboratorio, las normas de SEGURIDAD y las aplicaciones en la salud, la industria y el ambiente. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan ensayos de identificación sencillos (ensayo a la llama, una cromatografía en papel de tintas o pigmentos vegetales) e interpretan los resultados. Diseñan y ejecutan un análisis cualitativo para identificar una sustancia desconocida o separar los componentes de una mezcla, registrando el procedimiento y presentando sus hallazgos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el análisis cualitativo? ¿Cómo lo aprendí? ¿Cómo identifica la química lo que hay en una muestra? ¿Dónde se aplica (forense, salud, ambiente, industria)? ¿Qué cuidados de seguridad seguí? Valoramos la química analítica como herramienta para conocer la composición de la materia con rigor y seguridad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y seguridad en el laboratorio y valora la química analítica para conocer la composición de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el análisis cualitativo, las reacciones de identificación, la cromatografía y las técnicas y la seguridad de laboratorio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza ensayos de identificación y diseña y ejecuta un análisis cualitativo de una sustancia o una mezcla con seguridad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Identificar la materia: análisis cualitativo',
    'Estudio de la química analítica cualitativa con ensayos de identificación y un análisis de una sustancia o mezcla.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Medir con precisión: análisis cuantitativo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=3 AND titulo='La química analítica cuantitativa';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Nos preguntamos no solo qué hay en una muestra, sino cuánto: cuánto ácido tiene un vinagre, cuánta cal un agua. Los estudiantes ven que se necesita medir con precisión. Recuperan la titulación y el pH de 4° y profundizan en el análisis cuantitativo: la volumetría y la gravimetría. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el ANÁLISIS CUANTITATIVO: la determinación de la cantidad de una sustancia, la GRAVIMETRÍA (masa) y la VOLUMETRÍA (volumen), la TITULACIÓN ácido-base y REDOX, el PUNTO DE EQUIVALENCIA y los indicadores, los CÁLCULOS, la PRECISIÓN y la EXACTITUD y el manejo de ERRORES, y el análisis INSTRUMENTAL (espectrofotometría), con aplicación al CONTROL DE CALIDAD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan una titulación ácido-base (por ejemplo, determinar la acidez de un vinagre con una base) y calculan la concentración a partir del punto de equivalencia, analizando la precisión y los errores. Aplican el análisis cuantitativo a un control de calidad real (un alimento, un agua) y presentan sus resultados con sus cálculos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el análisis cuantitativo? ¿Cómo lo aprendí? ¿Cómo determino cuánto hay de una sustancia? ¿Por qué importan la precisión y la exactitud? ¿Cómo se aplica al control de calidad? Valoramos la química cuantitativa para garantizar la calidad y la seguridad de los productos con rigor científico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra precisión y rigor y valora la química cuantitativa para garantizar la calidad y la seguridad de los productos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el análisis cuantitativo, la gravimetría, la volumetría, la titulación, la precisión y la exactitud.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza una titulación, calcula la concentración a partir del punto de equivalencia y aplica el análisis a un control de calidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir con precisión: análisis cuantitativo',
    'Estudio del análisis cuantitativo con una titulación ácido-base y el control de calidad de un producto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La química del ambiente"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=3 AND titulo='La química ambiental';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Analizamos casos de contaminación del agua, el aire y el suelo de Bolivia (minería, agroquímicos, residuos) y nos preguntamos cómo se mide y se previene. Los estudiantes reconocen los contaminantes químicos. Recuperan la química ambiental de 3° y la profundizan con el análisis de la calidad ambiental y la química verde. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA del AMBIENTE (agua, aire, suelo), los CONTAMINANTES químicos y sus efectos, el ANÁLISIS de la calidad del AGUA (pH, dureza, oxígeno disuelto, contaminantes), del AIRE y del SUELO. Estudiamos el TRATAMIENTO de aguas y residuos, la QUÍMICA VERDE y la prevención de la contaminación y el MONITOREO ambiental, con su importancia en Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan un análisis sencillo de la calidad de una muestra de agua de su comunidad (pH, turbidez, presencia de contaminantes con métodos accesibles) e interpretan los resultados. Investigan un problema de contaminación química de su región y proponen medidas de tratamiento o prevención según la química verde, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química ambiental? ¿Cómo lo aprendí? ¿Cómo se mide la calidad del agua y del aire? ¿Qué contamina mi región y cómo se previene? ¿Qué propone la química verde? Valoramos la química al servicio del cuidado del ambiente y el monitoreo como herramienta para proteger la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el compromiso con el cuidado del ambiente y valora el monitoreo y la química verde para proteger la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química ambiental, los contaminantes, el análisis de la calidad del agua, el aire y el suelo y la química verde.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Analiza la calidad de una muestra de agua e investiga un problema de contaminación proponiendo medidas de prevención.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química del ambiente',
    'Estudio de la química ambiental con el análisis de la calidad del agua y propuestas de prevención de la contaminación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La química industrial de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=3 AND titulo='La química industrial y los recursos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Seguimos la transformación de los recursos de Bolivia: del mineral al metal, del gas a la urea, del litio a la batería. Los estudiantes ven el valor de industrializar con química. Recuperan la química industrial de 3°-4° y la profundizan con los grandes procesos y la industrialización de los recursos de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la INDUSTRIA QUÍMICA y los grandes procesos, y la química aplicada a la transformación de los RECURSOS de Bolivia: la MINERÍA y la METALURGIA, los HIDROCARBUROS y la PETROQUÍMICA, el LITIO y las baterías, y la industria ALIMENTARIA y agroindustrial. Estudiamos el VALOR AGREGADO y la industrialización, el CONTROL DE CALIDAD y la normativa y la QUÍMICA VERDE en la industria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes investigan un proceso de la industria química de Bolivia (la metalurgia, la planta de urea, la del litio, una agroindustria) y elaboran un diagrama del proceso con su química y su valor agregado. Proponen mejoras de química verde y de industrialización sostenible para un recurso de su región y las presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química industrial de Bolivia? ¿Cómo lo aprendí? ¿Por qué conviene industrializar nuestros recursos con química? ¿Cómo equilibrar producción y ambiente? ¿Qué papel puede tener la química en el futuro de Bolivia? Valoramos la química como motor del desarrollo productivo, soberano y sostenible de Bolivia al concluir el quinto grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química como motor del desarrollo productivo, soberano y sostenible de Bolivia con responsabilidad ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química industrial, la transformación de los recursos de Bolivia, el valor agregado y la química verde industrial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un proceso de la industria química de Bolivia, lo diagrama y propone mejoras de química verde y sostenibilidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química industrial de Bolivia',
    'Estudio de la química industrial y la industrialización de los recursos de Bolivia con un diagrama de proceso y propuestas sostenibles.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '5°' AND c.trimestre = 3;

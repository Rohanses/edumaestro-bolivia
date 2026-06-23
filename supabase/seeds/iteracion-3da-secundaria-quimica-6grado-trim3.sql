-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3da — Secundaria · Química · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- Numeración: tras 3cz continúa 3da (estilo planilla, doble letra).
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de la Química de Secundaria: la química verde y la sostenibilidad,
--   la química de la energía, los nuevos materiales y el proyecto integrador.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','6°',3,1,
 'Desarrollamos el pensamiento científico y la conciencia ambiental mediante el estudio de la química verde, la química de la energía y los nuevos materiales y un proyecto integrador, a través de la investigación, para aplicar la química al desarrollo sostenible y soberano de Bolivia al culminar la secundaria.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante A: énfasis en química verde, energía y proyecto. Verbo: Desarrollamos.'),
('Secundaria','Química','6°',3,1,
 'Investigamos la química verde y la sostenibilidad, la química de la energía y los nuevos materiales, y desarrollamos un proyecto de investigación química, valorando la química al servicio de la vida, para aportar al desarrollo sostenible de Bolivia y la humanidad.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en la química al servicio del desarrollo sostenible. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','6°',3,
 'La química verde y la sostenibilidad',
 'Los principios de la química verde. La prevención de la contaminación en su origen. La economía atómica y la eficiencia de las reacciones. Los disolventes y reactivos más seguros. Las materias primas renovables. La reducción de residuos y el diseño de productos degradables. La química y los Objetivos de Desarrollo Sostenible. La ética y la responsabilidad del químico. La aplicación de la química verde a los procesos productivos de Bolivia para un desarrollo sostenible.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','6°',3,
 'La química de la energía',
 'La química y las fuentes de energía. Los combustibles fósiles y su química y su impacto. Las energías renovables y la química (biocombustibles, hidrógeno, solar). Las celdas de combustible y las baterías. El almacenamiento de la energía y el litio. La transición energética y la descarbonización. La química al servicio de una matriz energética limpia. El potencial energético de Bolivia (gas, litio, energías renovables) y su aprovechamiento sostenible.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',3,
 'Los nuevos materiales y los desafíos del futuro',
 'La química de los nuevos materiales. Los nanomateriales y la nanotecnología. Los materiales inteligentes y funcionales. Los biomateriales y los materiales sostenibles. Los polímeros avanzados y biodegradables. La química frente a los grandes desafíos (agua, alimentos, salud, ambiente). La química y la innovación tecnológica. Las fronteras de la química y su rol en el futuro de la humanidad y el desarrollo de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',3,
 'El proyecto de investigación química integrador',
 'El proyecto de investigación química como síntesis de la formación. La identificación de un problema o necesidad del contexto abordable con la química. La formulación de preguntas e hipótesis. El diseño experimental y la metodología. La investigación documental y experimental. El análisis de resultados y las conclusiones. La comunicación científica del proyecto. La química al servicio de la comunidad y el ambiente. La presentación y la valoración del proyecto como cierre de la formación en química.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Química verde: cuidar haciendo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=3 AND titulo='La química verde y la sostenibilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos un proceso químico contaminante con uno diseñado para no generar residuos, y nos preguntamos cómo hacer química cuidando la Madre Tierra. Los estudiantes descubren la química verde. Recuperan la química ambiental de 5° y la profundizan como un nuevo modo de hacer química. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los PRINCIPIOS de la QUÍMICA VERDE, la PREVENCIÓN de la contaminación en su ORIGEN, la ECONOMÍA ATÓMICA y la EFICIENCIA, los DISOLVENTES y reactivos más SEGUROS, las MATERIAS PRIMAS RENOVABLES, la REDUCCIÓN de RESIDUOS y los productos DEGRADABLES, la química y los ODS y la ÉTICA y la RESPONSABILIDAD del químico, aplicadas a los procesos de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes evalúan un proceso químico cotidiano o industrial según los principios de la química verde y proponen mejoras (menos residuos, materias primas renovables, mayor eficiencia). Rediseñan o documentan un proceso más sostenible para su contexto y lo presentan vinculándolo con los ODS. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química verde? ¿Cómo lo aprendí? ¿Cómo prevenir la contaminación desde el diseño? ¿Qué es la economía atómica? ¿Cómo se relaciona con los ODS? Valoramos la química verde como un compromiso ético del químico con el cuidado de la Madre Tierra y el desarrollo sostenible. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume la química verde como compromiso ético con el cuidado de la Madre Tierra y el desarrollo sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los principios de la química verde, la economía atómica, las materias primas renovables y su vínculo con los ODS.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Evalúa un proceso químico según la química verde y rediseña una alternativa más sostenible vinculada a los ODS.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química verde: cuidar haciendo',
    'Estudio de la química verde con la evaluación y el rediseño de un proceso químico más sostenible vinculado a los ODS.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La química de la energía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=3 AND titulo='La química de la energía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Analizamos cómo obtenemos energía hoy (combustibles fósiles) y las alternativas limpias (biocombustibles, hidrógeno, baterías de litio). Los estudiantes ven el rol de la química en la transición energética. Recuperan la termoquímica y la electroquímica de T1-T2 y las aplican a la energía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la química y las FUENTES DE ENERGÍA, los COMBUSTIBLES FÓSILES y su IMPACTO, las ENERGÍAS RENOVABLES y la química (BIOCOMBUSTIBLES, HIDRÓGENO, solar), las CELDAS DE COMBUSTIBLE y las BATERÍAS, el ALMACENAMIENTO y el LITIO, la TRANSICIÓN ENERGÉTICA y la DESCARBONIZACIÓN y el potencial energético de BOLIVIA (gas, litio, renovables). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes comparan fuentes de energía por su química, su rendimiento y su impacto ambiental, y elaboran un biocombustible sencillo o documentan una tecnología (hidrógeno, batería de litio). Proponen una matriz energética sostenible para Bolivia aprovechando sus recursos, y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química de la energía? ¿Cómo lo aprendí? ¿Qué impacto tienen los combustibles fósiles? ¿Qué aportan las energías renovables? ¿Cómo puede liderar Bolivia con su litio y gas? Valoramos la química para impulsar una transición hacia una energía limpia, soberana y sostenible para Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química para impulsar una transición hacia una energía limpia, soberana y sostenible para Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química de las fuentes de energía, las renovables, las baterías, el almacenamiento y la transición energética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Compara fuentes de energía por su química e impacto y propone una matriz energética sostenible para Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la energía',
    'Estudio de la química de la energía con la comparación de fuentes y una propuesta de matriz energética sostenible para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los materiales del futuro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=3 AND titulo='Los nuevos materiales y los desafíos del futuro';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Exploramos materiales sorprendentes: nanomateriales, materiales que se autorreparan, biomateriales y plásticos biodegradables. Los estudiantes imaginan cómo la química resuelve desafíos del futuro. Recuperan los polímeros y materiales de 5° y los proyectan hacia la innovación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la química de los NUEVOS MATERIALES, los NANOMATERIALES y la NANOTECNOLOGÍA, los materiales INTELIGENTES y funcionales, los BIOMATERIALES y materiales SOSTENIBLES, los POLÍMEROS AVANZADOS y BIODEGRADABLES, la química frente a los grandes DESAFÍOS (AGUA, ALIMENTOS, SALUD, AMBIENTE), la INNOVACIÓN tecnológica y las FRONTERAS de la química. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes investigan un nuevo material o una innovación química (nanomaterial, biomaterial, material inteligente) y cómo aborda un gran desafío (agua, alimentos, salud, ambiente). Elaboran o documentan un material sostenible y proponen una aplicación para Bolivia, presentando su trabajo con visión de futuro. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los nuevos materiales? ¿Cómo lo aprendí? ¿Qué pueden lograr los nanomateriales y los materiales inteligentes? ¿Cómo aborda la química los desafíos del futuro? ¿Qué papel puede tener Bolivia? Valoramos la química de los materiales como motor de innovación para resolver los grandes desafíos de la humanidad con sostenibilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química de los materiales como motor de innovación para resolver los desafíos de la humanidad con sostenibilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los nuevos materiales, la nanotecnología, los biomateriales y el rol de la química frente a los grandes desafíos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un nuevo material o innovación química y propone una aplicación sostenible para un desafío de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los materiales del futuro',
    'Estudio de los nuevos materiales y la nanotecnología con la investigación de una innovación química para un desafío de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Proyecto de investigación química"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=3 AND titulo='El proyecto de investigación química integrador';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Identificamos un problema o necesidad de nuestra comunidad que la química pueda abordar (calidad del agua, un producto local, un residuo, una sustancia natural). Los estudiantes asumen el reto de investigar. Integran toda su formación química en un proyecto final con impacto real. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el PROYECTO de INVESTIGACIÓN química como síntesis: la identificación del PROBLEMA, la formulación de PREGUNTAS e HIPÓTESIS, el DISEÑO EXPERIMENTAL y la METODOLOGÍA, la investigación DOCUMENTAL y EXPERIMENTAL, el ANÁLISIS de RESULTADOS y las CONCLUSIONES, la COMUNICACIÓN científica y la química al servicio de la COMUNIDAD y el AMBIENTE. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Como proyecto final integrador, los estudiantes desarrollan una investigación química sobre el problema elegido: formulan hipótesis, diseñan y ejecutan experimentos (o una investigación documental rigurosa), analizan resultados y concluyen. Comunican el proyecto con rigor científico y proponen su aplicación, presentándolo como cierre de la formación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí con mi proyecto de investigación química? ¿Cómo lo aprendí? ¿Cómo apliqué el método científico? ¿Qué aporta mi proyecto a la comunidad? ¿Para qué me servirá la química? Valoramos la química como una ciencia al servicio de la vida, la comunidad y el desarrollo sostenible al culminar la secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química como ciencia al servicio de la vida, la comunidad y el desarrollo sostenible y demuestra rigor y compromiso.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el proceso de investigación química: problema, hipótesis, diseño experimental, análisis y comunicación científica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Desarrolla un proyecto de investigación química sobre un problema de la comunidad y comunica sus resultados con rigor.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Proyecto de investigación química',
    'Proyecto de investigación química integrador sobre un problema de la comunidad como cierre de la formación en química.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '6°' AND c.trimestre = 3;

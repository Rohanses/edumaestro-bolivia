-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cz — Secundaria · Química · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (química física) → la ELECTROQUÍMICA y la QUÍMICA
--   NUCLEAR: las reacciones redox, las pilas, la electrólisis y el litio de
--   Bolivia y la química nuclear.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','6°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las reacciones redox, las pilas, la electrólisis y la química nuclear, a través de la experimentación y la resolución de problemas, para comprender la relación entre la química y la electricidad y su aplicación en la energía y la industrialización del litio de Bolivia.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en electroquímica y química nuclear. Verbo: Desarrollamos.'),
('Secundaria','Química','6°',2,1,
 'Investigamos las reacciones de oxidación-reducción, el funcionamiento de las pilas y la electrólisis y la química nuclear, mediante experimentos y cálculos, para relacionar la química con la energía y comprender la industrialización del litio y los usos de la radiactividad.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación energética. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','6°',2,
 'Las reacciones de oxidación-reducción',
 'Los conceptos de oxidación y reducción. El número de oxidación y su determinación. Los agentes oxidantes y reductores. El balanceo de ecuaciones redox (por el método del ion-electrón). Las semirreacciones de oxidación y reducción. Las reacciones redox en la vida cotidiana (combustión, respiración, oxidación de metales). La importancia de las reacciones redox en la biología, la industria y la naturaleza. La resolución de problemas de balanceo redox.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','6°',2,
 'Las pilas y las celdas galvánicas',
 'La conversión de energía química en eléctrica. La celda galvánica o pila: estructura (electrodos, ánodo, cátodo, puente salino). El potencial de electrodo y la serie electroquímica. La fuerza electromotriz de una pila y su cálculo. Las pilas y baterías comerciales (pila seca, batería de plomo, baterías de litio). La espontaneidad de las reacciones redox. Las aplicaciones de las pilas en la tecnología. La importancia de las baterías de litio para la energía y Bolivia.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',2,
 'La electrólisis y sus aplicaciones',
 'La electrólisis: la conversión de energía eléctrica en química. La celda electrolítica y su funcionamiento. Las leyes de Faraday de la electrólisis. La electrólisis del agua y de sales fundidas y disoluciones. Las aplicaciones industriales: la obtención de metales (aluminio, litio), la galvanoplastia, la purificación de metales. La producción de litio metálico y su importancia. La electroquímica al servicio de la industrialización de los recursos de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',2,
 'La química nuclear y la radioquímica',
 'El núcleo atómico y su estabilidad. La radiactividad natural y artificial. Los tipos de radiación (alfa, beta, gamma) y las reacciones nucleares. La desintegración radiactiva y el período de semidesintegración. La fisión y la fusión nuclear. La energía nuclear y sus usos. Las aplicaciones de la radioquímica (datación, medicina nuclear, trazadores, conservación de alimentos). Los riesgos de la radiación y la protección. El uso responsable y ético de la química nuclear.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Ganar y perder electrones: redox"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=2 AND titulo='Las reacciones de oxidación-reducción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos cómo un clavo se oxida, cómo un metal desplaza a otro de una disolución y cómo arde un combustible. Los estudiantes ven que en todo ello hay transferencia de electrones. Recuperan las reacciones químicas de 4°-5° y descubren las reacciones redox y el número de oxidación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la OXIDACIÓN y la REDUCCIÓN, el NÚMERO DE OXIDACIÓN y su determinación, los AGENTES OXIDANTES y REDUCTORES, el BALANCEO de ecuaciones REDOX (método del ION-ELECTRÓN), las SEMIRREACCIONES y las reacciones redox en la vida (COMBUSTIÓN, RESPIRACIÓN, oxidación de METALES), con su importancia en la biología, la industria y la naturaleza. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes determinan números de oxidación, identifican el agente oxidante y reductor y balancean ecuaciones redox por el método del ion-electrón. Realizan una experiencia de una reacción redox (desplazamiento de metales, oxidación) e interpretan la transferencia de electrones, presentando su trabajo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones redox? ¿Cómo lo aprendí? ¿Qué es oxidarse y reducirse? ¿Cómo balanceo una redox? ¿Dónde encuentro reacciones redox en la vida? Valoramos las reacciones redox por estar en la base de la respiración, la combustión, la corrosión y la producción de energía eléctrica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y valora las reacciones redox por estar en la base de la respiración, la combustión y la energía eléctrica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la oxidación-reducción, el número de oxidación, los agentes redox y el balanceo por el método del ion-electrón.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Balancea ecuaciones redox por el método del ion-electrón y realiza e interpreta una experiencia de reacción redox.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ganar y perder electrones: redox',
    'Estudio de las reacciones redox con el balanceo por el método del ion-electrón y una experiencia de reacción redox.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "De la química a la electricidad: las pilas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=2 AND titulo='Las pilas y las celdas galvánicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Construimos una pila casera (con frutas o metales y disolución) que enciende un LED, y revisamos las baterías que usamos. Los estudiantes ven cómo una reacción redox genera electricidad. Aplican las redox de C1 a las celdas galvánicas y al potencial de electrodo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la conversión de energía QUÍMICA en ELÉCTRICA, la CELDA GALVÁNICA o PILA (ELECTRODOS, ÁNODO, CÁTODO, PUENTE SALINO), el POTENCIAL DE ELECTRODO y la SERIE ELECTROQUÍMICA, la FUERZA ELECTROMOTRIZ y su cálculo, las PILAS y BATERÍAS comerciales (pila seca, batería de plomo, BATERÍAS DE LITIO), la ESPONTANEIDAD redox y la importancia del LITIO para Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen una pila y calculan la fuerza electromotriz de celdas usando la serie de potenciales, identificando ánodo y cátodo. Investigan las baterías de litio y la importancia estratégica del litio de Bolivia para la energía, y presentan un análisis sobre su potencial de industrialización. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las pilas y las celdas galvánicas? ¿Cómo lo aprendí? ¿Cómo genera electricidad una reacción redox? ¿Cómo calculo la fem? ¿Por qué es estratégico el litio de Bolivia? Valoramos la electroquímica de las pilas y el litio boliviano como claves para la energía y el desarrollo del país. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la electroquímica de las pilas y el litio boliviano como claves para la energía y el desarrollo del país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la celda galvánica, el potencial de electrodo, la serie electroquímica, la fem y las baterías de litio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye una pila, calcula la fem con la serie de potenciales e investiga la importancia del litio de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'De la química a la electricidad: las pilas',
    'Estudio de las celdas galvánicas con la construcción de una pila, el cálculo de la fem y la importancia del litio de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La electrólisis y el litio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=2 AND titulo='La electrólisis y sus aplicaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hacemos la electrólisis del agua y vemos cómo la corriente la descompone en hidrógeno y oxígeno, y hablamos de cómo se obtienen el aluminio y el litio. Los estudiantes ven el proceso inverso a la pila. Aplican la electroquímica de C2 a la electrólisis y la industrialización. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ELECTRÓLISIS (energía ELÉCTRICA a QUÍMICA), la CELDA ELECTROLÍTICA y su funcionamiento, las LEYES DE FARADAY de la electrólisis, la electrólisis del AGUA y de sales fundidas y disoluciones, las APLICACIONES industriales (obtención de ALUMINIO y LITIO, GALVANOPLASTIA, purificación de metales) y la producción de LITIO metálico al servicio de la industrialización de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan la electrólisis del agua o de una sal e identifican los productos en cada electrodo, aplicando las leyes de Faraday en cálculos sencillos. Investigan el proceso de obtención del litio y proponen ideas para su industrialización sostenible en Bolivia, presentando su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electrólisis y el litio? ¿Cómo lo aprendí? ¿Cómo descompone la electricidad a las sustancias? ¿Cómo se obtienen los metales por electrólisis? ¿Cómo industrializar el litio con valor agregado? Valoramos la electrólisis como base de la industrialización de los recursos de Bolivia con soberanía y sostenibilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la electrólisis como base de la industrialización de los recursos de Bolivia con soberanía y sostenibilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la electrólisis, la celda electrolítica, las leyes de Faraday y la obtención electrolítica de metales y del litio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza la electrólisis identificando productos, aplica las leyes de Faraday e investiga la industrialización del litio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La electrólisis y el litio',
    'Estudio de la electrólisis y las leyes de Faraday con la electrólisis del agua y la industrialización sostenible del litio de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El poder del núcleo: química nuclear"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=2 AND titulo='La química nuclear y la radioquímica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hablamos de cómo se data un fósil con carbono-14, cómo la medicina nuclear diagnostica y trata, y cómo funciona una central nuclear. Los estudiantes ven el poder y los riesgos del núcleo. Recuperan el átomo de 4° y descubren la química nuclear y la radioquímica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el NÚCLEO atómico y su ESTABILIDAD, la RADIACTIVIDAD natural y ARTIFICIAL, los tipos de RADIACIÓN (ALFA, BETA, GAMMA) y las REACCIONES NUCLEARES, la DESINTEGRACIÓN y el PERÍODO DE SEMIDESINTEGRACIÓN, la FISIÓN y la FUSIÓN, la ENERGÍA NUCLEAR, las APLICACIONES (DATACIÓN, MEDICINA NUCLEAR, TRAZADORES, conservación de alimentos) y los RIESGOS y la PROTECCIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas de desintegración radiactiva (período de semidesintegración, datación) y ajustan ecuaciones nucleares sencillas. Investigan una aplicación de la radioquímica (medicina nuclear, datación, trazadores) ponderando sus beneficios y riesgos, y presentan un análisis sobre su uso responsable. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química nuclear? ¿Cómo lo aprendí? ¿Qué es la radiactividad? ¿Cómo se data con carbono-14? ¿Qué usos y riesgos tiene la energía nuclear? Valoramos la química nuclear por sus aplicaciones en la medicina, la datación y la energía, con responsabilidad ética y precaución ante sus riesgos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química nuclear por sus aplicaciones con responsabilidad ética y precaución ante sus riesgos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la radiactividad, los tipos de radiación, las reacciones nucleares, la fisión y la fusión y la radioquímica aplicada.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas de desintegración, ajusta ecuaciones nucleares e investiga una aplicación de la radioquímica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder del núcleo: química nuclear',
    'Estudio de la química nuclear y la radioquímica con problemas de desintegración y la investigación de una aplicación responsable.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '6°' AND c.trimestre = 2;

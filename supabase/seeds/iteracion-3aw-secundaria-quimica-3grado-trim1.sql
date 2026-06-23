-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3aw — Secundaria · Química · 3° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (reacciones, mol, estequiometría) → las reacciones
--   químicas y la energía, las reacciones de óxido-reducción, la cinética y
--   el equilibrio químico, y los ácidos, las bases y el pH.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','3°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las reacciones químicas y la energía, las reacciones redox, la cinética y el equilibrio químico y los ácidos y bases, a través de la experimentación y la resolución de problemas, para comprender las transformaciones de la materia y su aplicación.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en reacciones, redox, cinética y ácido-base. Verbo: Desarrollamos.'),
('Secundaria','Química','3°',1,1,
 'Investigamos la energía de las reacciones, los procesos de óxido-reducción, la velocidad y el equilibrio de las reacciones y el comportamiento de los ácidos y las bases, mediante experimentos, para relacionar la química con la industria, la salud y el ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','3°',1,
 'Las reacciones químicas y la energía',
 'Repaso de la reacción química y el balanceo. La clasificación de las reacciones (síntesis, descomposición, sustitución simple y doble). La energía en las reacciones: reacciones exotérmicas (liberan energía) y endotérmicas (absorben energía). La entalpía (noción) y los diagramas de energía. La combustión como reacción exotérmica. Las reacciones cotidianas y su energía. Resolución de problemas del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','3°',1,
 'Las reacciones de óxido-reducción (redox)',
 'La oxidación (pérdida de electrones) y la reducción (ganancia de electrones). El número de oxidación y su variación en una reacción. El agente oxidante y el agente reductor. El balanceo de ecuaciones redox sencillas (por el método del número de oxidación). Las reacciones redox cotidianas: la corrosión, la combustión, la respiración, la fotosíntesis y las pilas. Aplicaciones e importancia.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','3°',1,
 'La cinética y el equilibrio químico',
 'La velocidad de las reacciones químicas. Los factores que afectan la velocidad (concentración, temperatura, superficie de contacto, catalizadores). El equilibrio químico: las reacciones reversibles y el estado de equilibrio (noción). El principio de Le Chatelier (cómo se desplaza el equilibrio, noción). Las aplicaciones a la industria y a los procesos biológicos. Experiencias sobre la velocidad de reacción.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','3°',1,
 'Ácidos, bases y pH',
 'Las teorías ácido-base (Arrhenius y Brønsted-Lowry, nociones). Las propiedades de los ácidos y las bases. La escala de pH y el pOH. La medición del pH con indicadores y con instrumentos. La reacción de neutralización y la titulación (noción). Las aplicaciones: el pH en el cuerpo, los suelos, el agua y los alimentos. La lluvia ácida. El manejo seguro de ácidos y bases.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las reacciones y su energía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=1 AND titulo='Las reacciones químicas y la energía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos reacciones que liberan calor (la combustión de un fósforo, la mezcla que se calienta) con otras que lo absorben y se enfrían (algunas disoluciones). Los estudiantes tocan los recipientes y registran si se calientan o enfrían. Recuperan las reacciones y el balanceo de 2° y descubren que toda reacción implica un intercambio de energía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la CLASIFICACIÓN de las reacciones (síntesis, descomposición, sustitución simple y doble) y la ENERGÍA en las reacciones: las EXOTÉRMICAS (liberan energía) y las ENDOTÉRMICAS (absorben energía). Presentamos la ENTALPÍA y los DIAGRAMAS DE ENERGÍA, y la COMBUSTIÓN como reacción exotérmica, relacionando todo con reacciones cotidianas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes clasifican reacciones dadas según su tipo y según sean exotérmicas o endotérmicas, y dibujan su diagrama de energía. Realizan una experiencia sencilla midiendo el cambio de temperatura de una reacción y la interpretan, presentando sus resultados y relacionándolos con procesos de la vida (cocción, respiración, combustión). (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones y su energía? ¿Cómo lo aprendí? ¿Por qué unas reacciones liberan calor y otras lo absorben? ¿Dónde aprovecho la energía de las reacciones (cocción, combustibles)? ¿Cómo se conecta con la conservación de la energía? Valoramos la química para comprender y aprovechar la energía de las transformaciones de la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora la química para comprender y aprovechar la energía de las transformaciones de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la clasificación de las reacciones y la energía en las reacciones exotérmicas y endotérmicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica reacciones y su energía, dibuja diagramas de energía e interpreta el cambio de temperatura de una reacción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las reacciones y su energía',
    'Estudio de la clasificación y la energía de las reacciones (exo/endotérmicas) con una experiencia de medición de temperatura.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Ganar y perder electrones: las reacciones redox"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=1 AND titulo='Las reacciones de óxido-reducción (redox)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos un clavo que se oxida, una manzana cortada que se oscurece y una pila que da energía. Los estudiantes notan que en todos algo cambia químicamente. Recuperan el número de oxidación de 2° y descubren que detrás de la oxidación, la combustión y las pilas hay un intercambio de electrones: las reacciones redox. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la OXIDACIÓN (pérdida de electrones) y la REDUCCIÓN (ganancia de electrones) y la variación del NÚMERO DE OXIDACIÓN en una reacción. Definimos el AGENTE OXIDANTE y el AGENTE REDUCTOR y el BALANCEO de ecuaciones REDOX sencillas (por el número de oxidación). Reconocemos reacciones redox cotidianas: corrosión, combustión, respiración, fotosíntesis y pilas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican la oxidación y la reducción en ecuaciones dadas, reconocen los agentes oxidante y reductor y balancean reacciones redox sencillas. Analizan una reacción redox de la vida (la corrosión del hierro o una pila casera) explicando el flujo de electrones, y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones redox? ¿Cómo lo aprendí? ¿Por qué la oxidación y la reducción ocurren siempre juntas? ¿Dónde veo redox en la vida (corrosión, pilas, respiración)? ¿Cómo se relaciona con la energía? Valoramos la química redox como base de procesos vitales y tecnológicos fundamentales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora las reacciones redox como base de procesos vitales y tecnológicos fundamentales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la oxidación, la reducción, los agentes oxidante y reductor y el balanceo de reacciones redox sencillas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica la oxidación y la reducción, reconoce los agentes y balancea reacciones redox sencillas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ganar y perder electrones: las reacciones redox',
    'Estudio de las reacciones de óxido-reducción con el balanceo redox y el análisis de una reacción redox cotidiana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Rapidez y equilibrio de las reacciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=1 AND titulo='La cinética y el equilibrio químico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos cuánto tarda en disolverse un comprimido efervescente entero y triturado, en agua fría y caliente. Los estudiantes ven que la reacción es más rápida al triturar y al calentar. Recuperan las reacciones químicas y descubren la cinética (la velocidad de reacción) y la idea de equilibrio en reacciones reversibles. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la VELOCIDAD de las reacciones y los FACTORES que la afectan (CONCENTRACIÓN, TEMPERATURA, SUPERFICIE de contacto, CATALIZADORES). Presentamos el EQUILIBRIO QUÍMICO: las reacciones REVERSIBLES y el estado de equilibrio, y el principio de LE CHATELIER (cómo se desplaza el equilibrio). Relacionamos todo con la industria y los procesos biológicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes diseñan y realizan una experiencia para comprobar cómo un factor (temperatura, superficie o concentración) afecta la velocidad de una reacción, registran los tiempos y concluyen. Explican con sus resultados un proceso del contexto (la conservación de alimentos en frío, la cocción) y presentan su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la velocidad y el equilibrio de las reacciones? ¿Cómo lo aprendí? ¿Por qué la comida se conserva mejor en frío? ¿Cómo aceleramos o frenamos una reacción? ¿Qué es el equilibrio químico? Valoramos la química para controlar las reacciones en beneficio de la vida y la producción. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra actitud investigativa y valora la química para controlar las reacciones en beneficio de la vida y la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la velocidad de reacción, los factores que la afectan y la noción de equilibrio químico y principio de Le Chatelier.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Diseña y realiza una experiencia sobre un factor que afecta la velocidad de reacción y explica un proceso del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Rapidez y equilibrio de las reacciones',
    'Estudio de la cinética y el equilibrio químico con una experiencia sobre los factores que afectan la velocidad de reacción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ácidos, bases y el pH"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=1 AND titulo='Ácidos, bases y pH';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Medimos con papel indicador o col morada el pH de varias sustancias (limón, agua, jabón, leche, vinagre, bicarbonato). Los estudiantes ordenan las sustancias de más ácida a más básica. Recuperan los ácidos, bases y la escala de pH de 1° y 2° y los abordan ahora de forma más cuantitativa con las teorías ácido-base. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las TEORÍAS ÁCIDO-BASE (Arrhenius y Brønsted-Lowry) y las PROPIEDADES de ácidos y bases. Estudiamos la escala de pH y el pOH y la MEDICIÓN del pH con indicadores e instrumentos, la NEUTRALIZACIÓN y la TITULACIÓN. Aplicamos el pH al cuerpo, los suelos, el agua y los alimentos, abordamos la LLUVIA ÁCIDA y el manejo seguro de ácidos y bases. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen una escala de pH con las sustancias medidas y elaboran su propio indicador natural (col morada). Investigan la importancia del pH en un contexto (el suelo para la agricultura, el agua, el cuerpo) y proponen medidas (corregir el pH de un suelo, manejar con seguridad un producto), presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ácidos, las bases y el pH? ¿Cómo lo aprendí? ¿Por qué es importante el pH en el suelo, el agua y el cuerpo? ¿Cómo manejo con seguridad ácidos y bases? ¿Qué es la lluvia ácida y cómo se evita? Valoramos la química del pH para cuidar la salud, la agricultura y el ambiente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química del pH para cuidar la salud, la agricultura y el ambiente y asume el manejo seguro de ácidos y bases.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las teorías ácido-base, la escala de pH y pOH, la neutralización y la importancia del pH en distintos contextos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Mide y ordena el pH de sustancias, elabora un indicador natural e investiga la importancia del pH en un contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ácidos, bases y el pH',
    'Estudio de los ácidos, las bases y el pH con la medición con indicadores naturales y la importancia del pH en el contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '3°' AND c.trimestre = 1;

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bg — Secundaria · Comunicación y Lenguajes · 4° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 → la literatura universal moderna, la
--   literatura del siglo XX y las vanguardias, la comunicación social y los
--   medios, y el discurso, la retórica y la oratoria.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',2,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura universal moderna y del siglo XX, la comunicación social y los medios y el discurso y la retórica, para fortalecer el pensamiento crítico, la expresión y la apreciación de la cultura literaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura moderna y contemporánea y comunicación. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','4°',2,1,
 'Analizamos la literatura universal moderna y del siglo XX, los medios y la opinión pública y el discurso retórico, valorando la literatura como expresión humana y la comunicación como ejercicio crítico y democrático.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis literario y comunicación crítica. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',2,
 'La literatura universal moderna',
 'La literatura moderna: del Renacimiento al siglo XIX. El Renacimiento y el Siglo de Oro español (Cervantes, el Quijote). El Barroco. El Neoclasicismo y la Ilustración. El Romanticismo y el Realismo en Europa. Los grandes autores y obras universales. La relación entre la literatura y las grandes transformaciones históricas. La lectura y el comentario de fragmentos representativos.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',2,
 'La literatura del siglo XX y las vanguardias',
 'La literatura del siglo XX. Las vanguardias literarias (futurismo, surrealismo, creacionismo). La renovación de la narrativa (el flujo de conciencia, la ruptura del tiempo). La poesía contemporánea. El teatro moderno. La literatura comprometida y la de posguerra. Los grandes autores universales del siglo XX. La diversidad de voces y la apertura del canon. La lectura crítica de textos contemporáneos.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',2,
 'La comunicación social, los medios y la opinión pública',
 'La comunicación social y los procesos de comunicación masiva. La teoría de la comunicación (emisor, mensaje, medio, audiencia). Los medios de comunicación y su rol social. La opinión pública y su formación. La agenda mediática y el poder de los medios. La comunicación digital, las redes y las plataformas. La desinformación, las noticias falsas y la posverdad. El derecho a la información y la responsabilidad comunicativa.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','4°',2,
 'El discurso, la retórica y la oratoria',
 'El discurso persuasivo y la retórica clásica y moderna. Las partes del discurso y la estructura del mensaje persuasivo. Los recursos retóricos y las figuras de persuasión. El ethos, el pathos y el logos (la credibilidad, la emoción y la razón). La oratoria y el discurso público. La preparación y la exposición de un discurso. La argumentación ética frente a la manipulación. La palabra como herramienta de liderazgo y participación.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Del Quijote al Realismo: la literatura moderna"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='La literatura universal moderna';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento del Quijote y comentamos cómo, hace siglos, ya hablaba de ideales, locura y realidad de una forma muy moderna. Los estudiantes reconocen obras universales que han escuchado nombrar. Recuperan los orígenes de la literatura universal de 4° T1 y avanzan a la literatura moderna, del Renacimiento al siglo XIX. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA MODERNA (del Renacimiento al siglo XIX): el RENACIMIENTO y el SIGLO DE ORO español (CERVANTES y el Quijote), el BARROCO, el Neoclasicismo y la ILUSTRACIÓN, y el ROMANTICISMO y el REALISMO europeos, con sus grandes autores y obras. Analizamos la relación entre la literatura y las grandes transformaciones históricas y leemos fragmentos representativos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes investigan un movimiento o autor de la literatura moderna (su contexto, su obra, su aporte) y elaboran una exposición o línea de tiempo. Analizan un fragmento de una obra representativa relacionándola con su época, y presentan sus trabajos valorando la riqueza de la literatura moderna universal. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura universal moderna? ¿Cómo lo aprendí? ¿Cómo refleja la literatura las transformaciones de su época? ¿Qué obra o autor me gustaría leer? ¿Por qué siguen siendo universales? Valoramos la literatura moderna universal como expresión del pensamiento y la sensibilidad de la humanidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura moderna universal como expresión del pensamiento humano y cultiva el gusto por la lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura universal moderna (Renacimiento, Barroco, Romanticismo, Realismo) y su relación con la historia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un movimiento o autor de la literatura moderna y analiza un fragmento relacionándolo con su época.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Del Quijote al Realismo: la literatura moderna',
    'Estudio de la literatura universal moderna con la investigación de un movimiento o autor y el análisis de un fragmento.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Romper las reglas: el siglo XX y las vanguardias"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='La literatura del siglo XX y las vanguardias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema vanguardista (un caligrama, un poema surrealista) que rompe con la forma tradicional. Los estudiantes reaccionan ante lo inusual y conversan sobre por qué los artistas del siglo XX quisieron romper las reglas. Recuperan las vanguardias de 3° y la literatura moderna de 4° y profundizan en la literatura del siglo XX. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA DEL SIGLO XX y las VANGUARDIAS (futurismo, SURREALISMO, creacionismo), la renovación de la NARRATIVA (flujo de conciencia, ruptura del tiempo), la POESÍA contemporánea, el TEATRO moderno y la literatura COMPROMETIDA y de posguerra. Reconocemos a los grandes autores universales del siglo XX y la apertura del canon a nuevas voces, con lectura crítica de textos contemporáneos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un texto vanguardista o contemporáneo identificando su ruptura con la tradición y su propuesta. Crean su propio texto vanguardista (un caligrama, un poema surrealista, un microrrelato experimental) inspirándose en un movimiento, y lo comparten en una muestra creativa del aula, explicando su intención. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura del siglo XX y las vanguardias? ¿Cómo lo aprendí? ¿Por qué los artistas quisieron romper con las formas tradicionales? ¿Qué sentí al crear un texto experimental? ¿Cómo amplía esto mi idea de literatura? Valoramos la creatividad, la innovación y la libertad de la expresión artística. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la creatividad, la innovación y la libertad de la expresión artística y disfruta de la creación literaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura del siglo XX, las vanguardias y la renovación de los géneros literarios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un texto vanguardista o contemporáneo y crea un texto experimental inspirado en un movimiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Romper las reglas: el siglo XX y las vanguardias',
    'Estudio de la literatura del siglo XX y las vanguardias con el análisis y la creación de un texto experimental.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los medios y la opinión pública"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='La comunicación social, los medios y la opinión pública';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Observamos qué temas son "tendencia" en redes y noticias en un día y conversamos sobre por qué algunos asuntos ocupan toda la atención y otros no. Los estudiantes reflexionan sobre cómo se forma lo que "todos opinan". Recuperan el análisis del discurso mediático de 3° y profundizan en la comunicación social y la opinión pública. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN SOCIAL y la comunicación masiva, la TEORÍA de la comunicación (emisor, mensaje, MEDIO, AUDIENCIA) y el ROL SOCIAL de los medios. Estudiamos la OPINIÓN PÚBLICA y su formación, la AGENDA MEDIÁTICA y el poder de los medios, la comunicación DIGITAL y las redes, la DESINFORMACIÓN y la POSVERDAD, y el derecho a la información y la responsabilidad comunicativa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes analizan cómo distintos medios y redes cubren un mismo tema y cómo construyen la opinión pública, detectando sesgos, agenda y posibles desinformaciones. Elaboran un decálogo de consumo crítico de medios o una campaña contra la desinformación, que difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y la opinión pública? ¿Cómo lo aprendí? ¿Cómo se forma lo que "todos piensan"? ¿Qué poder tienen los medios y las redes? ¿Cómo me protejo de la desinformación? Valoramos el consumo crítico de los medios y el derecho a una información veraz como pilares de la democracia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume un consumo crítico de los medios y valora el derecho a una información veraz como pilar de la democracia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la comunicación social, la formación de la opinión pública, la agenda mediática y la desinformación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza la cobertura mediática de un tema detectando sesgos y desinformación y elabora una campaña de consumo crítico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los medios y la opinión pública',
    'Estudio de la comunicación social y la opinión pública con el análisis de la cobertura mediática y una campaña de consumo crítico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El poder de la palabra: retórica y oratoria"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='El discurso, la retórica y la oratoria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Escuchamos o leemos un gran discurso histórico (de un líder social, un fragmento célebre) y analizamos qué lo hace tan poderoso: las ideas, las emociones, la credibilidad del orador. Los estudiantes identifican esos ingredientes. Recuperan la oratoria y la argumentación de 2° y 3° y profundizan en la retórica como arte de persuadir. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el DISCURSO PERSUASIVO y la RETÓRICA clásica y moderna: las PARTES del discurso, la estructura del mensaje persuasivo y los RECURSOS y FIGURAS de persuasión. Estudiamos el ETHOS, el PATHOS y el LOGOS (credibilidad, emoción y razón), la ORATORIA y el discurso público, su preparación y exposición, y la ARGUMENTACIÓN ÉTICA frente a la MANIPULACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes preparan y pronuncian un discurso persuasivo sobre un tema de interés social, aplicando conscientemente el ethos, el pathos y el logos y los recursos retóricos, con una estructura clara. Se evalúan con una pauta entre pares, distinguiendo la persuasión ética de la manipulación, y reflexionan sobre su desempeño. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la retórica y la oratoria? ¿Cómo lo aprendí? ¿Qué hace persuasivo a un discurso (ethos, pathos, logos)? ¿Cómo distingo persuadir de manipular? ¿Cómo uso la palabra con responsabilidad y liderazgo? Valoramos la palabra como herramienta de liderazgo, participación y transformación usada con ética. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la palabra como herramienta de liderazgo y participación y asume la argumentación ética frente a la manipulación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la retórica, la estructura del discurso persuasivo y el ethos, el pathos y el logos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Prepara y pronuncia un discurso persuasivo aplicando el ethos, el pathos, el logos y los recursos retóricos con ética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder de la palabra: retórica y oratoria',
    'Estudio de la retórica y la oratoria con la preparación y pronunciación de un discurso persuasivo ético.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '4°' AND c.trimestre = 2;

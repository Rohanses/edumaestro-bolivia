-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cp — Secundaria · Comunicación y Lenguajes · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la LITERATURA CONTEMPORÁNEA: las vanguardias del
--   siglo XX, el boom latinoamericano, la literatura boliviana contemporánea
--   y el análisis y la crítica literaria. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',1,1,
 'Desarrollamos la sensibilidad estética y el pensamiento crítico mediante el estudio de las vanguardias literarias, el boom latinoamericano, la literatura boliviana contemporánea y el análisis literario, a través de la lectura y la producción, para valorar la literatura como expresión de la identidad y la condición humana.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante A: énfasis en literatura contemporánea y crítica. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','6°',1,1,
 'Analizamos las vanguardias, la narrativa latinoamericana contemporánea y la literatura boliviana actual aplicando las herramientas de la crítica literaria, valorando la palabra como creación, para fortalecer la lectura crítica y la producción literaria propia.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante B: énfasis en análisis crítico y producción literaria. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',1,
 'Las vanguardias literarias del siglo XX',
 'El contexto histórico del siglo XX y la ruptura vanguardista. Los movimientos de vanguardia (futurismo, dadaísmo, surrealismo, creacionismo, ultraísmo). La renovación del lenguaje poético y la experimentación. Los grandes poetas (Vallejo, Neruda, Huidobro, García Lorca). La poesía vanguardista en Latinoamérica y Bolivia. Los recursos y las rupturas formales. La lectura, el análisis y la valoración de la poesía vanguardista y su renovación del lenguaje.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',1,
 'El boom y la narrativa latinoamericana',
 'El contexto de la narrativa latinoamericana del siglo XX. El realismo mágico y lo real maravilloso. El boom latinoamericano y sus autores (García Márquez, Cortázar, Vargas Llosa, Rulfo, Borges). Las técnicas narrativas innovadoras (el tiempo, el narrador, la estructura). Los temas latinoamericanos: identidad, historia, poder, lo fantástico. La lectura y el análisis de obras del boom. La proyección de la narrativa latinoamericana contemporánea.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',1,
 'La literatura boliviana contemporánea',
 'La literatura boliviana del siglo XX y XXI. La narrativa, la poesía, el teatro y el ensayo bolivianos contemporáneos. Los autores y las obras representativas (de la generación del Chaco a las voces actuales). Los temas de la literatura boliviana: la identidad, lo social, lo histórico, lo urbano y lo indígena. La literatura en las lenguas originarias. Las nuevas voces y la literatura emergente. La lectura, el análisis y la valoración de la literatura boliviana como expresión de la identidad nacional.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',1,
 'El análisis y la crítica literaria',
 'La teoría y la crítica literaria. Las corrientes de análisis (formalismo, estructuralismo, sociocrítica, nociones). Los niveles del análisis literario: forma, contenido, contexto y sentido. La interpretación y la valoración fundamentada de un texto literario. El comentario y la reseña crítica. La intertextualidad y el diálogo entre obras. La producción de un análisis crítico literario riguroso y argumentado de una obra elegida.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Romper para crear: las vanguardias"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='Las vanguardias literarias del siglo XX';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema vanguardista que rompe con la rima y la lógica habitual y conversamos sobre por qué los poetas del siglo XX quisieron renovarlo todo. Los estudiantes se sorprenden ante la experimentación. Recuperan la poesía y los movimientos literarios de 4°-5° y descubren las vanguardias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el CONTEXTO del siglo XX y la RUPTURA vanguardista, los MOVIMIENTOS (FUTURISMO, DADAÍSMO, SURREALISMO, CREACIONISMO, ULTRAÍSMO), la RENOVACIÓN del lenguaje poético y la EXPERIMENTACIÓN, los grandes poetas (VALLEJO, NERUDA, HUIDOBRO, GARCÍA LORCA), la vanguardia en Latinoamérica y Bolivia y los RECURSOS y rupturas formales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un poema vanguardista (movimiento, recursos, ruptura, sentido) y crean un poema propio de inspiración vanguardista experimentando con el lenguaje y la forma. Comparten sus creaciones en un recital y elaboran un breve comentario del movimiento que inspiró su obra. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las vanguardias? ¿Cómo lo aprendí? ¿Por qué los vanguardistas rompieron con la tradición? ¿Cómo renovaron el lenguaje? ¿Qué sentí al crear un poema vanguardista? Valoramos la vanguardia como una audaz renovación del lenguaje y la libertad creadora de la palabra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la vanguardia como renovación del lenguaje y demuestra audacia y libertad creadora en la palabra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las vanguardias literarias, sus movimientos, sus recursos y su renovación del lenguaje poético.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un poema vanguardista y crea un poema propio experimentando con el lenguaje y la forma.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Romper para crear: las vanguardias',
    'Estudio de las vanguardias literarias con el análisis y la creación de un poema de inspiración vanguardista.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Realismo mágico: el boom latinoamericano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='El boom y la narrativa latinoamericana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento donde lo extraordinario se cuenta como lo más natural (una lluvia de flores, un personaje que asciende al cielo). Los estudiantes descubren el realismo mágico. Recuperan la narrativa latinoamericana de 5° y la profundizan con el boom y sus técnicas innovadoras. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el contexto de la narrativa latinoamericana, el REALISMO MÁGICO y lo REAL MARAVILLOSO, el BOOM y sus autores (GARCÍA MÁRQUEZ, CORTÁZAR, VARGAS LLOSA, RULFO, BORGES), las TÉCNICAS narrativas innovadoras (el TIEMPO, el NARRADOR, la ESTRUCTURA) y los TEMAS latinoamericanos (identidad, historia, poder, lo fantástico). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen y analizan un cuento o fragmento del boom (técnicas, temas, realismo mágico) y escriben un relato breve propio que incorpore el realismo mágico aplicado a su contexto boliviano. Comparten sus relatos y comentan cómo lo extraordinario ilumina la realidad latinoamericana. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el boom y el realismo mágico? ¿Cómo lo aprendí? ¿Por qué el boom dio fama mundial a la literatura latinoamericana? ¿Cómo funciona el realismo mágico? ¿Qué dice de nuestra identidad? Valoramos la narrativa latinoamericana como una de las grandes creaciones de la literatura universal y un espejo de nuestra identidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la narrativa latinoamericana como gran creación de la literatura universal y espejo de la identidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el boom latinoamericano, el realismo mágico, sus autores, técnicas y temas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza una obra del boom y escribe un relato propio con realismo mágico aplicado a su contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Realismo mágico: el boom latinoamericano',
    'Estudio del boom y el realismo mágico con el análisis de una obra y la escritura de un relato propio con realismo mágico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Nuestras voces: literatura boliviana"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='La literatura boliviana contemporánea';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos a autores bolivianos contemporáneos que hablan de nuestra realidad: lo social, lo urbano, lo indígena, lo histórico. Los estudiantes se reconocen en estas voces. Recuperan la literatura boliviana de 4°-5° y la profundizan en sus expresiones contemporáneas y en lenguas originarias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA BOLIVIANA del siglo XX y XXI: la NARRATIVA, la POESÍA, el TEATRO y el ENSAYO contemporáneos, los AUTORES y obras representativas (de la generación del CHACO a las voces actuales), los TEMAS (identidad, lo social, histórico, urbano, indígena), la literatura en LENGUAS ORIGINARIAS y las NUEVAS VOCES emergentes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen y analizan una obra de la literatura boliviana contemporánea (tema, contexto, voz, identidad) e investigan a su autor. Elaboran una reseña que valora la obra como expresión de la identidad boliviana y, si es posible, recogen y comparten una creación literaria en lengua originaria de su región. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana contemporánea? ¿Cómo lo aprendí? ¿Cómo expresa nuestra identidad y realidad? ¿Qué temas aborda? ¿Por qué importa la literatura en lenguas originarias? Valoramos la literatura boliviana como expresión viva de nuestra identidad plural y como patrimonio que debemos leer y difundir. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como expresión viva de la identidad plural y patrimonio que debe leer y difundir.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura boliviana contemporánea, sus autores, temas y la producción en lenguas originarias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza una obra boliviana contemporánea, investiga a su autor y elabora una reseña valorando su identidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Nuestras voces: literatura boliviana',
    'Estudio de la literatura boliviana contemporánea con el análisis de una obra y una reseña que valora la identidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Leer con ojo crítico: análisis literario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='El análisis y la crítica literaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos opiniones superficiales sobre una obra con un análisis fundamentado, y vemos que interpretar tiene método. Los estudiantes descubren la crítica literaria. Integran todo lo leído (vanguardias, boom, literatura boliviana) para analizar una obra con rigor y argumentos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la TEORÍA y la CRÍTICA literaria, las corrientes de análisis (FORMALISMO, ESTRUCTURALISMO, SOCIOCRÍTICA), los NIVELES del análisis (FORMA, CONTENIDO, CONTEXTO, SENTIDO), la INTERPRETACIÓN y la valoración fundamentada, el COMENTARIO y la RESEÑA crítica y la INTERTEXTUALIDAD y el diálogo entre obras. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes eligen una obra (de las estudiadas u otra) y producen un análisis crítico literario riguroso: contextualizan, analizan la forma y el contenido, interpretan el sentido y argumentan una valoración. Revisan el texto entre pares y presentan su crítica literaria fundamentada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el análisis y la crítica literaria? ¿Cómo lo aprendí? ¿Qué niveles considero al analizar una obra? ¿Cómo fundamento mi interpretación? ¿Qué aporta la crítica a la lectura? Valoramos la crítica literaria como una forma de leer con profundidad, rigor y sensibilidad, y de dialogar con las obras. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la crítica literaria como forma de leer con profundidad, rigor y sensibilidad y de dialogar con las obras.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la teoría y la crítica literaria, las corrientes de análisis y los niveles de la interpretación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce un análisis crítico literario riguroso de una obra, fundamentando la interpretación y la valoración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer con ojo crítico: análisis literario',
    'Estudio del análisis y la crítica literaria con la producción de una crítica literaria rigurosa y fundamentada de una obra.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '6°' AND c.trimestre = 1;

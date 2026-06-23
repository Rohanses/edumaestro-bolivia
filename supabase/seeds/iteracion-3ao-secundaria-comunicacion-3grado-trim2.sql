-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ao — Secundaria · Comunicación y Lenguajes · 3° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1: las corrientes literarias y las vanguardias,
--   el texto argumentativo avanzado y el ensayo, el lenguaje de los medios
--   y el discurso, y la normativa y la redacción.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',2,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de las corrientes literarias, la argumentación y el ensayo, el lenguaje de los medios y la normativa de la lengua, para fortalecer el pensamiento crítico, la expresión escrita y la sensibilidad estética.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en corrientes literarias, ensayo y medios. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','3°',2,1,
 'Analizamos las corrientes literarias y el discurso de los medios, producimos ensayos argumentativos y aplicamos la normativa de la lengua, valorando la literatura y la comunicación como expresión del pensamiento crítico y la identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis crítico y producción argumentativa. Verbo: Analizamos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',2,
 'Las corrientes literarias y las vanguardias',
 'La literatura a través del tiempo: las grandes corrientes o movimientos literarios (clasicismo, romanticismo, realismo, modernismo) y las vanguardias del siglo XX. Sus características, contextos y autores representativos. El modernismo hispanoamericano (Rubén Darío) y su huella en Bolivia (Jaimes Freyre). La relación entre la literatura y su época. La lectura comparada de textos de distintas corrientes.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','3°',2,
 'El texto argumentativo avanzado y el ensayo',
 'La argumentación de nivel avanzado: la solidez de los argumentos y la refutación. El ensayo como género de pensamiento: estructura, tono personal y rigor. Los tipos de ensayo. La construcción de una tesis original y su defensa. El uso de evidencias y de citas. La detección de falacias en el discurso ajeno. La producción de un ensayo argumentativo sobre un tema social o cultural del contexto.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',2,
 'El lenguaje de los medios y el análisis del discurso',
 'Los medios de comunicación y el discurso: cómo construyen la realidad. El análisis crítico del discurso: la intención, el punto de vista, lo dicho y lo no dicho. La objetividad y la subjetividad en la noticia. La manipulación y la propaganda. El discurso publicitario y político. Los estereotipos y los sesgos en los medios. La lectura crítica de los mensajes mediáticos y la alfabetización mediática.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',2,
 'La normativa de la lengua y la redacción',
 'La norma como acuerdo para comunicar con claridad. La acentuación (repaso y casos especiales: tilde diacrítica, palabras compuestas). La puntuación avanzada (coma, punto y coma, dos puntos, comillas, paréntesis, raya). El uso correcto de los verbos (conjugación, gerundio, dequeísmo y queísmo). La cohesión y la coherencia del texto. La revisión y la edición. La redacción clara, correcta y adecuada.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La literatura y sus épocas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=2 AND titulo='Las corrientes literarias y las vanguardias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos breves fragmentos de poemas o relatos muy distintos entre sí (uno romántico, uno realista, uno vanguardista) y los estudiantes notan que cada uno "suena" a una época y a una manera de ver el mundo. Recuperan la poesía y la novela de 2° y descubren que la literatura cambia con el tiempo en grandes corrientes o movimientos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos las grandes CORRIENTES LITERARIAS (clasicismo, ROMANTICISMO, REALISMO, MODERNISMO) y las VANGUARDIAS del siglo XX, con sus características, contextos y autores. Destacamos el MODERNISMO hispanoamericano (Rubén Darío) y su huella en Bolivia (Ricardo Jaimes Freyre). Analizamos la relación entre la LITERATURA y su ÉPOCA mediante la lectura comparada de textos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes investigan una corriente literaria (características, contexto, autores y un texto representativo) y elaboran una exposición o una línea de tiempo de la literatura. Comparan dos textos de corrientes distintas señalando sus diferencias de estilo y visión del mundo, y presentan sus análisis al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las corrientes literarias? ¿Cómo lo aprendí? ¿Por qué la literatura cambia con su época? ¿Qué corriente me gustó más y por qué? ¿Cómo refleja un texto el mundo en que se escribió? Valoramos la literatura como patrimonio de la humanidad y espejo de cada época. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura como patrimonio de la humanidad y espejo de cada época y aprecia la diversidad de estilos y movimientos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las corrientes literarias y las vanguardias, sus características y su relación con el contexto histórico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga una corriente literaria y compara textos de distintas corrientes identificando estilo y visión del mundo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La literatura y sus épocas',
    'Estudio de las corrientes literarias y las vanguardias con la lectura comparada de textos y una línea de tiempo literaria.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El ensayo: pensar y argumentar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=2 AND titulo='El texto argumentativo avanzado y el ensayo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un breve ensayo o columna de opinión sobre un tema actual y conversamos sobre cómo el autor defiende su postura con ideas propias y bien fundadas. Los estudiantes opinan sobre el tema y notan la diferencia entre opinar sin más y argumentar con solidez. Recuperan el texto argumentativo de 2° y avanzan hacia el ensayo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la ARGUMENTACIÓN avanzada (la SOLIDEZ de los argumentos y la REFUTACIÓN) y el ENSAYO como género de pensamiento: su ESTRUCTURA, su tono personal y su rigor, y los TIPOS de ensayo. Estudiamos la construcción de una TESIS ORIGINAL y su defensa con EVIDENCIAS y citas, y la detección de FALACIAS en el discurso ajeno. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes eligen un tema social o cultural del contexto, formulan una tesis original y escriben un ENSAYO argumentativo con argumentos sólidos, refutación de una objeción y conclusión, apoyándose en evidencias. Revisan el ensayo de un compañero detectando falacias y debilidades, y publican los ensayos en una antología o blog del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el ensayo y la argumentación avanzada? ¿Cómo lo aprendí? ¿Qué hace fuerte a un argumento? ¿Cómo refuto una idea con respeto? ¿Por qué el ensayo me ayuda a pensar mejor? Valoramos el pensamiento crítico, la argumentación rigurosa y el diálogo respetuoso de ideas en la vida democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el pensamiento crítico y el diálogo respetuoso de ideas y asume la argumentación rigurosa como práctica democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la argumentación avanzada, la refutación, el ensayo como género y la construcción de una tesis con evidencias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Formula una tesis original y produce un ensayo argumentativo con argumentos sólidos, refutación y evidencias.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El ensayo: pensar y argumentar',
    'Estudio de la argumentación avanzada y el ensayo con la producción de un ensayo con tesis original, evidencias y refutación.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Leer entre líneas: el discurso de los medios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=2 AND titulo='El lenguaje de los medios y el análisis del discurso';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos cómo dos medios distintos titulan y cuentan una misma noticia. Los estudiantes notan que las palabras elegidas, lo que se destaca y lo que se calla cambian el mensaje. Recuperan los medios y la comunicación digital de 2° y profundizan en el análisis crítico del discurso: lo que los medios dicen y lo que no dicen. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos cómo los MEDIOS construyen la realidad y el ANÁLISIS CRÍTICO DEL DISCURSO: la INTENCIÓN, el punto de vista, lo dicho y lo NO DICHO. Distinguimos OBJETIVIDAD y SUBJETIVIDAD en la noticia, y estudiamos la MANIPULACIÓN, la PROPAGANDA, el discurso publicitario y político y los ESTEREOTIPOS y SESGOS, promoviendo la lectura crítica y la ALFABETIZACIÓN MEDIÁTICA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan críticamente un conjunto de mensajes mediáticos (noticias, publicidad, discurso político) identificando la intención, los sesgos, los estereotipos y lo no dicho. Elaboran un informe o un mensaje alternativo más justo y veraz, y presentan sus análisis fomentando una recepción crítica de los medios. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el discurso de los medios? ¿Cómo lo aprendí? ¿Por qué un mismo hecho se puede contar de maneras distintas? ¿Cómo detecto la manipulación y los estereotipos? ¿Cómo me vuelvo un receptor crítico? Valoramos la lectura crítica de los medios como defensa de la libertad de pensamiento y la verdad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume una recepción crítica de los medios como defensa de la libertad de pensamiento y rechaza la manipulación y los estereotipos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el análisis crítico del discurso, la objetividad y subjetividad, la manipulación y los sesgos en los medios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente mensajes mediáticos identificando intención, sesgos y estereotipos y elabora un mensaje alternativo veraz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer entre líneas: el discurso de los medios',
    'Estudio del análisis crítico del discurso mediático con el examen de mensajes y la elaboración de un mensaje alternativo veraz.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Escribir bien: normativa y redacción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=2 AND titulo='La normativa de la lengua y la redacción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un texto con errores de puntuación y de uso (comas mal puestas, dequeísmo, gerundios incorrectos) y vemos cómo cambian o se enturbian las ideas. Los estudiantes corrigen lo que detectan. Recuperan la ortografía de las grafías de 2° y avanzan a la normativa de la puntuación, los verbos y la redacción cuidada. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la NORMATIVA: la ACENTUACIÓN (repaso y casos especiales: tilde diacrítica, palabras compuestas), la PUNTUACIÓN avanzada (coma, punto y coma, dos puntos, comillas, paréntesis, raya) y el uso correcto de los VERBOS (conjugación, gerundio, DEQUEÍSMO y QUEÍSMO). Insistimos en la COHESIÓN y la COHERENCIA del texto y en la revisión y la edición para una redacción clara y correcta. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes corrigen textos con errores de puntuación, acentuación y uso verbal, y aplican las reglas en ejercicios. Sobre todo, revisan y editan un texto propio (por ejemplo, el ensayo del trimestre) mejorando su puntuación, cohesión y corrección con una lista de control, y presentan la versión final cuidada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la normativa y la redacción? ¿Cómo lo aprendí? ¿Por qué la puntuación cambia el sentido de un texto? ¿Qué error de uso voy a cuidar (dequeísmo, gerundio)? ¿Por qué escribir con corrección es importante para mi futuro? Valoramos la escritura cuidada como muestra de respeto al lector y de dominio de la lengua. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra cuidado y autoexigencia en la escritura y valora la corrección como respeto al lector y dominio de la lengua.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la normativa de la acentuación, la puntuación avanzada y el uso correcto de los verbos y la cohesión textual.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Corrige y redacta textos aplicando la normativa de puntuación, acentuación y uso verbal con cohesión y coherencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Escribir bien: normativa y redacción',
    'Estudio de la normativa de la lengua (puntuación, acentuación, verbos) con la revisión y edición de un texto propio.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '3°' AND c.trimestre = 2;

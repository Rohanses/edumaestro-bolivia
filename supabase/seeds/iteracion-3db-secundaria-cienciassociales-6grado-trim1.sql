-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3db — Secundaria · Ciencias Sociales · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la CIENCIA POLÍTICA y el ESTADO: la ciencia
--   política y el poder, el Estado y el Estado Plurinacional, la democracia y
--   la participación y la Constitución y los derechos. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',1,1,
 'Desarrollamos la conciencia ciudadana y política mediante el estudio de la ciencia política, el Estado Plurinacional, la democracia y la Constitución y los derechos, a través del análisis, para comprender la organización del poder y ejercer una ciudadanía activa, crítica y comprometida con la democracia.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en ciencia política, Estado y democracia. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','6°',1,1,
 'Analizamos la ciencia política y el poder, el Estado Plurinacional de Bolivia, la democracia y la Constitución y los derechos, valorando la participación, para comprender la organización política y asumir un ejercicio ciudadano responsable y transformador.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en el ejercicio ciudadano responsable. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',1,
 'La ciencia política y el poder',
 'La ciencia política como ciencia social. El poder político y sus formas. La autoridad y la legitimidad. Las ideologías políticas (liberalismo, socialismo, conservadurismo, nacionalismo, indianismo, nociones). Los actores políticos (partidos, movimientos, sociedad civil). La cultura política y la participación. El pensamiento político y los grandes pensadores. La aplicación de la ciencia política a la comprensión crítica de la realidad política de Bolivia y el mundo.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',1,
 'El Estado y el Estado Plurinacional de Bolivia',
 'El Estado: concepto, elementos (territorio, población, gobierno, soberanía) y funciones. Las formas de Estado y de gobierno. La organización del Estado: los órganos del poder público. El Estado Plurinacional de Bolivia: su construcción y características. Las autonomías y la organización territorial. La plurinacionalidad y el pluralismo jurídico. El Estado y los pueblos indígena originario campesinos. La transformación del Estado boliviano y sus desafíos.',
 2, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','6°',1,
 'La democracia y la participación política',
 'La democracia: concepto, principios e historia. Las formas de democracia (representativa, participativa, comunitaria, directa). El sistema democrático de Bolivia. El sufragio, las elecciones y los órganos electorales. Los mecanismos de participación y control social. La democracia intercultural en Bolivia. Los desafíos de la democracia (representación, transparencia, participación). La cultura democrática y el rol de la ciudadanía en el fortalecimiento de la democracia.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',1,
 'La Constitución, los derechos y los deberes',
 'La Constitución Política del Estado y su importancia. La estructura y los principios de la CPE de Bolivia. Los derechos fundamentales y las garantías constitucionales. Los derechos individuales, colectivos y de los pueblos. Los derechos sociales, económicos y culturales. Los deberes de los ciudadanos. Los mecanismos de defensa de los derechos. El bloque de constitucionalidad y los tratados internacionales. El ejercicio y la defensa de los derechos y el cumplimiento de los deberes ciudadanos.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El poder y la política"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='La ciencia política y el poder';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre qué es el poder político, quién manda y por qué le obedecemos, y qué ideas defienden los distintos partidos. Los estudiantes reconocen la política como objeto de estudio. Recuperan las ciencias sociales de 5° y profundizan en la ciencia política y el poder. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CIENCIA POLÍTICA, el PODER político y sus formas, la AUTORIDAD y la LEGITIMIDAD, las IDEOLOGÍAS políticas (LIBERALISMO, SOCIALISMO, CONSERVADURISMO, NACIONALISMO, INDIANISMO), los ACTORES POLÍTICOS (PARTIDOS, movimientos, SOCIEDAD CIVIL), la CULTURA POLÍTICA y la participación y el PENSAMIENTO POLÍTICO, aplicados a la realidad de Bolivia y el mundo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un cuadro comparativo de las ideologías políticas (principios, visión del Estado y la economía) y analizan un fenómeno político actual de Bolivia desde la ciencia política (los actores, el poder, la legitimidad). Presentan un análisis crítico argumentado, distinguiendo la ciencia de la opinión. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ciencia política y el poder? ¿Cómo lo aprendí? ¿Qué es la legitimidad del poder? ¿En qué se diferencian las ideologías? ¿Cómo analizo la política con rigor? Valoramos la ciencia política para comprender críticamente el poder y participar de manera informada en la vida política. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la ciencia política para comprender críticamente el poder y participar de manera informada en la vida política.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ciencia política, el poder, la legitimidad, las ideologías políticas y los actores políticos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara las ideologías políticas y analiza un fenómeno político actual de Bolivia desde la ciencia política.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder y la política',
    'Estudio de la ciencia política y las ideologías con el análisis crítico de un fenómeno político actual de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El Estado Plurinacional de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='El Estado y el Estado Plurinacional de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos qué es el Estado, cómo se organiza el poder en Bolivia y qué significa que sea un Estado Plurinacional. Los estudiantes distinguen el Estado del gobierno. Recuperan la plurinacionalidad de 5° y la profundizan con la teoría del Estado y la organización del Estado boliviano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el ESTADO (concepto, ELEMENTOS: TERRITORIO, POBLACIÓN, GOBIERNO, SOBERANÍA, y funciones), las FORMAS de Estado y de gobierno, los ÓRGANOS del PODER PÚBLICO, el ESTADO PLURINACIONAL de Bolivia y sus características, las AUTONOMÍAS y la organización territorial, la PLURINACIONALIDAD y el PLURALISMO JURÍDICO y el Estado y los pueblos indígena originario campesinos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un esquema de la organización del Estado Plurinacional de Bolivia (órganos del poder, niveles de autonomía) y analizan una característica distintiva (la plurinacionalidad, el pluralismo jurídico, las autonomías). Comparan el Estado Plurinacional con el Estado anterior y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Estado y el Estado Plurinacional? ¿Cómo lo aprendí? ¿Cuáles son los elementos y órganos del Estado? ¿Qué significa la plurinacionalidad y el pluralismo jurídico? ¿Qué desafíos enfrenta? Valoramos el Estado Plurinacional como una construcción histórica que reconoce e integra la diversidad de los pueblos de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el Estado Plurinacional como construcción histórica que reconoce e integra la diversidad de los pueblos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el Estado, sus elementos y órganos, el Estado Plurinacional, las autonomías y el pluralismo jurídico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Esquematiza la organización del Estado Plurinacional y analiza una de sus características distintivas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Estado Plurinacional de Bolivia',
    'Estudio del Estado y el Estado Plurinacional con un esquema de su organización y el análisis de una característica distintiva.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La democracia y la participación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='La democracia y la participación política';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Reflexionamos sobre qué significa vivir en democracia, cómo elegimos a nuestras autoridades y cómo participamos más allá del voto. Los estudiantes valoran la democracia y sus formas. Recuperan la participación y los movimientos sociales de 5° y profundizan en la democracia intercultural de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la DEMOCRACIA (concepto, principios, historia), sus FORMAS (REPRESENTATIVA, PARTICIPATIVA, COMUNITARIA, DIRECTA), el sistema democrático de Bolivia, el SUFRAGIO, las ELECCIONES y los ÓRGANOS ELECTORALES, los mecanismos de PARTICIPACIÓN y CONTROL SOCIAL, la DEMOCRACIA INTERCULTURAL y los DESAFÍOS de la democracia (representación, TRANSPARENCIA, participación). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan las formas de democracia en Bolivia (representativa, participativa, comunitaria) y los mecanismos de participación y control social, identificando cómo pueden ejercerlos. Diseñan una propuesta de participación democrática para su escuela o comunidad, la ejecutan o simulan y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la democracia y la participación? ¿Cómo lo aprendí? ¿Qué formas de democracia existen en Bolivia? ¿Cómo participo más allá del voto? ¿Qué desafíos tiene nuestra democracia? Valoramos la democracia intercultural y la participación ciudadana como pilares de una sociedad justa y los ejercemos activamente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la democracia intercultural y la participación ciudadana como pilares de una sociedad justa y los ejerce activamente.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la democracia, sus formas, el sufragio, los mecanismos de participación y control social y la democracia intercultural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza las formas de democracia de Bolivia y diseña una propuesta de participación democrática para su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La democracia y la participación',
    'Estudio de la democracia intercultural y la participación con una propuesta de participación democrática para la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La Constitución y los derechos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='La Constitución, los derechos y los deberes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Revisamos la Constitución Política del Estado y descubrimos los derechos que nos protegen y los deberes que tenemos. Los estudiantes ven la CPE como la norma suprema que organiza nuestra convivencia. Recuperan los derechos de años previos y los sistematizan desde la Constitución de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CONSTITUCIÓN POLÍTICA DEL ESTADO y su importancia, la ESTRUCTURA y los PRINCIPIOS de la CPE de Bolivia, los DERECHOS FUNDAMENTALES y las GARANTÍAS constitucionales, los derechos INDIVIDUALES, COLECTIVOS y de los PUEBLOS, los derechos SOCIALES, ECONÓMICOS y CULTURALES, los DEBERES ciudadanos, los mecanismos de DEFENSA y el BLOQUE de CONSTITUCIONALIDAD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan en la CPE un grupo de derechos (fundamentales, sociales, de los pueblos) y los mecanismos para defenderlos, y analizan un caso real de ejercicio o vulneración de derechos. Elaboran una guía ciudadana de derechos y deberes y la difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Constitución, los derechos y los deberes? ¿Cómo lo aprendí? ¿Por qué la CPE es la norma suprema? ¿Qué derechos me protegen y cómo los defiendo? ¿Qué deberes tengo? Valoramos la Constitución y los derechos como base de la convivencia democrática y asumimos el ejercicio responsable de nuestros derechos y deberes. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la Constitución y los derechos como base de la convivencia y asume el ejercicio responsable de derechos y deberes.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la CPE, los derechos fundamentales, colectivos, sociales y de los pueblos, los deberes y los mecanismos de defensa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga derechos en la CPE, analiza un caso de derechos y elabora una guía ciudadana de derechos y deberes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La Constitución y los derechos',
    'Estudio de la CPE, los derechos y los deberes con el análisis de un caso y la elaboración de una guía ciudadana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '6°' AND c.trimestre = 1;

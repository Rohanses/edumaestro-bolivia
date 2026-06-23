-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cq — Secundaria · Comunicación y Lenguajes · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (literatura) → la LENGUA, el DISCURSO y los
--   MEDIOS: la lingüística y el lenguaje, el análisis del discurso y la
--   argumentación, los medios y la comunicación digital, y la oratoria y el debate.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',2,1,
 'Desarrollamos la competencia comunicativa y el pensamiento crítico mediante el estudio de la lingüística, el análisis del discurso y la argumentación, los medios y la comunicación digital y la oratoria, a través de la práctica comunicativa, para comunicarnos con eficacia, ética y sentido crítico en todos los contextos.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante A: énfasis en lingüística, discurso y medios. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','6°',2,1,
 'Analizamos el lenguaje, el discurso y la argumentación, los medios de comunicación y la comunicación digital, y practicamos la oratoria y el debate, valorando la comunicación ética, para ejercer una ciudadanía comunicativa crítica y participativa.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante B: énfasis en comunicación crítica y ciudadanía. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',2,
 'La lingüística y el estudio del lenguaje',
 'La lingüística como ciencia del lenguaje. El signo lingüístico (significante y significado) y la semiótica. Los niveles de estudio de la lengua: fonético-fonológico, morfosintáctico, léxico-semántico y pragmático. El lenguaje como sistema y como hecho social. Las variedades lingüísticas (geográficas, sociales, de registro). El plurilingüismo de Bolivia y las lenguas en contacto. La reflexión científica sobre el lenguaje y su valoración como facultad humana.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',2,
 'El análisis del discurso y la argumentación',
 'El discurso y sus tipos. El análisis del discurso: la intención, el contexto, los implícitos y la ideología. La argumentación: la tesis, los argumentos, las pruebas y las falacias. Los recursos persuasivos y retóricos. El discurso político, publicitario y mediático y su análisis crítico. La detección de la manipulación, los sesgos y las falacias en el discurso. La producción de discursos argumentativos sólidos, éticos y bien fundamentados.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Comunicación y Lenguajes','6°',2,
 'Los medios y la comunicación digital',
 'Los medios masivos de comunicación y su rol social. El lenguaje de los medios (prensa, radio, televisión). La comunicación digital, las redes sociales y la cultura digital. La alfabetización mediática e informacional. Las noticias falsas (fake news), la desinformación y su verificación. La identidad digital, la huella digital y la ciudadanía digital. El uso ético, crítico y responsable de los medios y las TIC. La producción de contenidos comunicacionales responsables.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Comunicación y Lenguajes','6°',2,
 'La oratoria, el debate y el discurso público',
 'La comunicación oral formal y el discurso público. La oratoria: la estructura del discurso, la voz, el cuerpo y la conexión con el auditorio. La preparación y la exposición de un discurso. El debate: la argumentación oral, la réplica y la contraréplica. Las técnicas de la persuasión ética. La escucha activa y el respeto en el intercambio de ideas. La práctica de la oratoria y el debate sobre temas relevantes de la realidad de Bolivia.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La ciencia del lenguaje"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='La lingüística y el estudio del lenguaje';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Reflexionamos sobre cómo una misma idea se dice distinto según la región, el grupo o la situación, y cómo en Bolivia conviven muchas lenguas. Los estudiantes se asombran ante el lenguaje como objeto de estudio. Recuperan la gramática de años previos y la elevan a una mirada científica: la lingüística. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LINGÜÍSTICA como ciencia del lenguaje, el SIGNO lingüístico (SIGNIFICANTE y SIGNIFICADO) y la SEMIÓTICA, los NIVELES de estudio (FONÉTICO-FONOLÓGICO, MORFOSINTÁCTICO, LÉXICO-SEMÁNTICO, PRAGMÁTICO), el lenguaje como SISTEMA y hecho SOCIAL, las VARIEDADES lingüísticas y el PLURILINGÜISMO de Bolivia y las lenguas en contacto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un texto en distintos niveles lingüísticos e investigan las variedades del español de su región y la situación de las lenguas originarias de su entorno. Elaboran un pequeño estudio sobre el plurilingüismo de su comunidad y lo presentan valorando la diversidad lingüística. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la lingüística? ¿Cómo lo aprendí? ¿Qué niveles de estudio tiene la lengua? ¿Por qué hay variedades lingüísticas? ¿Qué valor tiene el plurilingüismo de Bolivia? Valoramos el lenguaje como facultad humana y el plurilingüismo de Bolivia como una riqueza cultural que debemos conocer y proteger. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el lenguaje como facultad humana y el plurilingüismo de Bolivia como riqueza cultural que debe proteger.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la lingüística, el signo lingüístico, los niveles de estudio de la lengua y las variedades lingüísticas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un texto en distintos niveles lingüísticos y elabora un estudio sobre el plurilingüismo de su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La ciencia del lenguaje',
    'Estudio de la lingüística y los niveles de la lengua con un estudio sobre el plurilingüismo de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Discurso y argumentación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='El análisis del discurso y la argumentación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos un discurso político o un anuncio publicitario y descubrimos qué dice, qué oculta y cómo busca persuadirnos. Los estudiantes detectan intenciones y trucos. Recuperan el texto argumentativo de 4°-5° y lo profundizan con el análisis del discurso y las falacias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el DISCURSO y sus tipos, el ANÁLISIS DEL DISCURSO (INTENCIÓN, CONTEXTO, IMPLÍCITOS, IDEOLOGÍA), la ARGUMENTACIÓN (TESIS, ARGUMENTOS, PRUEBAS, FALACIAS), los RECURSOS persuasivos y RETÓRICOS, el discurso POLÍTICO, PUBLICITARIO y MEDIÁTICO y la detección de la MANIPULACIÓN, los SESGOS y las FALACIAS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan críticamente un discurso real (político, publicitario o mediático) identificando la intención, la ideología, los recursos persuasivos y las falacias. Producen luego un discurso argumentativo propio, sólido y ético, sobre un tema de interés y lo someten a revisión, presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el discurso y la argumentación? ¿Cómo lo aprendí? ¿Cómo descubro la intención y la ideología de un discurso? ¿Cómo detecto una falacia? ¿Cómo argumento con ética? Valoramos el análisis crítico del discurso como una herramienta para no dejarnos manipular y para argumentar con honestidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el análisis crítico del discurso para no dejarse manipular y asume el compromiso de argumentar con honestidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el análisis del discurso, la argumentación, las falacias y los recursos persuasivos y retóricos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente un discurso real detectando falacias y produce un discurso argumentativo sólido y ético.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Discurso y argumentación',
    'Estudio del análisis del discurso y la argumentación con la crítica de un discurso real y la producción de uno propio ético.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Medios, redes y ciudadanía digital"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='Los medios y la comunicación digital';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Rastreamos una noticia que se viralizó y verificamos si era verdadera, y conversamos sobre cómo las redes moldean lo que pensamos. Los estudiantes reconocen el poder de los medios y las fake news. Recuperan los medios de comunicación de 4°-5° y los profundizan con la comunicación y la ciudadanía digital. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los MEDIOS MASIVOS y su rol social, el LENGUAJE de los medios (prensa, radio, TV), la COMUNICACIÓN DIGITAL, las REDES SOCIALES y la cultura digital, la ALFABETIZACIÓN MEDIÁTICA e informacional, las NOTICIAS FALSAS (fake news), la DESINFORMACIÓN y su VERIFICACIÓN, la IDENTIDAD y la HUELLA DIGITAL y la CIUDADANÍA DIGITAL y el uso ético de las TIC. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes verifican la veracidad de varias noticias o contenidos virales aplicando técnicas de fact-checking y analizan su propia huella digital. Producen un contenido comunicacional responsable (un post, un video, una campaña) de alfabetización mediática contra la desinformación, que difunden en la comunidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y la comunicación digital? ¿Cómo lo aprendí? ¿Cómo verifico una noticia? ¿Qué huella digital dejo? ¿Cómo soy un ciudadano digital responsable? Valoramos el uso crítico, ético y responsable de los medios y las redes como parte de una ciudadanía digital activa. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume el uso crítico, ético y responsable de los medios y las redes como parte de una ciudadanía digital activa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el rol de los medios, la comunicación digital, las fake news, la desinformación y la ciudadanía digital.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Verifica noticias con técnicas de fact-checking y produce un contenido de alfabetización mediática responsable.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medios, redes y ciudadanía digital',
    'Estudio de los medios y la comunicación digital con la verificación de noticias y un contenido de alfabetización mediática.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Hablar en público: oratoria y debate"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='La oratoria, el debate y el discurso público';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Vemos un buen orador y analizamos por qué nos convence: su voz, su cuerpo, su estructura, su conexión con el público. Los estudiantes reconocen que hablar en público se aprende. Recuperan la exposición oral de años previos y la elevan a la oratoria y el debate formal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la comunicación ORAL FORMAL y el DISCURSO PÚBLICO, la ORATORIA (ESTRUCTURA del discurso, la VOZ, el CUERPO, la conexión con el AUDITORIO), la PREPARACIÓN y la exposición, el DEBATE (argumentación oral, RÉPLICA y CONTRARRÉPLICA), las técnicas de PERSUASIÓN ÉTICA y la ESCUCHA ACTIVA y el respeto en el intercambio de ideas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes preparan y pronuncian un discurso breve sobre un tema relevante, cuidando la estructura, la voz y el cuerpo. Luego participan en un debate formal sobre un tema de la realidad de Bolivia, argumentando, replicando y escuchando con respeto, y autoevalúan su desempeño oral. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oratoria y el debate? ¿Cómo lo aprendí? ¿Cómo conecto con el auditorio? ¿Cómo argumento y replico con respeto? ¿Cómo superé el miedo a hablar en público? Valoramos la palabra hablada como herramienta de participación ciudadana ejercida con preparación, ética y respeto al otro. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la palabra hablada como herramienta de participación ciudadana ejercida con ética y respeto al otro.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la oratoria, la estructura del discurso público, el debate y las técnicas de persuasión ética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Pronuncia un discurso cuidando voz y cuerpo y participa en un debate formal argumentando y escuchando con respeto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hablar en público: oratoria y debate',
    'Estudio de la oratoria y el debate con la exposición de un discurso y la participación en un debate formal sobre Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '6°' AND c.trimestre = 2;

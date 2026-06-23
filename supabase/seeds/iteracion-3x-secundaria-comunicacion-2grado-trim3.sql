-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3x — Secundaria · Comunicación y Lenguajes · 2° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: el género dramático y el teatro, la literatura
--   boliviana e hispanoamericana, los medios y la comunicación digital,
--   y la comunicación oral y la oratoria.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',3,1,
 'Desarrollamos las capacidades comunicativas mediante la dramatización del texto teatral, la apreciación de la literatura boliviana e hispanoamericana, la lectura crítica de los medios y la comunicación digital y la expresión oral, para fortalecer la expresión, el pensamiento crítico y la identidad cultural.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en teatro, literatura, medios y oratoria. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','2°',3,1,
 'Dramatizamos textos teatrales, valoramos la literatura boliviana e hispanoamericana, analizamos críticamente los medios y la comunicación digital y nos expresamos oralmente con claridad, para comunicarnos con criterio y sentido crítico al concluir el segundo grado de secundaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en dramatización, lectura crítica y expresión oral. Verbo: Dramatizamos y analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',3,
 'El género dramático y el teatro',
 'El género dramático y sus subgéneros mayores: la tragedia, la comedia y el drama. La estructura de la obra teatral: actos, escenas, diálogo, monólogo, aparte y acotaciones. El conflicto y la tensión dramática. Los elementos de la representación: voz, gesto, movimiento, escenografía, vestuario e iluminación. El teatro boliviano y popular. La escritura de una escena y su dramatización.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',3,
 'Literatura boliviana e hispanoamericana',
 'La literatura como expresión de los pueblos. La literatura precolombina y oral de los pueblos indígena originarios. La literatura de la Colonia y la república. Autores y obras de la literatura boliviana (Adela Zamudio, Franz Tamayo, Óscar Alfaro, Ricardo Jaimes Freyre, Néstor Taboada Terán). Una mirada a la literatura hispanoamericana y sus grandes voces. La lectura, el comentario y la apreciación de textos y el fomento del hábito lector.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',3,
 'Los medios y la comunicación digital',
 'Los medios de comunicación masiva y los medios digitales. Los géneros periodísticos (noticia, crónica, reportaje, entrevista, editorial y opinión). El análisis del discurso publicitario y sus estrategias de persuasión. La información veraz frente a la desinformación y las noticias falsas: verificación de fuentes. La ciudadanía digital: uso responsable, ético y seguro de internet y las redes sociales.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','2°',3,
 'La comunicación oral y la oratoria',
 'La comunicación oral formal. La exposición oral planificada: estructura, guion y apoyos visuales. La oratoria y el discurso: claridad, orden y persuasión. Los recursos verbales (dicción, vocabulario, ritmo) y no verbales (postura, gesto, mirada, manejo del espacio). El control de los nervios y la escucha activa. La conversación, el debate y la mesa redonda. La preparación y la presentación de una exposición oral.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo sobre el escenario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='El género dramático y el teatro';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos en voz alta y por roles una escena teatral breve y conversamos sobre cómo se cuenta una historia solo con diálogos y acotaciones, sin narrador. Los estudiantes recuerdan el teatro de 1° y prueban dar vida a un personaje con la voz y el gesto. Descubren las diferencias entre la tragedia, la comedia y el drama y el papel del conflicto. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el GÉNERO DRAMÁTICO y sus subgéneros (TRAGEDIA, COMEDIA y DRAMA) y la ESTRUCTURA de la obra teatral (actos, escenas, DIÁLOGO, monólogo, aparte y ACOTACIONES). Estudiamos el CONFLICTO y la tensión dramática y los ELEMENTOS de la representación (voz, gesto, movimiento, escenografía, vestuario, iluminación), con referencia al teatro boliviano y popular. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes escriben una escena teatral breve sobre un tema de su realidad, con diálogos, acotaciones y un conflicto claro, y la dramatizan ante el curso cuidando la voz, el gesto y el movimiento. Preparan un sencillo vestuario o escenografía con materiales disponibles y reflexionan sobre la puesta en escena. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el teatro y la dramatización? ¿Cómo lo aprendí? ¿Cómo se cuenta una historia sin narrador, solo con diálogos y acciones? ¿Qué sentí al representar un personaje? ¿Cómo trabajamos en equipo para la puesta en escena? Valoramos el teatro como arte colectivo y como espejo de la sociedad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Participa con compromiso y trabajo en equipo en la dramatización y valora el teatro como arte colectivo y reflejo de la sociedad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el género dramático, sus subgéneros, la estructura de la obra teatral y los elementos de la representación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Escribe una escena teatral con diálogos, acotaciones y conflicto y la dramatiza usando la voz, el gesto y el movimiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo sobre el escenario',
    'Estudio del género dramático y el teatro con la escritura y dramatización de una escena teatral propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las voces de nuestra literatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='Literatura boliviana e hispanoamericana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema de Adela Zamudio y un relato de la tradición oral de un pueblo indígena originario. Los estudiantes comentan qué sienten y qué dicen estos textos sobre nuestra historia e identidad. Recuperan los autores vistos en 1° y se preguntan cómo ha sido la literatura en Bolivia y en Hispanoamérica a lo largo del tiempo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos un panorama de la LITERATURA: la literatura PRECOLOMBINA y ORAL de los pueblos indígena originarios, la literatura de la COLONIA y la REPÚBLICA, y autores y obras de la LITERATURA BOLIVIANA (Adela Zamudio, Franz Tamayo, Óscar Alfaro, Ricardo Jaimes Freyre, Néstor Taboada Terán). Damos una mirada a la LITERATURA HISPANOAMERICANA y sus grandes voces, ubicando obras y contextos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante o grupo elige un autor o un texto de la literatura boliviana o hispanoamericana, lo lee y elabora una ficha de lectura o una reseña con el comentario de la obra (tema, valor y opinión personal). Comparten sus lecturas en una "feria literaria" o club de lectura del aula, recomendando obras a sus compañeros. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana e hispanoamericana? ¿Cómo lo aprendí? ¿Por qué nuestra literatura es parte de nuestra identidad y memoria? ¿Qué autor u obra me marcó y por qué? ¿Cómo puedo cultivar el hábito de leer? Valoramos la literatura de nuestros pueblos como patrimonio cultural y fuente de identidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana e hispanoamericana como patrimonio cultural e identidad y cultiva el hábito y el gusto por la lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el panorama de la literatura boliviana e hispanoamericana, sus épocas y sus autores y obras representativos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Lee y comenta textos de la literatura boliviana e hispanoamericana y elabora una reseña con su valoración personal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las voces de nuestra literatura',
    'Estudio de la literatura boliviana e hispanoamericana con la lectura, la reseña y una feria literaria del aula.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Leer los medios con ojo crítico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='Los medios y la comunicación digital';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Llevamos al aula una noticia, una publicidad y un mensaje que circuló en redes. Los estudiantes comparan: ¿cuál informa, cuál vende, cuál intenta convencer? Comentan alguna noticia falsa que hayan visto y cómo se dieron cuenta (o no). Descubren que los mensajes de los medios tienen intenciones y que conviene analizarlos con criterio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los MEDIOS masivos y DIGITALES y los GÉNEROS PERIODÍSTICOS (noticia, crónica, reportaje, entrevista, editorial y opinión). Analizamos el DISCURSO PUBLICITARIO y sus estrategias de persuasión, y la información veraz frente a la DESINFORMACIÓN y las noticias falsas (VERIFICACIÓN de fuentes). Reflexionamos sobre la CIUDADANÍA DIGITAL: uso responsable, ético y seguro de internet y las redes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes analizan una noticia y una publicidad reales (intención, recursos, veracidad) y verifican una información dudosa contrastando fuentes. Luego producen su propio mensaje responsable: una noticia escolar, una campaña de bien común o un decálogo de ciudadanía digital, que difunden en el aula o la escuela. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y la comunicación digital? ¿Cómo lo aprendí? ¿Cómo distingo una información veraz de una falsa? ¿Por qué debo verificar antes de compartir? ¿Cómo uso las redes de manera responsable y segura? Valoramos el pensamiento crítico y la ciudadanía digital responsable frente a la información. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume una ciudadanía digital responsable y crítica, verifica la información antes de compartirla y usa las redes con ética y seguridad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los géneros periodísticos, las estrategias de la publicidad y la diferencia entre información veraz y desinformación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente mensajes de los medios, verifica fuentes y produce un mensaje comunicativo responsable para su entorno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer los medios con ojo crítico',
    'Estudio de los medios y la comunicación digital con el análisis crítico de mensajes y la producción de un mensaje responsable.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Hablar en público con seguridad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='La comunicación oral y la oratoria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Observamos un buen video de una exposición o discurso breve y conversamos sobre qué hace que alguien hable bien en público: la claridad, la mirada, el tono, la seguridad. Los estudiantes comentan qué sienten al exponer y qué les da nervios. Descubren que hablar en público es una habilidad que se prepara y se practica, no un don. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN ORAL formal: la EXPOSICIÓN oral planificada (estructura, guion y apoyos visuales) y la ORATORIA y el discurso (claridad, orden y persuasión). Estudiamos los recursos VERBALES (dicción, vocabulario, ritmo) y NO VERBALES (postura, gesto, mirada, manejo del espacio), el CONTROL de los nervios y la ESCUCHA ACTIVA, y formas como la conversación, el debate y la mesa redonda. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante prepara una exposición oral breve sobre un tema investigado durante el trimestre: elabora un guion y un apoyo visual sencillo, ensaya y la presenta ante el curso cuidando la voz, la mirada y la postura. Los compañeros escuchan activamente y dan una retroalimentación respetuosa con una pauta de coevaluación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comunicación oral y la oratoria? ¿Cómo lo aprendí? ¿Qué hice bien al exponer y qué puedo mejorar? ¿Cómo manejé los nervios? ¿Por qué saber expresarme en público me sirve para la vida y la participación ciudadana? Valoramos la palabra hablada como herramienta de participación, liderazgo y convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Se expresa con seguridad y respeto, escucha activamente a los demás y valora la palabra hablada como medio de participación democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura de la exposición oral y la oratoria y los recursos verbales y no verbales de la comunicación oral formal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, ensaya y presenta una exposición oral con guion y apoyo visual usando recursos verbales y no verbales y escucha activamente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hablar en público con seguridad',
    'Estudio de la comunicación oral y la oratoria con la preparación y presentación de una exposición oral planificada.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '2°' AND c.trimestre = 3;

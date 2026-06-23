-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3by — Secundaria · Comunicación y Lenguajes · 5° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 → la literatura contemporánea, el periodismo,
--   la comunicación digital y audiovisual y la comunicación oral profesional.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',2,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura contemporánea, el periodismo, la comunicación digital y audiovisual y la comunicación oral profesional, para fortalecer el pensamiento crítico, la expresión y la competencia comunicativa en distintos medios.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura contemporánea, medios y comunicación profesional. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','5°',2,1,
 'Analizamos la literatura contemporánea y los medios de comunicación, y producimos textos periodísticos, mensajes digitales y discursos orales profesionales, valorando la comunicación crítica y ética en la sociedad de la información.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción mediática y comunicación profesional. Verbo: Analizamos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',2,
 'La literatura contemporánea',
 'La literatura española e hispanoamericana del siglo XX y XXI. La Generación del 27 (Lorca, Alberti). La literatura de posguerra. El boom hispanoamericano y el realismo mágico (revisión). La poesía y la narrativa contemporáneas. Las nuevas tendencias y voces (literatura actual, microrrelato, literatura digital). Los temas de la literatura contemporánea. La lectura crítica y la apreciación de la diversidad de la literatura actual.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','5°',2,
 'El periodismo y la comunicación social',
 'El periodismo y su función social. Los géneros periodísticos: informativos (noticia, reportaje, entrevista, crónica) y de opinión (editorial, columna, artículo, crítica). La estructura de la noticia (pirámide invertida, las 5W). La redacción periodística: claridad, veracidad, objetividad. La ética periodística y la responsabilidad social. El análisis crítico de la información. La producción de textos periodísticos para un medio escolar o comunitario.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',2,
 'La comunicación digital y audiovisual',
 'La comunicación en la era digital. El lenguaje audiovisual y multimedia: imagen, sonido, texto y movimiento. Los géneros digitales (blog, podcast, video, redes sociales). La producción de contenidos digitales responsables. La narrativa audiovisual (el guion, el storyboard, la edición básica). La alfabetización digital y mediática. La ciudadanía digital, la huella digital y el uso ético y seguro de las tecnologías. La comunicación creativa en medios digitales.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',2,
 'La comunicación oral profesional',
 'La comunicación oral en contextos profesionales y académicos. La exposición y la presentación profesional con apoyos visuales. La entrevista (de trabajo, periodística) y sus técnicas. La conversación, la reunión y la negociación. La comunicación asertiva y la escucha activa. Los recursos verbales, paraverbales y no verbales. El manejo del público, del tiempo y de los nervios. La preparación y la realización de una comunicación oral profesional.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Voces contemporáneas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='La literatura contemporánea';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema de Lorca y un microrrelato actual, y comentamos cómo la literatura sigue viva y se renueva. Los estudiantes reconocen formas nuevas (microrrelato, literatura digital). Recuperan las vanguardias y el boom de 3°-4° y completan el panorama con la literatura contemporánea española e hispanoamericana. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA CONTEMPORÁNEA: la GENERACIÓN DEL 27 (Lorca, Alberti), la literatura de POSGUERRA, el BOOM hispanoamericano y el realismo mágico, la poesía y la narrativa CONTEMPORÁNEAS y las nuevas tendencias (microrrelato, LITERATURA DIGITAL). Analizamos los temas de la literatura actual y promovemos la lectura crítica y la apreciación de su diversidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen y analizan una obra o un autor de la literatura contemporánea y elaboran una reseña o un análisis crítico. Crean su propia obra breve en una forma actual (un microrrelato, un poema visual, un texto para redes) y la comparten en una muestra de literatura contemporánea del aula, explicando su propuesta. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura contemporánea? ¿Cómo lo aprendí? ¿Cómo se renueva la literatura en nuestra época? ¿Qué forma actual me atrae más? ¿Por qué la literatura sigue siendo importante hoy? Valoramos la literatura contemporánea como expresión viva, diversa y en constante renovación de la creatividad humana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura contemporánea como expresión viva y diversa de la creatividad y disfruta de la lectura y la creación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura contemporánea, sus corrientes y nuevas tendencias y sus temas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza una obra contemporánea y crea su propia obra breve en una forma actual.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Voces contemporáneas',
    'Estudio de la literatura contemporánea con el análisis de una obra y la creación de una obra breve en forma actual.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Contar la realidad: el periodismo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='El periodismo y la comunicación social';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos una noticia, un reportaje y una columna de opinión sobre un mismo tema. Los estudiantes distinguen lo que informa de lo que opina y reconocen la estructura de la noticia. Recuperan los géneros periodísticos y el análisis del discurso de 1°-3° y profundizan en el periodismo y la comunicación social. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el PERIODISMO y su función social, los GÉNEROS periodísticos INFORMATIVOS (noticia, reportaje, entrevista, crónica) y de OPINIÓN (editorial, columna, artículo, crítica). Estudiamos la estructura de la NOTICIA (pirámide invertida, las 5W), la REDACCIÓN periodística (claridad, veracidad, objetividad), la ÉTICA periodística y el análisis crítico de la información. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes producen textos periodísticos para un medio escolar o comunitario: investigan un hecho real, redactan una noticia con su estructura y un texto de opinión, y los editan según las normas periodísticas y éticas. Publican un boletín o periódico escolar y reflexionan sobre la responsabilidad de informar. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el periodismo? ¿Cómo lo aprendí? ¿Por qué el periodismo es importante para la democracia? ¿Qué diferencia hay entre informar y opinar? ¿Qué responsabilidad ética tiene quien informa? Valoramos el periodismo veraz y ético como pilar de una sociedad informada y democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el periodismo veraz y ético como pilar de una sociedad informada y democrática y asume la responsabilidad de informar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los géneros periodísticos, la estructura de la noticia, la redacción periodística y la ética del periodismo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce textos periodísticos (noticia y opinión) con su estructura y ética para un medio escolar o comunitario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Contar la realidad: el periodismo',
    'Estudio del periodismo y sus géneros con la producción de textos periodísticos para un medio escolar o comunitario.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Comunicar en lo digital y audiovisual"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='La comunicación digital y audiovisual';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos un video corto, un podcast y una publicación de redes que comunican bien, y otros que confunden o engañan. Los estudiantes reconocen el lenguaje audiovisual (imagen, sonido, texto, movimiento). Recuperan los textos multimodales de 4° y profundizan en la comunicación digital y audiovisual y su producción responsable. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN DIGITAL y el LENGUAJE AUDIOVISUAL y multimedia (imagen, sonido, texto, movimiento), los GÉNEROS DIGITALES (blog, PODCAST, video, redes), la producción de CONTENIDOS responsables y la NARRATIVA audiovisual (guion, storyboard, edición básica). Reflexionamos sobre la ALFABETIZACIÓN DIGITAL, la CIUDADANÍA DIGITAL, la huella digital y el uso ético y seguro de las tecnologías. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes producen un contenido digital responsable (un video corto, un podcast, una campaña en redes) sobre un tema de interés comunitario: planifican el guion o storyboard, lo realizan con los recursos disponibles y lo difunden cuidando la ética y la seguridad digital. Presentan su producto y reflexionan sobre su impacto. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comunicación digital y audiovisual? ¿Cómo lo aprendí? ¿Cómo comunico bien con imagen y sonido? ¿Cómo cuido mi huella digital y la ética en línea? ¿Cómo uso las tecnologías para el bien común? Valoramos la comunicación digital creativa, responsable y ética como competencia clave del siglo XXI. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume una comunicación digital creativa, responsable y ética y valora la ciudadanía digital y el cuidado de la huella digital.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el lenguaje audiovisual, los géneros digitales, la narrativa audiovisual y la ciudadanía digital.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica y produce un contenido digital responsable (video, podcast o campaña) sobre un tema comunitario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Comunicar en lo digital y audiovisual',
    'Estudio de la comunicación digital y audiovisual con la producción de un contenido digital responsable para la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Hablar como profesionales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='La comunicación oral profesional';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Simulamos situaciones reales del futuro: una entrevista de trabajo, una presentación ante un jurado, una negociación. Los estudiantes notan que comunicar bien en estos contextos abre puertas. Recuperan la oratoria y el debate de 3°-4° y avanzan a la comunicación oral profesional y académica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN ORAL PROFESIONAL y académica: la EXPOSICIÓN y la presentación con apoyos visuales, la ENTREVISTA (de trabajo, periodística) y sus técnicas, la reunión y la NEGOCIACIÓN, la comunicación ASERTIVA y la ESCUCHA ACTIVA, los recursos verbales, PARAVERBALES y no verbales y el manejo del público, del tiempo y de los nervios. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes preparan y realizan una comunicación oral profesional (una presentación con apoyo visual, una entrevista de trabajo simulada o una negociación), aplicando la asertividad, la escucha activa y los recursos verbales y no verbales. Se coevalúan con una pauta y reflexionan sobre su desempeño y sus áreas de mejora. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comunicación oral profesional? ¿Cómo lo aprendí? ¿Qué hice bien y qué mejorar en una entrevista o presentación? ¿Cómo manejo los nervios y comunico con seguridad? ¿Por qué esto me servirá en mi futuro? Valoramos la comunicación oral profesional, asertiva y respetuosa como competencia clave para la vida y el trabajo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Se comunica con asertividad y respeto, escucha activamente y valora la comunicación oral profesional para la vida y el trabajo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la exposición profesional, la entrevista, la negociación, la asertividad y los recursos de la comunicación oral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Prepara y realiza una comunicación oral profesional aplicando la asertividad, la escucha activa y los recursos verbales y no verbales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hablar como profesionales',
    'Estudio de la comunicación oral profesional con la preparación y realización de una presentación, entrevista o negociación.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '5°' AND c.trimestre = 2;

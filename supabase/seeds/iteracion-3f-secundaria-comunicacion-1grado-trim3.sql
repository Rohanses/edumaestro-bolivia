-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3f — Secundaria · Comunicación y Lenguajes · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: texto teatral, texto argumentativo y debate, los medios
--   de comunicación y el pensamiento crítico, y la literatura boliviana.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',3,1,
 'Desarrollamos las capacidades comunicativas mediante la dramatización de textos teatrales, la argumentación y el debate, la lectura crítica de los medios y la apreciación de la literatura boliviana, para fortalecer la expresión, el pensamiento crítico y la identidad cultural.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en teatro, argumentación y pensamiento crítico. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','1°',3,1,
 'Dramatizamos textos teatrales, producimos textos argumentativos y participamos en debates, analizamos críticamente los medios de comunicación y valoramos la literatura boliviana, para comunicarnos con criterio y sentido crítico al concluir el primer grado de secundaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en argumentación, lectura crítica y literatura. Verbo: Dramatizamos y analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',3,
 'El texto teatral y la dramatización',
 'El género dramático: el texto teatral escrito para ser representado. Estructura: actos, escenas y cuadros. El diálogo, el monólogo, el aparte y las acotaciones. Los personajes y el conflicto dramático. Los elementos de la representación: voz, gesto, movimiento, escenografía y vestuario. La adaptación de una narración a guion teatral y su dramatización.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','1°',3,
 'El texto argumentativo y el debate',
 'La argumentación: defender una postura con razones. Estructura del texto argumentativo: tesis, argumentos, contraargumentos y conclusión. Los tipos de argumentos y los conectores argumentativos. La diferencia entre hecho y opinión. El debate: reglas, roles, escucha y réplica respetuosa. La producción de un texto de opinión y la participación en un debate.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',3,
 'Los medios de comunicación y el pensamiento crítico',
 'Los medios de comunicación: prensa, radio, televisión e internet/redes sociales. Los géneros periodísticos (noticia, crónica, entrevista, opinión). El propósito de los mensajes (informar, entretener, persuadir). La publicidad y sus estrategias. La información veraz frente a las noticias falsas: verificación de fuentes. El uso responsable de internet y las redes.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',3,
 'Literatura boliviana',
 'La literatura boliviana y su valor cultural. Autores y obras representativos (Adela Zamudio, Franz Tamayo, Óscar Alfaro, Ricardo Jaimes Freyre, Néstor Taboada Terán). Los géneros en la literatura nacional. La literatura oral de los pueblos indígena originarios. La lectura, el comentario y la apreciación de textos literarios bolivianos. El fomento del hábito lector.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las tablas: hacemos teatro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='El texto teatral y la dramatización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos en voz alta, repartiendo personajes, un fragmento de una obra teatral. Los estudiantes observan cómo se escribe (los nombres antes de cada parlamento, las acotaciones) y lo comparan con un cuento. Improvisan una escena breve con un conflicto sencillo y conversan sobre qué hace falta para representarla. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el GÉNERO DRAMÁTICO y el texto teatral: su estructura (ACTOS, ESCENAS, cuadros), el DIÁLOGO, el monólogo, el aparte y las ACOTACIONES. Analizamos los PERSONAJES y el CONFLICTO dramático, y los ELEMENTOS de la representación (voz, gesto, movimiento, escenografía, vestuario). Vemos cómo se adapta una narración a guion teatral. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes adaptan una leyenda o cuento boliviano a un breve guion teatral con diálogos y acotaciones, reparten los papeles, ensayan cuidando la voz, el gesto y el movimiento, y preparan una escenografía sencilla. Representan su obra ante el curso en una jornada teatral. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto teatral y la dramatización? ¿Cómo lo aprendí? ¿Qué fue más difícil: escribir el guion o representar? ¿Cómo trabajamos en equipo? ¿Cómo me sentí actuando? Valoramos el teatro como arte colectivo y medio de expresión cultural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Participa con compromiso en el trabajo teatral en equipo, respeta los aportes de todos y valora el teatro como expresión cultural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el género dramático, la estructura del texto teatral (actos, escenas, diálogo, acotaciones) y la representación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Adapta una narración a guion teatral con diálogos y acotaciones y participa en su dramatización ante el grupo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las tablas: hacemos teatro',
    'Adaptación de una narración boliviana a guion teatral y su dramatización en una jornada teatral del curso.',
    'creativa', 6, 'mixto', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El arte de argumentar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='El texto argumentativo y el debate';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Planteamos un tema polémico y cercano (el uso del celular en el colegio, el cuidado del medio ambiente). Los estudiantes dan su opinión y notamos que hay posturas distintas. Conversamos: ¿cómo convencemos con razones y no solo con "porque sí"? Distinguimos entre afirmaciones que son hechos y las que son opiniones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el TEXTO ARGUMENTATIVO: la TESIS, los ARGUMENTOS, los CONTRAARGUMENTOS y la CONCLUSIÓN. Conocemos los tipos de argumentos (ejemplos, datos, autoridad, causa) y los CONECTORES argumentativos. Distinguimos HECHO de OPINIÓN. Aprendemos las reglas del DEBATE: roles, turnos, escucha activa y réplica respetuosa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante escribe un texto de opinión con tesis, argumentos, un contraargumento y conclusión, usando conectores. Organizamos un DEBATE sobre un tema de interés: la clase se divide en posturas, prepara sus argumentos y debate con respeto, con un moderador. Evaluamos entre pares la solidez de los argumentos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la argumentación y el debate? ¿Cómo lo aprendí? ¿Por qué es importante dar razones y escuchar otras posturas? ¿Cómo me sentí al defender mi opinión con respeto? Valoramos el diálogo argumentado como base de la convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Defiende sus ideas con respeto, escucha las posturas diferentes y valora el diálogo argumentado en la convivencia democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del texto argumentativo, los tipos de argumentos, los conectores y las reglas del debate.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce un texto argumentativo estructurado y participa en un debate con argumentos sólidos y escucha respetuosa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte de argumentar',
    'Producción de textos de opinión y un debate con argumentos y conectores sobre temas de interés del curso.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Lectores críticos de los medios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='Los medios de comunicación y el pensamiento crítico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos distintos mensajes: una noticia, un anuncio publicitario y una publicación de redes sociales. Los estudiantes identifican su propósito (informar, vender, emocionar) y discuten cuáles son confiables. Comentan cuántos mensajes reciben al día y si todos dicen la verdad. Despertamos la mirada crítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos los MEDIOS de comunicación (prensa, radio, TV, internet/redes) y los GÉNEROS periodísticos (noticia, crónica, entrevista, opinión). Analizamos el PROPÓSITO de los mensajes y las estrategias de la PUBLICIDAD. Aprendemos a distinguir la información VERAZ de las NOTICIAS FALSAS y a VERIFICAR fuentes, y reflexionamos sobre el uso responsable de internet y las redes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes analizan críticamente un mensaje real (noticia, anuncio o publicación) con una guía (emisor, propósito, hecho/opinión, fiabilidad). Luego producen su propio mensaje responsable: una noticia escolar veraz o una campaña sobre el uso crítico de las redes, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y el pensamiento crítico? ¿Cómo lo aprendí? ¿Cómo verifico si una noticia es verdadera? ¿Uso las redes de forma responsable? Valoramos el pensamiento crítico como herramienta para no dejarnos manipular y ser ciudadanos informados. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume una actitud crítica y responsable frente a los mensajes de los medios y el uso de internet y las redes sociales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los medios y géneros periodísticos, el propósito de los mensajes, la publicidad y la verificación de la información.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente un mensaje de los medios y produce un mensaje propio responsable y veraz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lectores críticos de los medios',
    'Análisis crítico de mensajes de los medios y la publicidad y producción de un mensaje propio responsable.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Voces de la literatura boliviana"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='Literatura boliviana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos textos breves de autores bolivianos (un poema de Adela Zamudio, una fábula de Óscar Alfaro, un fragmento narrativo). Los estudiantes comparten qué les transmitió cada texto y qué saben de sus autores. Conversamos sobre la literatura oral de los pueblos y las historias que se cuentan en sus comunidades. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Conocemos la LITERATURA BOLIVIANA y su valor cultural: autores y obras representativos (Adela Zamudio, Franz Tamayo, Óscar Alfaro, Ricardo Jaimes Freyre, Néstor Taboada Terán) y los géneros en la literatura nacional. Valoramos la LITERATURA ORAL de los pueblos indígena originarios. Aprendemos a comentar y apreciar un texto literario (tema, recursos, mensaje). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes investigan un autor o una obra de la literatura boliviana y preparan una presentación (vida, obra, un fragmento y por qué recomendarla). Cada estudiante escribe un comentario literario de un texto leído. Organizamos una "feria de la literatura boliviana" y un compromiso lector personal. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre la literatura boliviana? ¿Cómo lo aprendí? ¿Qué autor u obra me gustó más y por qué? ¿Qué quiero seguir leyendo? Valoramos la literatura boliviana como parte de nuestra identidad y el hábito lector como fuente de disfrute y conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como patrimonio cultural y desarrolla el gusto y el hábito por la lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Conoce autores y obras representativos de la literatura boliviana y la literatura oral de los pueblos originarios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga y presenta un autor u obra boliviana y elabora un comentario literario de un texto leído.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Voces de la literatura boliviana',
    'Estudio y apreciación de autores y obras de la literatura boliviana con una feria literaria y un comentario propio.',
    'cultural', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '1°' AND c.trimestre = 3;

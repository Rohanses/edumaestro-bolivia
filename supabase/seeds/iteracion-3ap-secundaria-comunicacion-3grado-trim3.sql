-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ap — Secundaria · Comunicación y Lenguajes · 3° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: la literatura boliviana y latinoamericana contemporánea,
--   la comunicación oral y el debate, la lectura crítica y el pensamiento, y
--   un proyecto comunicativo integrador.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',3,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura boliviana y latinoamericana contemporánea, el debate y la comunicación oral, la lectura crítica y un proyecto comunicativo, para fortalecer la expresión, el pensamiento crítico y la identidad cultural.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura contemporánea, debate y proyecto. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','3°',3,1,
 'Valoramos la literatura boliviana y latinoamericana, participamos en debates con argumentos, leemos críticamente y producimos un proyecto comunicativo, asumiendo la lengua como herramienta de pensamiento, participación e identidad al concluir el tercer grado.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en participación, lectura crítica y producción integradora. Verbo: Valoramos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',3,
 'Literatura boliviana y latinoamericana contemporánea',
 'La literatura latinoamericana del siglo XX y contemporánea: el realismo mágico y el boom (García Márquez, Cortázar, Vargas Llosa, nociones). La literatura boliviana contemporánea: narradores y poetas actuales. Los temas de la literatura latinoamericana (la identidad, lo social, lo fantástico). La literatura de los pueblos indígenas hoy. La lectura, el comentario y la valoración crítica de obras. El fomento del hábito lector autónomo.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','3°',3,
 'La comunicación oral, el debate y la oratoria',
 'La comunicación oral formal de nivel avanzado. El debate académico: la moción, los roles, la argumentación y la refutación oral, las reglas y la evaluación. La oratoria y el discurso persuasivo. La mesa redonda y el panel. Los recursos verbales y no verbales y el manejo del público y del tiempo. La escucha activa y la réplica respetuosa. La preparación y la participación en un debate sobre un tema del contexto.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',3,
 'La lectura crítica y el pensamiento',
 'La lectura crítica como diálogo con el texto. Los niveles de lectura: literal, inferencial y crítico-valorativo. La distinción entre hechos, opiniones e inferencias. La identificación de la postura, las intenciones y los supuestos del autor. La evaluación de la validez y la confiabilidad de un texto. La relación entre textos (intertextualidad). El lector autónomo y crítico frente a cualquier tipo de texto.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',3,
 'Proyecto comunicativo integrador',
 'La integración de las capacidades comunicativas en un proyecto. La planificación de un producto comunicativo para la comunidad: una revista o periódico escolar, un programa de radio, un blog, un recital, una campaña o una antología. La distribución de roles y el trabajo en equipo. La aplicación de la investigación, la redacción, la edición y la oralidad. La difusión del producto y la evaluación del proceso. La comunicación al servicio de la comunidad.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Nuestra América en la literatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=3 AND titulo='Literatura boliviana y latinoamericana contemporánea';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un breve relato del realismo mágico donde lo cotidiano y lo fantástico se mezclan con naturalidad. Los estudiantes comentan cómo la literatura latinoamericana mira nuestra realidad de un modo único. Recuperan la literatura boliviana e hispanoamericana de 2° y descubren las grandes voces contemporáneas de Nuestra América. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA LATINOAMERICANA del siglo XX y contemporánea: el REALISMO MÁGICO y el BOOM (García Márquez, Cortázar, Vargas Llosa) y sus temas (la identidad, lo social, lo fantástico). Presentamos la LITERATURA BOLIVIANA CONTEMPORÁNEA (narradores y poetas actuales) y la literatura de los PUEBLOS INDÍGENAS hoy, promoviendo la lectura, el comentario y la valoración crítica de obras. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante o grupo elige una obra o autor de la literatura boliviana o latinoamericana contemporánea, la lee y elabora una reseña crítica o un comentario literario con su valoración personal. Organizan un círculo de lectura o una feria del libro del aula donde comparten y recomiendan sus lecturas, fomentando el hábito lector autónomo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana y latinoamericana contemporánea? ¿Cómo lo aprendí? ¿Cómo refleja esta literatura nuestra identidad y nuestra realidad? ¿Qué obra me marcó y por qué? ¿Cómo cultivo el gusto por leer? Valoramos la literatura de Nuestra América como patrimonio, identidad y fuente de pensamiento crítico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura de Nuestra América como patrimonio e identidad y cultiva el hábito y el gusto por la lectura autónoma.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura latinoamericana contemporánea (realismo mágico, boom) y la literatura boliviana actual y sus temas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Lee y comenta críticamente una obra contemporánea y elabora una reseña con su valoración personal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Nuestra América en la literatura',
    'Estudio de la literatura boliviana y latinoamericana contemporánea con la reseña crítica de una obra y un círculo de lectura.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El arte de debatir"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=3 AND titulo='La comunicación oral, el debate y la oratoria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Vemos un fragmento de un debate y conversamos sobre qué hace ganar a un buen debatiente: argumentos sólidos, escucha, réplica y respeto. Los estudiantes proponen un tema polémico cercano y se entusiasman por defender posturas. Recuperan la argumentación y la oratoria de 2° y avanzan al debate académico formal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN ORAL avanzada y el DEBATE ACADÉMICO: la MOCIÓN, los ROLES, la argumentación y la REFUTACIÓN oral, las reglas y la evaluación. Estudiamos la ORATORIA y el discurso persuasivo, la MESA REDONDA y el PANEL, los recursos verbales y no verbales y el manejo del público y del tiempo, la ESCUCHA ACTIVA y la réplica respetuosa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes preparan y realizan un DEBATE sobre un tema del contexto: se organizan en equipos a favor y en contra, investigan, construyen argumentos y refutaciones y debaten respetando los roles y los tiempos. Un grupo modera y otro evalúa con una pauta. Tras el debate, reflexionan sobre la calidad de los argumentos y la escucha. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el debate y la comunicación oral? ¿Cómo lo aprendí? ¿Qué hice bien al argumentar y escuchar y qué mejorar? ¿Cómo manejé los nervios y el respeto al adversario? ¿Por qué el debate es importante en la democracia? Valoramos el debate y la palabra como herramientas de participación democrática y convivencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Participa con respeto y escucha activa, valora el debate como herramienta democrática y respeta las ideas del adversario.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del debate académico, los roles, la refutación oral y los recursos de la oratoria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Prepara y participa en un debate construyendo argumentos y refutaciones y usando recursos verbales y no verbales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte de debatir',
    'Estudio del debate académico y la oratoria con la preparación y realización de un debate sobre un tema del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Leer con mirada crítica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=3 AND titulo='La lectura crítica y el pensamiento';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un mismo texto de opinión de dos maneras: primero ingenuamente y luego preguntándonos quién lo escribe, para qué y qué intereses defiende. Los estudiantes descubren que pueden "dialogar" con el texto y cuestionarlo. Recuperan la comprensión lectora y el análisis del discurso ya trabajados y los integran en la lectura crítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LECTURA CRÍTICA como diálogo con el texto y los NIVELES de lectura: LITERAL, INFERENCIAL y CRÍTICO-VALORATIVO. Aprendemos a distinguir HECHOS, OPINIONES e inferencias, a identificar la POSTURA, las intenciones y los SUPUESTOS del autor, a evaluar la VALIDEZ y la confiabilidad de un texto y a relacionar textos (INTERTEXTUALIDAD), formando un lector autónomo y crítico. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen críticamente un texto polémico aplicando los tres niveles: extraen la información, infieren lo no dicho y valoran la postura y la validez del autor, distinguiendo hechos de opiniones. Elaboran un comentario crítico fundamentado y lo contrastan con otro texto sobre el mismo tema, presentando su análisis al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la lectura crítica? ¿Cómo lo aprendí? ¿Por qué no debo creer todo lo que leo sin cuestionarlo? ¿Cómo distingo un hecho de una opinión? ¿Cómo me vuelve esto un lector más libre? Valoramos la lectura crítica como herramienta de autonomía intelectual y defensa frente a la manipulación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume la lectura crítica como herramienta de autonomía intelectual y defensa frente a la manipulación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los niveles de lectura, la distinción entre hechos e opiniones y la evaluación de la postura y validez de un texto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Lee críticamente un texto en sus tres niveles, distingue hechos de opiniones y elabora un comentario crítico fundamentado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer con mirada crítica',
    'Estudio de la lectura crítica y sus niveles con el comentario crítico fundamentado de un texto polémico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Comunicar para la comunidad: proyecto integrador"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=3 AND titulo='Proyecto comunicativo integrador';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre qué le gustaría comunicar al curso a su comunidad: noticias de la escuela, voces de los abuelos, poesía propia, una campaña por un problema local. Los estudiantes proponen ideas de productos comunicativos (revista, radio, blog, recital). Integran todo lo aprendido en el año y eligen, de forma democrática, un proyecto comunicativo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la PLANIFICACIÓN de un PROYECTO COMUNICATIVO que integre las capacidades del año: la elección del PRODUCTO (revista o periódico escolar, programa de radio, blog, recital, campaña o antología), la distribución de ROLES y el TRABAJO EN EQUIPO, y la aplicación de la INVESTIGACIÓN, la REDACCIÓN, la EDICIÓN y la ORALIDAD. Definimos las fases, la DIFUSIÓN y la evaluación del proceso. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes ejecutan el proyecto comunicativo en equipo: investigan, redactan y editan los contenidos, preparan la parte oral o gráfica y elaboran el producto final (un número de la revista, un programa de radio, una antología, una campaña). Lo difunden en la comunidad educativa y evalúan tanto el producto como el trabajo en equipo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al realizar el proyecto comunicativo? ¿Cómo lo aprendí? ¿Cómo integré la investigación, la escritura y la oralidad? ¿Cómo trabajamos en equipo? ¿De qué manera nuestro producto sirve a la comunidad? Valoramos la comunicación como herramienta de participación, servicio a la comunidad y construcción colectiva al cerrar el tercer grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la comunicación como servicio a la comunidad y demuestra responsabilidad y colaboración en el trabajo en equipo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la planificación de un proyecto comunicativo y la integración de la investigación, la redacción, la edición y la oralidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, produce y difunde en equipo un producto comunicativo para la comunidad integrando las capacidades del año.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Comunicar para la comunidad: proyecto integrador',
    'Proyecto comunicativo integrador (revista, radio, blog, recital o campaña) que articula las capacidades del año al servicio de la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '3°' AND c.trimestre = 3;

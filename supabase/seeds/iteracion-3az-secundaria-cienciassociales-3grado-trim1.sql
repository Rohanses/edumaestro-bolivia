-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3az — Secundaria · Ciencias Sociales · 3° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (historia mundial y de Bolivia) → enfoque
--   conceptual: las ciencias sociales y el estudio de la sociedad, la
--   estructura social, la cultura y la identidad, y la sociedad boliviana.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',1,1,
 'Desarrollamos la conciencia social y crítica mediante el estudio de las ciencias sociales, la estructura de la sociedad, la cultura y la identidad y la sociedad boliviana, a través de la investigación, para comprender la realidad social y fortalecer la identidad intercultural y descolonizadora.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en sociedad, cultura e identidad. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','3°',1,1,
 'Analizamos la sociedad y sus estructuras, la cultura y la interculturalidad y las características de la sociedad boliviana, valorando la diversidad y los saberes de los pueblos, para construir una identidad crítica, intercultural y descolonizadora.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en análisis social e identidad descolonizadora. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',1,
 'Las ciencias sociales y el estudio de la sociedad',
 'Las ciencias sociales y su objeto de estudio: la sociedad humana. Las disciplinas: la sociología, la antropología, la ciencia política, la economía, la historia y la geografía. Los métodos de investigación social (observación, encuesta, entrevista). El pensamiento crítico frente a la realidad social. Los hechos y fenómenos sociales. La importancia de comprender la sociedad para transformarla. La objetividad y los valores en las ciencias sociales.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',1,
 'La estructura y la organización social',
 'La sociedad como sistema. Los grupos sociales (primarios y secundarios) y las instituciones sociales (familia, escuela, comunidad, Estado). La estratificación social: clases sociales, estatus y movilidad social. La desigualdad social y sus causas. Los roles y las normas sociales. El cambio social y los movimientos sociales. La cohesión y los conflictos sociales. La construcción de una sociedad más justa.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',1,
 'Cultura, identidad e interculturalidad',
 'El concepto de cultura: material e inmaterial. La diversidad cultural del mundo y de Bolivia. La identidad cultural personal y colectiva. Los pueblos indígena originario campesinos y sus cosmovisiones, saberes y lenguas. El etnocentrismo y el relativismo cultural. La interculturalidad y la descolonización. La discriminación, el racismo y su prevención. El patrimonio cultural y su valoración.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','3°',1,
 'La sociedad boliviana hoy',
 'La composición y la dinámica de la sociedad boliviana actual. La población: diversidad étnica, lingüística y regional. La urbanización y los cambios en la vida social. La familia y la juventud en Bolivia. Las desigualdades sociales (económicas, de género, regionales) y los avances en derechos. Los movimientos sociales en Bolivia. La sociedad plurinacional y los desafíos de la convivencia y la equidad.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Comprender la sociedad: las ciencias sociales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=1 AND titulo='Las ciencias sociales y el estudio de la sociedad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de una pregunta social cercana: ¿por qué hay personas que migran del campo a la ciudad? Los estudiantes proponen explicaciones y notan que para responder bien hace falta investigar la realidad social. Recuperan lo que estudiaron en historia y geografía y descubren las ciencias sociales y sus métodos para comprender la sociedad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos las CIENCIAS SOCIALES y su objeto (la SOCIEDAD humana) y sus DISCIPLINAS: SOCIOLOGÍA, ANTROPOLOGÍA, ciencia política, economía, historia y geografía. Estudiamos los MÉTODOS de investigación social (observación, encuesta, entrevista), el PENSAMIENTO CRÍTICO ante la realidad y los hechos y fenómenos sociales, reflexionando sobre la objetividad y los valores en las ciencias sociales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes realizan una mini-investigación social sobre un tema de su comunidad (un problema, una costumbre): formulan una pregunta, eligen un método (una breve encuesta o entrevista), recogen datos y los analizan. Presentan sus hallazgos en un informe, valorando el aporte de las ciencias sociales para comprender la realidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ciencias sociales? ¿Cómo lo aprendí? ¿Por qué necesitamos investigar la sociedad y no solo opinar? ¿Qué disciplina me interesó más? ¿Cómo me ayuda el pensamiento crítico a entender mi entorno? Valoramos las ciencias sociales como herramienta para comprender la realidad y transformarla con justicia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las ciencias sociales como herramienta para comprender y transformar la realidad y asume una actitud crítica y rigurosa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el objeto, las disciplinas y los métodos de investigación de las ciencias sociales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Realiza una mini-investigación social aplicando un método (encuesta o entrevista) y analiza y presenta sus hallazgos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Comprender la sociedad: las ciencias sociales',
    'Estudio de las ciencias sociales y sus métodos con una mini-investigación social sobre un tema de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cómo se organiza la sociedad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=1 AND titulo='La estructura y la organización social';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Dibujamos el "mapa" de los grupos a los que pertenecemos (familia, curso, comunidad, equipo) y conversamos sobre cómo nos influyen y qué normas tiene cada uno. Los estudiantes notan que la sociedad está organizada en grupos e instituciones, pero también que hay desigualdades. Recuperan la sociedad estamental y de clases de la historia y descubren la estructura social. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la sociedad como SISTEMA: los GRUPOS sociales (primarios y secundarios) y las INSTITUCIONES (familia, escuela, comunidad, Estado). Estudiamos la ESTRATIFICACIÓN social (CLASES, estatus, MOVILIDAD) y la DESIGUALDAD social y sus causas, los ROLES y las NORMAS, el CAMBIO social y los MOVIMIENTOS SOCIALES, y la cohesión y los conflictos en la construcción de una sociedad más justa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan una desigualdad social concreta de Bolivia (económica, de género, regional o de acceso a la educación) con datos, identificando sus causas y consecuencias. Investigan un movimiento social que haya luchado por mayor justicia y elaboran una propuesta o reflexión sobre cómo construir una sociedad más equitativa, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estructura social? ¿Cómo lo aprendí? ¿Por qué existen desigualdades sociales? ¿Cómo influyen los grupos e instituciones en mi vida? ¿Qué puedo hacer por una sociedad más justa? Valoramos el compromiso con la justicia social y la construcción de una sociedad equitativa y solidaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume el compromiso con la justicia social y la equidad y rechaza las desigualdades y la discriminación social.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los grupos e instituciones sociales, la estratificación, la movilidad y la desigualdad social y el cambio social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza una desigualdad social de Bolivia con datos e investiga un movimiento social, proponiendo ideas de equidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se organiza la sociedad',
    'Estudio de la estructura y la desigualdad social con el análisis de una desigualdad de Bolivia y un movimiento social.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Cultura, identidad e interculturalidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=1 AND titulo='Cultura, identidad e interculturalidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Compartimos elementos de nuestra cultura (idioma, comida, música, fiestas, valores) y la diversidad que hay en el curso. Los estudiantes reconocen lo propio y lo distinto y conversan sobre experiencias de discriminación. Recuperan las culturas de Abya Yala y el Estado Plurinacional de 1° y profundizan en la cultura, la identidad y la interculturalidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el concepto de CULTURA (material e inmaterial), la DIVERSIDAD cultural del mundo y de Bolivia y la IDENTIDAD personal y colectiva. Estudiamos los PUEBLOS INDÍGENA ORIGINARIO CAMPESINOS y sus cosmovisiones, saberes y lenguas, el ETNOCENTRISMO y el relativismo cultural, la INTERCULTURALIDAD y la DESCOLONIZACIÓN, y la prevención de la DISCRIMINACIÓN y el RACISMO y la valoración del patrimonio cultural. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un aspecto de la cultura de un pueblo de Bolivia (una cosmovisión, un saber, una práctica) y lo comparten con respeto en una feria o exposición intercultural. Analizan un caso de discriminación o racismo y elaboran una propuesta o campaña por el respeto a la diversidad y contra el racismo, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cultura y la interculturalidad? ¿Cómo lo aprendí? ¿Por qué ninguna cultura es superior a otra? ¿Cómo valoro mi identidad y respeto la de los demás? ¿Cómo combato el racismo y la discriminación? Valoramos la diversidad cultural y la interculturalidad como riqueza y fundamento de la convivencia en el Estado Plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la diversidad cultural y la interculturalidad como riqueza y rechaza el racismo y toda forma de discriminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los conceptos de cultura, identidad, interculturalidad y descolonización y la diversidad de los pueblos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un aspecto cultural de un pueblo de Bolivia y elabora una campaña por el respeto a la diversidad y contra el racismo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cultura, identidad e interculturalidad',
    'Estudio de la cultura y la interculturalidad con una feria intercultural y una campaña contra el racismo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La sociedad boliviana hoy"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=1 AND titulo='La sociedad boliviana hoy';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre cómo es hoy la sociedad boliviana: ciudades que crecen, jóvenes con celular, familias diversas, muchas lenguas y culturas, pero también desigualdades. Los estudiantes describen los cambios que ven en su comunidad. Integran lo aprendido sobre estructura, cultura e identidad para analizar la sociedad boliviana actual. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la COMPOSICIÓN y la DINÁMICA de la sociedad boliviana actual: la POBLACIÓN (diversidad étnica, lingüística y regional), la URBANIZACIÓN y los cambios sociales, la FAMILIA y la JUVENTUD. Analizamos las DESIGUALDADES (económicas, de GÉNERO, regionales) y los avances en derechos, los MOVIMIENTOS SOCIALES y los desafíos de la convivencia y la EQUIDAD en la sociedad plurinacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un "retrato" de la sociedad boliviana actual con datos sobre población, diversidad y desigualdades, e identifican un desafío social (la juventud, la equidad de género, la migración). Proponen acciones para mejorar la convivencia y la equidad en su comunidad y las presentan con compromiso social. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la sociedad boliviana hoy? ¿Cómo lo aprendí? ¿Qué cambios y qué problemas vive nuestra sociedad? ¿Cómo aporto a una convivencia equitativa? ¿Qué papel tiene la juventud? Valoramos la sociedad plurinacional, diversa y en cambio, y el compromiso juvenil con su transformación justa y solidaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la sociedad plurinacional diversa y asume el compromiso juvenil con una convivencia justa, equitativa y solidaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la composición, la dinámica, las desigualdades y los desafíos de la sociedad boliviana actual.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un retrato con datos de la sociedad boliviana actual y propone acciones de convivencia y equidad para su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La sociedad boliviana hoy',
    'Estudio de la sociedad boliviana actual con un retrato con datos y propuestas de convivencia y equidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '3°' AND c.trimestre = 1;

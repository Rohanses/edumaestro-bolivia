-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cj — Secundaria · Ciencias Sociales · 5° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la SOCIOLOGÍA: la sociedad y su estudio, la
--   estructura y las instituciones, el cambio y los movimientos sociales y
--   los problemas sociales contemporáneos de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',1,1,
 'Desarrollamos la conciencia social y crítica mediante el estudio de la sociología, la estructura social, el cambio y los movimientos sociales y los problemas sociales de Bolivia, a través de la investigación, para comprender la sociedad y fortalecer el compromiso con la justicia y la transformación social.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en sociología, cambio social y problemas sociales. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','5°',1,1,
 'Analizamos la sociedad y sus estructuras, las instituciones, el cambio y los movimientos sociales y los problemas sociales contemporáneos de Bolivia con las herramientas de la sociología, valorando la justicia social, para asumir una mirada crítica y transformadora.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en análisis sociológico y compromiso transformador. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',1,
 'La sociología y el estudio de la sociedad',
 'La sociología como ciencia de la sociedad. El objeto y los métodos de la sociología. Los grandes pensadores y las corrientes sociológicas (nociones: Comte, Marx, Durkheim, Weber). La imaginación sociológica y la mirada crítica de lo social. Los conceptos básicos: hecho social, acción social, socialización. La investigación social y sus técnicas. La aplicación de la sociología a la comprensión de la realidad boliviana.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','5°',1,
 'La estructura y las instituciones sociales',
 'La estructura social: los grupos, las clases y los estratos sociales. La estratificación y la movilidad social. Las instituciones sociales (familia, educación, religión, Estado, economía) y sus funciones. Los roles, los estatus y las normas. El poder y la dominación en la sociedad. La desigualdad social y sus causas. La estructura social de Bolivia y su transformación. La construcción de una sociedad más justa e igualitaria.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','5°',1,
 'El cambio social y los movimientos sociales',
 'El cambio social: factores y formas. Las revoluciones y las reformas. Los movimientos sociales como agentes del cambio (obrero, indígena, feminista, ecologista, juvenil). La teoría de los movimientos sociales. La acción colectiva y la organización social. Los movimientos sociales en la historia de Bolivia y su rol protagónico. La participación social y la transformación de la sociedad. La sociología del cambio en Bolivia.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','5°',1,
 'Los problemas sociales contemporáneos de Bolivia',
 'Los problemas sociales actuales: la pobreza y la desigualdad, la exclusión y la discriminación, la violencia (de género, juvenil), las adicciones, la migración y el desempleo. El análisis de las causas estructurales. La cuestión de género y las desigualdades. La juventud y sus desafíos. Las políticas sociales y la respuesta del Estado. La participación ciudadana frente a los problemas sociales. La construcción de soluciones colectivas y comunitarias.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Mirar la sociedad: la sociología"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='La sociología y el estudio de la sociedad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de un hecho social cotidiano (el desempleo, la migración, una moda) y nos preguntamos por sus causas profundas más allá de lo individual. Los estudiantes ejercitan la "imaginación sociológica". Recuperan las ciencias sociales de 3° y profundizan en la sociología como ciencia que estudia la sociedad con rigor. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la SOCIOLOGÍA como ciencia de la sociedad, su OBJETO y sus MÉTODOS, los grandes pensadores y CORRIENTES (Comte, MARX, DURKHEIM, WEBER) y la IMAGINACIÓN SOCIOLÓGICA. Estudiamos los conceptos básicos (HECHO SOCIAL, acción social, SOCIALIZACIÓN) y la INVESTIGACIÓN SOCIAL y sus técnicas, aplicados a la comprensión de la realidad boliviana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes realizan una investigación sociológica sobre un fenómeno de su comunidad (una costumbre, un problema, un cambio): formulan una pregunta, aplican una técnica (encuesta, entrevista, observación), analizan los datos con conceptos sociológicos y presentan sus hallazgos con mirada crítica. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la sociología? ¿Cómo lo aprendí? ¿Qué es la imaginación sociológica? ¿Por qué los problemas individuales tienen raíces sociales? ¿Cómo me ayuda a entender mi realidad? Valoramos la sociología como herramienta para comprender críticamente la sociedad y contribuir a transformarla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la sociología para comprender críticamente la sociedad y asume una actitud rigurosa y transformadora.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la sociología, su objeto y métodos, las corrientes y los conceptos básicos del análisis social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Realiza una investigación sociológica sobre un fenómeno de su comunidad aplicando técnicas y conceptos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mirar la sociedad: la sociología',
    'Estudio de la sociología y sus métodos con una investigación sociológica sobre un fenómeno de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cómo se estructura la sociedad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='La estructura y las instituciones sociales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos las instituciones que organizan nuestra vida (la familia, la escuela, el Estado) y las diferencias de clase y oportunidades en la sociedad. Los estudiantes reconocen la estructura social y la desigualdad. Recuperan la estructura social de 3° y la profundizan con las instituciones, la estratificación y la movilidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ESTRUCTURA SOCIAL (grupos, CLASES, estratos), la ESTRATIFICACIÓN y la MOVILIDAD social, las INSTITUCIONES (familia, educación, religión, Estado, economía) y sus funciones, los ROLES, ESTATUS y NORMAS, el PODER y la DOMINACIÓN, la DESIGUALDAD social y sus causas, y la estructura social de BOLIVIA y su transformación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan la estructura social de Bolivia con datos (clases, ingresos, acceso a la educación y la salud) e investigan una institución social y su rol. Identifican una desigualdad estructural y proponen, con argumentos sociológicos, vías para una sociedad más justa, presentando sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estructura y las instituciones sociales? ¿Cómo lo aprendí? ¿Por qué existe la desigualdad social? ¿Cómo influyen las instituciones en mi vida? ¿Qué hace posible la movilidad social? Valoramos el compromiso con la justicia social y la construcción de una sociedad más igualitaria e inclusiva. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume el compromiso con la justicia social y la construcción de una sociedad más igualitaria e inclusiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la estructura social, la estratificación, la movilidad, las instituciones sociales y la desigualdad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza la estructura social de Bolivia con datos e investiga una institución proponiendo vías hacia la justicia social.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se estructura la sociedad',
    'Estudio de la estructura y las instituciones sociales con el análisis de la desigualdad estructural de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La sociedad que cambia: los movimientos sociales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='El cambio social y los movimientos sociales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Recordamos cómo en Bolivia los movimientos sociales (obreros, indígenas, campesinos) han transformado la historia. Los estudiantes reconocen la fuerza de la organización colectiva. Recuperan los movimientos sociales de 4° y los analizan ahora con las herramientas de la sociología del cambio social. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el CAMBIO SOCIAL (factores y formas), las REVOLUCIONES y las REFORMAS, los MOVIMIENTOS SOCIALES como agentes del cambio (obrero, indígena, feminista, ecologista, juvenil), la TEORÍA de los movimientos sociales, la ACCIÓN COLECTIVA y la organización, y el rol PROTAGÓNICO de los movimientos sociales en la historia de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un movimiento social de Bolivia (su origen, sus demandas, su organización, sus logros y su rol histórico) y lo analizan con la teoría sociológica del cambio. Identifican una causa social vigente y proponen formas de participación y organización, presentando sus análisis con compromiso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el cambio social y los movimientos sociales? ¿Cómo lo aprendí? ¿Cómo transforman la sociedad los movimientos sociales? ¿Qué papel han tenido en Bolivia? ¿Cómo puedo participar en el cambio? Valoramos la organización colectiva y los movimientos sociales como motores de la justicia y la transformación social. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la organización colectiva y los movimientos sociales como motores de la justicia y asume un compromiso participativo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el cambio social, los movimientos sociales, la acción colectiva y su rol en la historia de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga y analiza un movimiento social de Bolivia con la teoría del cambio y propone formas de participación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La sociedad que cambia: los movimientos sociales',
    'Estudio del cambio social y los movimientos sociales con el análisis sociológico de un movimiento de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Los desafíos sociales de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='Los problemas sociales contemporáneos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Identificamos los problemas sociales que más afectan a Bolivia y a nuestra comunidad: la pobreza, la violencia de género, las adicciones, el desempleo juvenil. Los estudiantes expresan cómo les afectan. Recuperan la sociedad boliviana de 3° y profundizan en los problemas sociales con análisis estructural. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los PROBLEMAS SOCIALES actuales: la POBREZA y la DESIGUALDAD, la exclusión y la DISCRIMINACIÓN, la VIOLENCIA (de GÉNERO, juvenil), las ADICCIONES, la MIGRACIÓN y el DESEMPLEO. Analizamos las CAUSAS ESTRUCTURALES, la cuestión de GÉNERO, la JUVENTUD y sus desafíos, las POLÍTICAS SOCIALES y la participación ciudadana frente a los problemas sociales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un problema social de su comunidad con un enfoque estructural (causas, datos, afectados, políticas existentes) y diseñan una propuesta de acción o una campaña de sensibilización y solución comunitaria, con énfasis en la equidad de género y la inclusión, que difunden. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los problemas sociales de Bolivia? ¿Cómo lo aprendí? ¿Por qué los problemas sociales tienen causas estructurales? ¿Cómo afecta la desigualdad de género? ¿Cómo construimos soluciones colectivas? Valoramos la empatía, la equidad y el compromiso con la construcción de soluciones comunitarias a los problemas sociales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Demuestra empatía y compromiso con la equidad y la construcción de soluciones comunitarias a los problemas sociales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los problemas sociales contemporáneos de Bolivia, sus causas estructurales y las políticas sociales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un problema social con enfoque estructural y diseña una propuesta de acción o campaña comunitaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los desafíos sociales de Bolivia',
    'Estudio de los problemas sociales contemporáneos de Bolivia con una investigación estructural y una propuesta de acción comunitaria.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '5°' AND c.trimestre = 1;

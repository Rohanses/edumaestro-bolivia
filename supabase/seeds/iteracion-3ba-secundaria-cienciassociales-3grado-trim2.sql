-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ba — Secundaria · Ciencias Sociales · 3° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (sociedad y cultura) → el Estado y la política,
--   la democracia y la participación, la economía y el desarrollo, y los
--   derechos humanos y la ciudadanía.
-- Tras la serie 3az, la doble letra avanza a 3ba, 3bb… (estilo hoja de cálculo).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',2,1,
 'Desarrollamos la conciencia ciudadana mediante el estudio del Estado y la política, la democracia y la participación, la economía y el desarrollo y los derechos humanos, a través del análisis crítico, para fortalecer el ejercicio de la ciudadanía y el compromiso democrático.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación productiva territorial'],
 'Variante A: énfasis en Estado, democracia, economía y derechos. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','3°',2,1,
 'Analizamos la organización del Estado y la democracia, el funcionamiento de la economía y la vigencia de los derechos humanos, valorando la participación y la justicia social, para ejercer una ciudadanía activa, crítica y comprometida.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en ciudadanía activa y justicia social. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',2,
 'El Estado, el poder y la organización política',
 'El Estado: definición, elementos (territorio, población, gobierno, soberanía) y funciones. Las formas de Estado y de gobierno. El poder político y su legitimidad. El Estado Plurinacional de Bolivia (CPE 2009): los cuatro órganos del poder público y sus funciones, las autonomías y la división de poderes. La diferencia entre Estado, gobierno y nación. La importancia de las instituciones del Estado para la convivencia.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',2,
 'La democracia y la participación ciudadana',
 'La democracia: origen, principios y tipos (directa, representativa, comunitaria). La democracia intercultural en Bolivia. Los partidos políticos, las elecciones y el voto. El Órgano Electoral. El control social y la participación ciudadana. La cultura democrática, el diálogo y la resolución pacífica de conflictos. La transparencia y la lucha contra la corrupción. El rol de la juventud en la democracia.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',2,
 'La economía y el desarrollo',
 'La economía: necesidades, recursos, producción, distribución y consumo. Los factores y los agentes económicos. Los sistemas económicos. La economía plural de Bolivia (CPE): comunitaria, estatal, privada y social cooperativa. El mercado, la oferta y la demanda (nociones). El desarrollo y los indicadores (PIB, IDH). El desarrollo sostenible y el Vivir Bien. La economía familiar y el emprendimiento.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','3°',2,
 'Los derechos humanos y la ciudadanía',
 'Los derechos humanos: fundamento, características y generaciones (civiles y políticos, económicos-sociales-culturales, de los pueblos y el ambiente). La Declaración Universal de DDHH y los derechos en la CPE 2009. Los derechos de las mujeres, la niñez, los pueblos indígenas y los grupos vulnerables. Los mecanismos de protección (Defensoría del Pueblo). La ciudadanía: derechos, deberes y ciudadanía global. La cultura de paz y de derechos.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El Estado y el poder político"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=2 AND titulo='El Estado, el poder y la organización política';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de servicios y decisiones que afectan nuestra vida: las leyes, la escuela pública, la policía, los impuestos. Los estudiantes se preguntan quién organiza todo esto y cómo se toman las decisiones. Recuperan el Estado Plurinacional de 1° y profundizan en qué es el Estado, el poder político y la organización del poder público. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el ESTADO: definición, ELEMENTOS (territorio, población, gobierno, SOBERANÍA) y funciones, y las FORMAS de Estado y de gobierno. Estudiamos el PODER POLÍTICO y su legitimidad y el ESTADO PLURINACIONAL de Bolivia (CPE 2009): los CUATRO ÓRGANOS del poder público y sus funciones, las AUTONOMÍAS y la división de poderes, distinguiendo Estado, gobierno y nación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un esquema del Estado Plurinacional con sus cuatro órganos, sus funciones y su relación, y analizan un caso concreto (cómo se hace una ley, qué hace cada órgano ante un problema). Investigan las funciones de una institución del Estado cercana a su vida y presentan su análisis sobre el rol del Estado en la convivencia. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Estado y el poder político? ¿Cómo lo aprendí? ¿Por qué necesitamos un Estado y la división de poderes? ¿Cómo me afectan las decisiones del Estado? ¿Por qué importan instituciones sólidas? Valoramos las instituciones del Estado y la división de poderes como base de la convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las instituciones del Estado y la división de poderes como base de la convivencia democrática y el bien común.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el Estado, sus elementos y funciones, las formas de gobierno y la organización del poder público en el Estado Plurinacional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un esquema de los órganos del Estado Plurinacional y analiza el rol de una institución estatal en la convivencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Estado y el poder político',
    'Estudio del Estado y la organización del poder público con un esquema de los órganos del Estado Plurinacional.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La democracia y la participación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=2 AND titulo='La democracia y la participación ciudadana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Recordamos cómo se toman decisiones en el curso o la comunidad (elegir delegados, una asamblea) y lo comparamos con las elecciones nacionales. Los estudiantes conversan sobre qué hace fuerte o débil a una democracia. Recuperan la democracia intercultural de 1° y la profundizan, valorando la participación ciudadana. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la DEMOCRACIA: origen, principios y TIPOS (DIRECTA, REPRESENTATIVA, COMUNITARIA) y la DEMOCRACIA INTERCULTURAL de Bolivia. Estudiamos los PARTIDOS políticos, las ELECCIONES y el VOTO, el ÓRGANO ELECTORAL, el CONTROL SOCIAL y la participación, la cultura democrática y la resolución pacífica de conflictos, la TRANSPARENCIA y la lucha contra la corrupción y el rol de la JUVENTUD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes organizan un ejercicio democrático real en el aula o la escuela (una elección de representantes con sus reglas, o una asamblea para decidir sobre un tema común) aplicando los principios democráticos. Reflexionan sobre la importancia del voto y el control social, y elaboran propuestas para fortalecer la participación juvenil, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la democracia y la participación? ¿Cómo lo aprendí? ¿Por qué el voto y la participación son importantes? ¿Cómo se ejerce el control social? ¿Cómo puedo participar desde ahora? Valoramos la democracia y la participación ciudadana como ejercicio cotidiano de derechos y construcción del bien común. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la democracia y la participación ciudadana y asume una actitud de diálogo, control social y compromiso democrático.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la democracia, sus tipos, la democracia intercultural, las elecciones y los mecanismos de participación y control social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Organiza un ejercicio democrático aplicando sus principios y propone acciones para fortalecer la participación juvenil.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La democracia y la participación',
    'Estudio de la democracia y la participación ciudadana con un ejercicio democrático real en el aula o la escuela.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Cómo funciona la economía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=2 AND titulo='La economía y el desarrollo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Seguimos el recorrido de un producto desde que se produce hasta que lo consumimos, y conversamos sobre el presupuesto familiar (ingresos y gastos). Los estudiantes reconocen conceptos económicos en su vida diaria. Recuperan la economía plural y la geografía económica ya vistas y profundizan en cómo funciona la economía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ECONOMÍA: necesidades, recursos, PRODUCCIÓN, distribución y CONSUMO, los FACTORES y AGENTES económicos y los SISTEMAS económicos. Estudiamos la ECONOMÍA PLURAL de Bolivia (comunitaria, estatal, privada y social cooperativa), el MERCADO (oferta y demanda), el DESARROLLO y sus INDICADORES (PIB, IDH), el desarrollo sostenible y el Vivir Bien, y la economía familiar y el EMPRENDIMIENTO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un presupuesto familiar o escolar (ingresos, gastos, ahorro) y analizan los agentes y factores económicos de un emprendimiento de su comunidad. Comparan indicadores de desarrollo y proponen una idea de emprendimiento sostenible para su contexto, que presentan con criterios de economía responsable. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía y el desarrollo? ¿Cómo lo aprendí? ¿Cómo manejo un presupuesto con responsabilidad? ¿Qué significa el desarrollo más allá del dinero (IDH, Vivir Bien)? ¿Cómo sería una economía justa y sostenible? Valoramos una economía al servicio de las personas, solidaria, productiva y sostenible. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora una economía al servicio de las personas, solidaria y sostenible y asume el manejo responsable de los recursos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los conceptos económicos básicos, la economía plural de Bolivia, el mercado y los indicadores de desarrollo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un presupuesto, analiza los agentes económicos de un emprendimiento y propone una idea de emprendimiento sostenible.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo funciona la economía',
    'Estudio de la economía, la economía plural y el desarrollo con un presupuesto y una idea de emprendimiento sostenible.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Derechos humanos y ciudadanía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=2 AND titulo='Los derechos humanos y la ciudadanía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de situaciones reales: un derecho respetado (educación, salud) y uno vulnerado (discriminación, violencia). Los estudiantes identifican derechos en su vida diaria y casos de su comunidad. Recuperan los DDHH de 1° y los profundizan en sus generaciones, su protección y la ciudadanía global. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los DERECHOS HUMANOS: fundamento, características y GENERACIONES (civiles y políticos; económicos, sociales y culturales; de los pueblos y el ambiente). Estudiamos la DECLARACIÓN UNIVERSAL y los derechos en la CPE 2009, los derechos de las MUJERES, la NIÑEZ, los PUEBLOS INDÍGENAS y los grupos vulnerables, los MECANISMOS de protección (Defensoría del Pueblo) y la CIUDADANÍA (derechos, deberes y ciudadanía global). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un derecho humano y un caso de su vulneración o defensa, identifican a qué generación pertenece y qué mecanismos lo protegen, y elaboran una campaña por los derechos humanos (un mural, una carta de derechos del aula, una dramatización) que difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los derechos humanos y la ciudadanía? ¿Cómo lo aprendí? ¿Por qué los derechos humanos son de todas las personas? ¿Qué derechos veo vulnerados en mi entorno? ¿Cómo los defiendo y ejerzo mi ciudadanía? Valoramos los derechos humanos y la ciudadanía activa como base de una convivencia justa y una cultura de paz. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora y defiende los derechos humanos, ejerce una ciudadanía activa y promueve la cultura de paz y la no discriminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los derechos humanos, sus generaciones, su protección y la ciudadanía con sus derechos y deberes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un derecho humano y un caso de su vulneración o defensa y elabora una campaña por los derechos humanos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Derechos humanos y ciudadanía',
    'Estudio de los derechos humanos y la ciudadanía con la investigación de un caso y una campaña por los derechos humanos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '3°' AND c.trimestre = 2;

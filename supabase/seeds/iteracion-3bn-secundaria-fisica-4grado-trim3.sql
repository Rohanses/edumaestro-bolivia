-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bn — Secundaria · Física · 4° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: la FÍSICA MODERNA — la física cuántica, la física atómica
--   y nuclear, la relatividad, y la física moderna, el cosmos y la tecnología
--   del futuro.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','4°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la física cuántica, la física atómica y nuclear, la relatividad y la física moderna, a través de la investigación, para comprender las grandes ideas de la física del siglo XX y su impacto en la ciencia, la tecnología y la sociedad.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en cuántica, física nuclear, relatividad y tecnología. Verbo: Desarrollamos.'),
('Secundaria','Física','4°',3,1,
 'Investigamos las ideas de la física cuántica, la estructura del átomo y el núcleo, la radiactividad y la energía nuclear y la relatividad, mediante el análisis de modelos y aplicaciones, para relacionar la física moderna con la tecnología, la energía y los desafíos éticos de la ciencia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en análisis de modelos y aplicaciones y ética de la ciencia. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','4°',3,
 'Introducción a la física cuántica',
 'La crisis de la física clásica a inicios del siglo XX. La radiación del cuerpo negro y la idea de cuanto (Planck). El efecto fotoeléctrico y el fotón (Einstein). La dualidad onda-partícula de la luz y de la materia (De Broglie). El modelo atómico de Bohr y los niveles de energía. El principio de incertidumbre (noción). La física cuántica como base de la tecnología moderna (electrónica, láser, paneles solares). El cambio de paradigma en la física.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',3,
 'La física atómica y nuclear',
 'La estructura del átomo y el núcleo (protones y neutrones, fuerza nuclear). La radiactividad: los tipos de radiación (alfa, beta, gamma). La desintegración radiactiva y el período de semidesintegración (vida media). La fisión nuclear y la fusión nuclear. La energía nuclear: las centrales nucleares y sus ventajas y riesgos. Las aplicaciones de la radiactividad (medicina, datación, industria). Los riesgos de la radiación y la seguridad. La energía nuclear y la sociedad.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',3,
 'La teoría de la relatividad',
 'La física de Einstein. La teoría de la relatividad especial (nociones): la constancia de la velocidad de la luz y la relatividad del tiempo y el espacio. La dilatación del tiempo y la contracción de la longitud (ideas conceptuales). La equivalencia entre masa y energía (E = mc²) y sus consecuencias. Una mirada a la relatividad general y la gravedad como curvatura del espacio-tiempo (noción). El impacto de la relatividad en nuestra comprensión del universo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',3,
 'La física moderna, el cosmos y la tecnología',
 'La física moderna y su impacto en la tecnología: la electrónica, los semiconductores, las computadoras, los láseres, las telecomunicaciones y la energía. La astrofísica y la cosmología (nociones): el origen y la evolución del universo, las estrellas, los agujeros negros. Las fronteras de la física actual. La física, la ética y la responsabilidad social de la ciencia (la energía nuclear, las armas). La ciencia y la tecnología al servicio de la humanidad.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo cuántico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=3 AND titulo='Introducción a la física cuántica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Partimos de algo cotidiano: un panel solar genera electricidad con la luz, y los focos LED y los celulares funcionan gracias a fenómenos que la física clásica no podía explicar. Los estudiantes se sorprenden al saber que en el mundo de lo muy pequeño las reglas cambian. Recuperan la dualidad de la luz de 4° T2 y descubren la física cuántica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CRISIS de la física clásica y el nacimiento de la cuántica: la idea de CUANTO (PLANCK), el EFECTO FOTOELÉCTRICO y el FOTÓN (EINSTEIN), la DUALIDAD ONDA-PARTÍCULA de la luz y la materia (De Broglie), el modelo atómico de BOHR y los niveles de energía y el PRINCIPIO DE INCERTIDUMBRE. Reconocemos la física cuántica como base de la tecnología moderna (electrónica, láser, paneles solares). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes investigan una tecnología basada en la física cuántica (el panel solar, el LED, el láser, el transistor) y elaboran una explicación o infografía de cómo la cuántica la hace posible. Comparan las ideas de la física clásica con las cuánticas en un cuadro, y presentan sus trabajos comprendiendo el cambio de paradigma. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física cuántica? ¿Cómo lo aprendí? ¿Por qué en el mundo de lo muy pequeño las reglas son distintas? ¿Cómo cambió la cuántica nuestra visión de la naturaleza? ¿Qué tecnologías dependen de ella? Valoramos la física cuántica como una revolución del pensamiento y base de la tecnología que usamos cada día. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra apertura intelectual ante nuevas ideas y valora la física cuántica como revolución del pensamiento y base tecnológica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la idea de cuanto, el efecto fotoeléctrico, la dualidad onda-partícula, el modelo de Bohr y el cambio de paradigma cuántico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga una tecnología basada en la física cuántica y compara las ideas de la física clásica con las cuánticas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo cuántico',
    'Estudio de la introducción a la física cuántica con la investigación de una tecnología cuántica y la comparación con la física clásica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El átomo, el núcleo y la energía nuclear"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=3 AND titulo='La física atómica y nuclear';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hablamos de hechos conocidos: la energía del Sol, las centrales nucleares, las radiografías y radioterapias, los relojes atómicos. Los estudiantes se preguntan qué poder hay en el núcleo del átomo. Recuperan el átomo de Química y el modelo de Bohr y descubren la física atómica y nuclear y la enorme energía del núcleo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la estructura del ÁTOMO y el NÚCLEO (protones, neutrones, FUERZA NUCLEAR), la RADIACTIVIDAD y sus tipos (ALFA, BETA, GAMMA), la DESINTEGRACIÓN radiactiva y la VIDA MEDIA, la FISIÓN y la FUSIÓN nuclear, y la ENERGÍA NUCLEAR (centrales, ventajas y riesgos). Estudiamos las APLICACIONES (medicina, DATACIÓN, industria), los riesgos de la radiación y la seguridad, y la energía nuclear y la sociedad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes investigan una aplicación de la radiactividad (la radioterapia, la datación con carbono-14, la generación de energía) y elaboran una ficha explicando la física y los cuidados de seguridad. Organizan un debate sobre la energía nuclear (ventajas, riesgos, alternativas) defendiendo posturas con argumentos científicos y éticos, y presentan conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física atómica y nuclear? ¿Cómo lo aprendí? ¿De dónde sale la enorme energía del núcleo? ¿Cómo se usa la radiactividad para curar y para investigar? ¿Qué riesgos tiene y cómo se controla? Valoramos el poder de la física nuclear y la responsabilidad ética y la seguridad en su uso al servicio de la humanidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el poder de la física nuclear y asume la responsabilidad ética y la seguridad en el uso de la energía y la radiación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la estructura del núcleo, la radiactividad, la fisión y la fusión y la energía nuclear con sus aplicaciones y riesgos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga una aplicación de la radiactividad y argumenta en un debate sobre la energía nuclear con criterios científicos y éticos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El átomo, el núcleo y la energía nuclear',
    'Estudio de la física atómica y nuclear con la investigación de una aplicación de la radiactividad y un debate sobre la energía nuclear.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Einstein y la relatividad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=3 AND titulo='La teoría de la relatividad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Planteamos ideas asombrosas: el tiempo puede pasar más lento, la masa puede convertirse en energía, la gravedad curva el espacio. Los estudiantes reaccionan ante lo contraintuitivo y conocen que el GPS necesita la relatividad para funcionar. Recuperan la gravitación de 3° y la energía, y se acercan a la revolución de Einstein. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la RELATIVIDAD ESPECIAL (nociones): la constancia de la VELOCIDAD DE LA LUZ y la relatividad del TIEMPO y el ESPACIO, la DILATACIÓN del tiempo y la CONTRACCIÓN de la longitud, y la equivalencia entre MASA y ENERGÍA (E = mc²) y sus consecuencias. Damos una mirada a la RELATIVIDAD GENERAL y la gravedad como CURVATURA del espacio-tiempo, y al impacto de la relatividad en la comprensión del universo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes explican con sus palabras y con esquemas las ideas centrales de la relatividad (la dilatación del tiempo, E = mc²) y dan ejemplos de su comprobación o aplicación (el GPS, la energía del Sol y las estrellas, las partículas). Elaboran una infografía o exposición divulgativa sobre Einstein y la relatividad, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la relatividad? ¿Cómo lo aprendí? ¿Por qué el tiempo y el espacio no son absolutos? ¿Qué significa E = mc²? ¿Cómo cambió Einstein nuestra visión del universo? Valoramos la audacia del pensamiento científico capaz de transformar nuestra comprensión más profunda de la realidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la audacia del pensamiento científico y demuestra asombro y apertura ante las ideas que transforman la comprensión del mundo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las ideas centrales de la relatividad especial, la equivalencia masa-energía (E = mc²) y la noción de relatividad general.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Explica las ideas centrales de la relatividad con ejemplos y elabora una infografía o exposición divulgativa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Einstein y la relatividad',
    'Estudio de la teoría de la relatividad con una infografía o exposición divulgativa sobre Einstein y E = mc².',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La física, el cosmos y el futuro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=3 AND titulo='La física moderna, el cosmos y la tecnología';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos una lista de tecnologías que dependen de la física moderna (el celular, internet, las computadoras, los paneles solares, las imágenes médicas) y conversamos sobre los grandes misterios del universo (los agujeros negros, el origen del cosmos). Los estudiantes integran toda la física del año para mirar el presente y el futuro de la ciencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el impacto de la FÍSICA MODERNA en la TECNOLOGÍA (electrónica, SEMICONDUCTORES, computadoras, láseres, telecomunicaciones, energía). Damos una mirada a la ASTROFÍSICA y la COSMOLOGÍA (el origen y la evolución del universo, las estrellas, los AGUJEROS NEGROS) y a las fronteras de la física actual. Reflexionamos sobre la física, la ÉTICA y la responsabilidad social de la ciencia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'En grupos, los estudiantes investigan un tema de frontera de la física o de la tecnología moderna (la astrofísica, la electrónica, la energía, la inteligencia artificial) y elaboran una exposición sobre su importancia y sus implicaciones éticas y sociales. Reflexionan sobre cómo la física puede servir a la humanidad y al desarrollo de Bolivia, y presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física moderna, el cosmos y la tecnología? ¿Cómo lo aprendí? ¿Cómo transforma la física moderna nuestra vida? ¿Qué misterios del universo siguen abiertos? ¿Cómo debe usarse la ciencia con responsabilidad? Valoramos la física como aventura del conocimiento al servicio de la humanidad, con ética y responsabilidad, al cerrar el cuarto grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física como aventura del conocimiento al servicio de la humanidad y asume la responsabilidad ética y social de la ciencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el impacto de la física moderna en la tecnología, las nociones de astrofísica y cosmología y la ética de la ciencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga un tema de frontera de la física o la tecnología y expone su importancia e implicaciones éticas y sociales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La física, el cosmos y el futuro',
    'Estudio de la física moderna, el cosmos y la tecnología con una exposición sobre un tema de frontera y sus implicaciones éticas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '4°' AND c.trimestre = 3;

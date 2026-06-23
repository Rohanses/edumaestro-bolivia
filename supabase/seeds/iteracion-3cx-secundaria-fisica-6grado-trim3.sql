-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cx — Secundaria · Física · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de la Física de Secundaria: la FÍSICA MODERNA — la relatividad, la
--   física cuántica, la física atómica y nuclear y las aplicaciones y el universo.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','6°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la teoría de la relatividad, la física cuántica, la física atómica y nuclear y el universo, a través del análisis y la investigación, para comprender las fronteras de la física moderna y su impacto en la ciencia, la tecnología y la cosmovisión.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en relatividad, cuántica y física nuclear. Verbo: Desarrollamos.'),
('Secundaria','Física','6°',3,1,
 'Investigamos las ideas de la relatividad, la física cuántica, la estructura atómica y nuclear y el origen del universo, mediante el análisis de fenómenos y aplicaciones, para comprender la física moderna y valorar su papel en la ciencia y la tecnología al culminar la secundaria.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en la comprensión del universo y las aplicaciones. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','6°',3,
 'La teoría de la relatividad',
 'La crisis de la física clásica a inicios del siglo XX. La relatividad especial de Einstein: los postulados, la constancia de la velocidad de la luz. La relatividad del tiempo (dilatación) y del espacio (contracción). La equivalencia masa-energía (E = m·c²). La relatividad general y la gravedad como curvatura del espacio-tiempo (noción). Las evidencias y las aplicaciones (GPS). El cambio de paradigma que introdujo Einstein en la comprensión del espacio, el tiempo y la energía.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',3,
 'La física cuántica',
 'El nacimiento de la física cuántica. La radiación del cuerpo negro y la cuantización de Planck. El efecto fotoeléctrico (Einstein) y el fotón. La dualidad onda-partícula. El modelo atómico de Bohr y los niveles de energía. El principio de incertidumbre de Heisenberg (noción). La mecánica cuántica y la probabilidad. Las aplicaciones de la física cuántica (láser, semiconductores, electrónica). El carácter revolucionario y contraintuitivo del mundo cuántico.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',3,
 'La física atómica y nuclear',
 'La estructura del átomo y del núcleo. Las partículas subatómicas y el modelo estándar (noción). La radiactividad natural (alfa, beta, gamma) y su descubrimiento. La desintegración radiactiva y el período de semidesintegración. La fisión y la fusión nuclear. La energía nuclear: centrales, usos y riesgos. Las aplicaciones de la radiactividad (medicina, datación, industria). Los efectos biológicos de la radiación y la protección radiológica. El uso responsable de la energía nuclear.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',3,
 'La física, el universo y la tecnología',
 'La cosmología moderna. El origen del universo: la teoría del Big Bang y sus evidencias. La estructura y la evolución del universo (galaxias, estrellas, agujeros negros). El ciclo de vida de las estrellas y el origen de los elementos. La frontera de la física actual (materia oscura, energía oscura, nociones). La relación entre la física moderna y la tecnología (electrónica, energía, comunicaciones, medicina). El diálogo entre la ciencia y las cosmovisiones. El proyecto de investigación sobre un tema de física moderna.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Espacio, tiempo y energía: la relatividad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=3 AND titulo='La teoría de la relatividad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Nos planteamos preguntas que rompen el sentido común: ¿el tiempo pasa igual para todos?, ¿la masa puede convertirse en energía? Los estudiantes se asombran ante las ideas de Einstein. Recuperan el movimiento relativo y la energía de 5° y dan el salto a la física moderna con la relatividad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CRISIS de la física clásica, la RELATIVIDAD ESPECIAL de EINSTEIN (POSTULADOS, constancia de la VELOCIDAD DE LA LUZ), la relatividad del TIEMPO (DILATACIÓN) y del ESPACIO (CONTRACCIÓN), la equivalencia MASA-ENERGÍA (E = m·c²), la RELATIVIDAD GENERAL y la gravedad como CURVATURA del ESPACIO-TIEMPO y las evidencias y aplicaciones (GPS). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas sencillos de equivalencia masa-energía (E = m·c²) y analizan un caso donde la relatividad es necesaria (el GPS, el Sol). Elaboran una explicación divulgativa de una idea de la relatividad (la dilatación del tiempo, E = m·c²) con un ejemplo, y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la relatividad? ¿Cómo lo aprendí? ¿Por qué el tiempo y el espacio son relativos? ¿Qué significa E = m·c²? ¿Cómo cambió Einstein nuestra visión del universo? Valoramos la teoría de la relatividad como una revolución del pensamiento que transformó nuestra comprensión del espacio, el tiempo y la energía. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra asombro y mente abierta y valora la relatividad como revolución que transformó la comprensión del universo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende los postulados de la relatividad, la dilatación del tiempo, la equivalencia masa-energía y la relatividad general.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de E = m·c², analiza un caso donde la relatividad es necesaria y explica una idea relativista de forma divulgativa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Espacio, tiempo y energía: la relatividad',
    'Estudio de la teoría de la relatividad con problemas de E = m·c² y una explicación divulgativa de una idea relativista.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El mundo cuántico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=3 AND titulo='La física cuántica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Analizamos cómo una celda solar genera electricidad con la luz y cómo los átomos emiten colores característicos. Los estudiantes ven que el mundo microscópico no sigue las reglas clásicas. Recuperan el átomo de 4° y la luz de T2 y entran en la física cuántica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el nacimiento de la FÍSICA CUÁNTICA, la radiación del CUERPO NEGRO y la CUANTIZACIÓN de PLANCK, el EFECTO FOTOELÉCTRICO (Einstein) y el FOTÓN, la DUALIDAD ONDA-PARTÍCULA, el modelo de BOHR y los NIVELES DE ENERGÍA, el principio de INCERTIDUMBRE de HEISENBERG, la mecánica cuántica y la PROBABILIDAD y las aplicaciones (LÁSER, SEMICONDUCTORES, electrónica). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes explican el efecto fotoeléctrico y los espectros atómicos con la cuantización de la energía, y resuelven problemas sencillos (energía del fotón E = h·f). Investigan una aplicación de la física cuántica (el láser, los semiconductores, los paneles solares) y explican su base cuántica, presentándola. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física cuántica? ¿Cómo lo aprendí? ¿Qué significa que la energía esté cuantizada? ¿Qué es la dualidad onda-partícula? ¿Por qué el mundo cuántico es probabilístico? Valoramos la física cuántica por revelar un mundo microscópico contraintuitivo y por sustentar gran parte de la tecnología actual. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra mente abierta y valora la física cuántica por revelar el mundo microscópico y sustentar la tecnología actual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la cuantización, el efecto fotoeléctrico, la dualidad onda-partícula, el modelo de Bohr y la incertidumbre.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Explica el efecto fotoeléctrico y los espectros con la cuantización e investiga una aplicación de la física cuántica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo cuántico',
    'Estudio de la física cuántica con la explicación del efecto fotoeléctrico y la investigación de una aplicación cuántica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Átomos y núcleos: la física nuclear"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=3 AND titulo='La física atómica y nuclear';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hablamos de cómo el Sol produce su energía, cómo funciona una central nuclear y cómo la radiactividad sirve en medicina y para datar fósiles. Los estudiantes ven el poder del núcleo. Recuperan el átomo de 4° y descubren la física nuclear, la radiactividad, la fisión y la fusión. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la ESTRUCTURA del ÁTOMO y del NÚCLEO, las PARTÍCULAS subatómicas y el MODELO ESTÁNDAR, la RADIACTIVIDAD (ALFA, BETA, GAMMA), la DESINTEGRACIÓN y el PERÍODO DE SEMIDESINTEGRACIÓN, la FISIÓN y la FUSIÓN nuclear, la ENERGÍA NUCLEAR (centrales, usos, riesgos), las APLICACIONES (medicina, DATACIÓN) y los EFECTOS BIOLÓGICOS y la PROTECCIÓN RADIOLÓGICA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de desintegración radiactiva (período de semidesintegración) y comparan la fisión y la fusión. Investigan una aplicación de la física nuclear (medicina nuclear, datación por carbono-14, energía nuclear) ponderando beneficios y riesgos, y presentan un análisis sobre su uso responsable. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física atómica y nuclear? ¿Cómo lo aprendí? ¿Qué es la radiactividad? ¿En qué se diferencian la fisión y la fusión? ¿Qué usos y riesgos tiene la energía nuclear? Valoramos la física nuclear por su enorme potencial para la energía y la medicina, con responsabilidad ética ante sus riesgos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física nuclear por su potencial para la energía y la medicina con responsabilidad ética ante sus riesgos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la estructura nuclear, la radiactividad, la desintegración, la fisión y la fusión y la energía nuclear.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de desintegración radiactiva e investiga una aplicación nuclear ponderando beneficios y riesgos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Átomos y núcleos: la física nuclear',
    'Estudio de la física atómica y nuclear con problemas de desintegración y la investigación de una aplicación nuclear responsable.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La física y el universo: proyecto final"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=3 AND titulo='La física, el universo y la tecnología';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Miramos el cielo nocturno y nos preguntamos cómo nació el universo, de qué están hechas las estrellas y nosotros. Los estudiantes conectan la física con las grandes preguntas. Integran la relatividad, la cuántica y la física nuclear para comprender el cosmos en un proyecto final. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la COSMOLOGÍA moderna, el ORIGEN del universo (BIG BANG y evidencias), la ESTRUCTURA y EVOLUCIÓN del universo (GALAXIAS, ESTRELLAS, AGUJEROS NEGROS), el CICLO DE VIDA de las estrellas y el ORIGEN DE LOS ELEMENTOS, las FRONTERAS de la física (MATERIA OSCURA, ENERGÍA OSCURA), la relación física-TECNOLOGÍA y el DIÁLOGO entre la ciencia y las COSMOVISIONES. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Como proyecto final integrador, los estudiantes investigan un tema de física moderna (el Big Bang, las estrellas, los agujeros negros, una tecnología derivada) y elaboran una producción divulgativa (exposición, video, póster) que conecta la física con el universo y la tecnología. La presentan dialogando con las cosmovisiones, como cierre del área. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física y el universo? ¿Cómo lo aprendí? ¿Cómo explica la física el origen del universo y los elementos? ¿Qué fronteras le quedan a la física? ¿Cómo dialogan la ciencia y las cosmovisiones? Valoramos la física como una de las grandes aventuras del pensamiento humano para comprender el universo al culminar la secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física como gran aventura del pensamiento humano para comprender el universo y dialoga con las cosmovisiones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la cosmología, el Big Bang, la evolución del universo, el origen de los elementos y las fronteras de la física.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Desarrolla un proyecto de investigación divulgativo sobre un tema de física moderna que conecta la física, el universo y la tecnología.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La física y el universo: proyecto final',
    'Proyecto de investigación divulgativo sobre un tema de física moderna que conecta la física, el universo y la tecnología.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '6°' AND c.trimestre = 3;

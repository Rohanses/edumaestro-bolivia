-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3p — Secundaria · Ciencias Sociales · 1° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: las ciencias sociales y el tiempo histórico, el origen
--   de la humanidad, las primeras civilizaciones del mundo y las culturas de
--   Abya Yala (América precolombina).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',1,1,
 'Desarrollamos la conciencia histórica y social mediante el estudio de las ciencias sociales, el origen de la humanidad, las primeras civilizaciones y las culturas de Abya Yala, a través de la investigación y el análisis de fuentes, para fortalecer la identidad y el pensamiento crítico.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en tiempo histórico, primeras civilizaciones y Abya Yala. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','1°',1,1,
 'Analizamos los procesos históricos del origen de la humanidad, las primeras civilizaciones del mundo y las culturas precolombinas de América, valorando la diversidad cultural y los saberes ancestrales, para construir una identidad crítica y descolonizadora.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en análisis histórico e identidad descolonizadora. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',1,
 'Las ciencias sociales y el tiempo histórico',
 'Las ciencias sociales: qué estudian (historia, geografía, economía, sociología, antropología). La historia y el tiempo histórico. Las fuentes históricas (escritas, orales, materiales). La línea de tiempo, la cronología y la periodización. Las edades de la historia. La importancia de conocer el pasado para comprender el presente. La interpretación crítica de la historia.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','1°',1,
 'El origen de la humanidad y las primeras sociedades',
 'El origen del ser humano y el proceso de hominización. El Paleolítico: los cazadores-recolectores, el nomadismo, el dominio del fuego y las herramientas. La revolución del Neolítico: la agricultura, la ganadería, el sedentarismo y las primeras aldeas. La división del trabajo y la organización social. El poblamiento de América.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','1°',1,
 'Las primeras civilizaciones del mundo',
 'Las primeras civilizaciones de la Antigüedad: Mesopotamia, Egipto, India y China; Grecia y Roma. Las características de una civilización: ciudades, escritura, organización política, religión, tecnología. Los aportes a la humanidad (la escritura, las leyes, las matemáticas, la arquitectura). La esclavitud y las desigualdades en el mundo antiguo.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','1°',1,
 'Las culturas de Abya Yala (América precolombina)',
 'Abya Yala: el nombre originario de América. El poblamiento y las grandes culturas precolombinas: en Mesoamérica los mayas y aztecas; en los Andes Tiwanaku y el Tawantinsuyu (incas), del que formó parte el actual territorio boliviano. La cosmovisión andina, la organización (ayllu, ayni, mita), la agricultura y la tecnología. Los pueblos de tierras bajas. El legado vivo.',
 6, 6, 'Educación descolonizadora', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Detectives del tiempo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='Las ciencias sociales y el tiempo histórico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Llevamos al aula distintas "fuentes" (una foto antigua, un objeto viejo, un relato de un abuelo, un documento). Los estudiantes analizan qué nos dice cada una sobre el pasado. Conversamos: ¿cómo sabemos lo que pasó antes? ¿qué estudian las ciencias sociales? Recogemos sus ideas sobre el tiempo y la historia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos las CIENCIAS SOCIALES (historia, geografía, economía, sociología, antropología) y el TIEMPO HISTÓRICO. Conocemos las FUENTES históricas (escritas, orales, materiales), la LÍNEA DE TIEMPO, la cronología y la PERIODIZACIÓN (las edades de la historia). Reflexionamos sobre la importancia de conocer el pasado y la interpretación CRÍTICA de la historia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes clasifican distintas fuentes históricas y elaboran una línea de tiempo de las edades de la historia con sus hitos. Cada estudiante construye una "línea de tiempo personal o familiar" usando fuentes (fotos, testimonios). En grupos analizan una fuente y deducen información del pasado, presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ciencias sociales y el tiempo histórico? ¿Cómo lo aprendí? ¿Por qué es importante usar fuentes para conocer el pasado? ¿Cómo nos ayuda la historia a entender el presente? Valoramos la historia como herramienta para comprender quiénes somos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la historia y las fuentes para comprender el presente y demuestra una actitud crítica e investigadora.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende qué estudian las ciencias sociales, el tiempo histórico, las fuentes y la periodización de la historia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Clasifica fuentes históricas y elabora líneas de tiempo, deduciendo información del pasado a partir de las fuentes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Detectives del tiempo',
    'Estudio de las ciencias sociales y el tiempo histórico con el análisis de fuentes y la elaboración de líneas de tiempo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "De la caverna a la aldea"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='El origen de la humanidad y las primeras sociedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos imágenes de herramientas de piedra, pinturas rupestres y la evolución humana. Los estudiantes imaginan cómo vivían los primeros seres humanos: qué comían, dónde dormían, cómo se protegían. Conversamos sobre el gran cambio que significó aprender a cultivar. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos el ORIGEN del ser humano y la HOMINIZACIÓN. Conocemos el PALEOLÍTICO (cazadores-recolectores, nomadismo, el fuego, las herramientas) y la REVOLUCIÓN DEL NEOLÍTICO (agricultura, ganadería, sedentarismo, primeras aldeas). Comprendemos la división del trabajo y la organización social, y el POBLAMIENTO DE AMÉRICA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un cuadro comparativo entre el Paleolítico y el Neolítico (vida, alimentación, organización). En grupos representan o ilustran cómo la agricultura cambió la vida humana. Investigan cómo se pobló América y elaboran un mapa o esquema del proceso. Presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el origen de la humanidad? ¿Cómo lo aprendí? ¿Por qué la agricultura cambió tanto la vida humana? ¿Qué herencias de esas primeras sociedades conservamos? Valoramos el largo camino de la humanidad y los saberes ancestrales sobre la tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el proceso de desarrollo de la humanidad y los saberes ancestrales sobre la tierra y la organización social.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el origen del ser humano, el Paleolítico, la revolución neolítica y el poblamiento de América.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara el Paleolítico y el Neolítico y representa el cambio de la agricultura y el poblamiento de América.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'De la caverna a la aldea',
    'Estudio del origen de la humanidad y la revolución neolítica con cuadros comparativos y el poblamiento de América.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las cunas de la civilización"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='Las primeras civilizaciones del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de las pirámides de Egipto, la escritura cuneiforme, el Coliseo romano y la Gran Muralla. Los estudiantes conversan sobre qué tienen en común estas culturas y qué aportes nuestros provienen de ellas (la escritura, las leyes, los números). Ubican estas civilizaciones en un mapa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos las primeras CIVILIZACIONES de la Antigüedad (Mesopotamia, Egipto, India, China, Grecia y Roma) y las CARACTERÍSTICAS de una civilización (ciudades, escritura, organización política, religión, tecnología). Reconocemos sus APORTES a la humanidad (escritura, leyes, matemáticas, arquitectura) y reflexionamos críticamente sobre la esclavitud y las desigualdades del mundo antiguo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una civilización antigua y elaboran una ficha-cartel con su ubicación, organización, religión, tecnología y aportes. Construimos una línea de tiempo y un mapa de las civilizaciones antiguas. Cada grupo presenta su civilización e identifica un aporte que aún usamos hoy. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las primeras civilizaciones? ¿Cómo lo aprendí? ¿Qué aportes de ellas usamos hoy? ¿Por qué es importante mirar críticamente también sus desigualdades? Valoramos la herencia cultural de la humanidad con sentido crítico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora los aportes de las civilizaciones antiguas y analiza con sentido crítico sus desigualdades.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las características de las primeras civilizaciones del mundo y sus aportes a la humanidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una civilización antigua y la presenta ubicándola en el tiempo y el espacio e identificando sus aportes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las cunas de la civilización',
    'Investigación de las primeras civilizaciones del mundo y sus aportes con líneas de tiempo y un mapa histórico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Abya Yala: raíces de nuestra América"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='Las culturas de Abya Yala (América precolombina)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de Tiwanaku, Machu Picchu, las pirámides mayas y aztecas. Los estudiantes reconocen lo que saben y conversan sobre el nombre "Abya Yala". Recuperan lo aprendido en primaria sobre Tiwanaku y el Tawantinsuyu y comparten saberes de sus familias sobre la cultura andina. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos ABYA YALA (nombre originario de América) y las grandes CULTURAS PRECOLOMBINAS: en Mesoamérica los MAYAS y AZTECAS; en los Andes TIWANAKU y el TAWANTINSUYU (incas), del que formó parte el actual territorio boliviano. Conocemos la COSMOVISIÓN andina, la organización (AYLLU, AYNI, MITA), la agricultura y la tecnología, y los pueblos de tierras bajas, valorando el legado vivo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una cultura de Abya Yala (Tiwanaku, Tawantinsuyu, mayas, aztecas) y elaboran un informe con su organización, cosmovisión, aportes y tecnología. Comparan la organización comunitaria andina (ayllu, ayni) con formas actuales. Cada grupo presenta el legado vivo de esa cultura en la Bolivia de hoy. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las culturas de Abya Yala? ¿Cómo lo aprendí? ¿Qué saberes ancestrales (ayni, cosmovisión, agricultura) siguen vivos hoy? ¿Por qué es importante valorar nuestras raíces originarias? Valoramos con orgullo la herencia de los pueblos de Abya Yala como base de nuestra identidad plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora con orgullo la herencia de los pueblos de Abya Yala y los saberes ancestrales como base de la identidad plurinacional.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las culturas precolombinas de Abya Yala, su cosmovisión, organización (ayllu, ayni, mita) y aportes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una cultura de Abya Yala y presenta su organización, cosmovisión y legado vivo en la actualidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Abya Yala: raíces de nuestra América',
    'Investigación de las culturas precolombinas de Abya Yala, su cosmovisión y organización y su legado vivo en Bolivia.',
    'cultural', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '1°' AND c.trimestre = 1;

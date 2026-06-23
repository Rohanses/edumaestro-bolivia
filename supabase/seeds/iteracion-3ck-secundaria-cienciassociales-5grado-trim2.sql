-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ck — Secundaria · Ciencias Sociales · 5° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 (sociología) → la ANTROPOLOGÍA y la CULTURA:
--   la antropología y la cultura, la diversidad y los pueblos de Bolivia,
--   la identidad y la interculturalidad y la descolonización.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',2,1,
 'Desarrollamos la conciencia intercultural y descolonizadora mediante el estudio de la antropología y la cultura, la diversidad y los pueblos de Bolivia, la identidad y la interculturalidad, a través de la investigación, para valorar la plurinacionalidad y fortalecer el diálogo de saberes.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante A: énfasis en antropología, diversidad cultural e interculturalidad. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','5°',2,1,
 'Analizamos la cultura, la diversidad y los pueblos indígena originario campesinos de Bolivia, la identidad, la interculturalidad y la descolonización con las herramientas de la antropología, valorando la plurinacionalidad, para asumir el respeto y el diálogo entre culturas.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en antropología y descolonización. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',2,
 'La antropología y la cultura',
 'La antropología como ciencia del ser humano y la cultura. Las ramas de la antropología (física, cultural, social, lingüística, arqueológica). El concepto de cultura: elementos materiales y simbólicos. La diversidad cultural y el relativismo cultural frente al etnocentrismo. Los métodos de la antropología (la etnografía, el trabajo de campo). La cultura como construcción y herencia. La aplicación de la antropología a la comprensión de la diversidad de Bolivia.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','5°',2,
 'La diversidad cultural y los pueblos de Bolivia',
 'Bolivia como Estado Plurinacional: las 36 naciones y pueblos indígena originario campesinos. La diversidad de lenguas, cosmovisiones, organización social y formas de vida. Los pueblos de tierras altas y de tierras bajas. El patrimonio cultural material e inmaterial. Los saberes y conocimientos de los pueblos. La cosmovisión andino-amazónica y el ayllu. El reconocimiento constitucional de la plurinacionalidad y el respeto a la diversidad.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','5°',2,
 'La identidad y la interculturalidad',
 'La identidad cultural: personal, colectiva y nacional. La construcción de la identidad y su carácter dinámico. La pertenencia y la diversidad de identidades en Bolivia. La interculturalidad como diálogo y convivencia entre culturas en condiciones de igualdad. La diferencia entre multiculturalidad e interculturalidad. Los prejuicios, los estereotipos y la discriminación cultural. La construcción de una identidad plurinacional y de una sociedad intercultural.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','5°',2,
 'La descolonización y el diálogo de saberes',
 'La colonialidad: del colonialismo histórico a la colonialidad del poder, del saber y del ser. La descolonización como proceso de liberación cultural, epistémica y social. La crítica al eurocentrismo. La recuperación y revalorización de los saberes y conocimientos de los pueblos. El diálogo de saberes entre el conocimiento occidental y los conocimientos ancestrales. La descolonización en la educación y la sociedad boliviana. El horizonte del Vivir Bien y la sociedad plurinacional.',
 6, 6, 'Educación descolonizadora', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El ser humano y la cultura: antropología"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La antropología y la cultura';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Comparamos costumbres, comidas, fiestas y formas de saludar de distintas culturas y nos preguntamos por qué juzgamos lo distinto. Los estudiantes reflexionan sobre el etnocentrismo. Recuperan las culturas y la diversidad de 3°-4° y profundizan en la antropología y el concepto de cultura. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ANTROPOLOGÍA como ciencia del ser humano y la CULTURA, sus RAMAS (física, cultural, social, lingüística, arqueológica), el concepto de CULTURA (elementos materiales y simbólicos), la DIVERSIDAD cultural y el RELATIVISMO frente al ETNOCENTRISMO, los métodos (la ETNOGRAFÍA, el trabajo de campo) y la cultura como construcción y herencia, aplicados a Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes realizan una pequeña etnografía de un aspecto cultural de su comunidad (una fiesta, un oficio, una costumbre, un saber): observan, entrevistan y describen con mirada antropológica, sin juzgar. Elaboran un informe etnográfico que valora la cultura estudiada y lo presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la antropología y la cultura? ¿Cómo lo aprendí? ¿Qué es el etnocentrismo y por qué debo superarlo? ¿Por qué toda cultura tiene valor? ¿Cómo me ayuda la etnografía a comprender al otro? Valoramos la antropología para comprender y respetar la diversidad cultural de la humanidad y de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Supera el etnocentrismo y valora la antropología para comprender y respetar la diversidad cultural de la humanidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la antropología, sus ramas, el concepto de cultura, el relativismo cultural y la etnografía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Realiza una etnografía de un aspecto cultural de su comunidad con observación y entrevistas, sin juzgar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El ser humano y la cultura: antropología',
    'Estudio de la antropología y la cultura con una etnografía de un aspecto cultural de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Bolivia plurinacional: pueblos y diversidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La diversidad cultural y los pueblos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Ubicamos en el mapa las naciones y pueblos de Bolivia, sus lenguas y formas de vida, de las tierras altas a las bajas. Los estudiantes reconocen la enorme diversidad del país. Recuperan la plurinacionalidad de 4° y la profundizan con las 36 naciones, sus cosmovisiones y su patrimonio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos a BOLIVIA como Estado PLURINACIONAL: las 36 NACIONES y PUEBLOS indígena originario campesinos, la diversidad de LENGUAS, COSMOVISIONES y organización social, los pueblos de TIERRAS ALTAS y BAJAS, el PATRIMONIO cultural material e inmaterial, los SABERES de los pueblos, la cosmovisión ANDINO-AMAZÓNICA y el AYLLU, y el reconocimiento constitucional de la diversidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una nación o pueblo de Bolivia (su territorio, lengua, cosmovisión, organización, saberes y desafíos actuales) y elaboran un perfil cultural respetuoso. Construyen un mapa cultural colectivo de la diversidad de Bolivia y lo presentan valorando el aporte de cada pueblo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los pueblos y la diversidad de Bolivia? ¿Cómo lo aprendí? ¿Qué significa ser un Estado Plurinacional? ¿Qué aporta cada pueblo? ¿Cómo se relaciona el ayllu con el Vivir Bien? Valoramos la plurinacionalidad y la diversidad cultural de Bolivia como una riqueza y un patrimonio que debemos conocer y proteger. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la plurinacionalidad y la diversidad cultural de Bolivia como una riqueza y un patrimonio que debe proteger.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el Estado Plurinacional, las naciones y pueblos de Bolivia, sus cosmovisiones, el ayllu y el patrimonio cultural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una nación o pueblo de Bolivia y construye un mapa cultural colectivo de la diversidad del país.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia plurinacional: pueblos y diversidad',
    'Estudio de la diversidad cultural y los pueblos de Bolivia con un perfil cultural y un mapa cultural colectivo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Identidad e interculturalidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La identidad y la interculturalidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Reflexionamos sobre quiénes somos: nuestras raíces, lenguas, costumbres e identidades múltiples. Los estudiantes comparten su identidad y notan los prejuicios y estereotipos que existen. Recuperan la identidad y la interculturalidad de 4° y las profundizan como diálogo entre culturas en igualdad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la IDENTIDAD cultural (personal, colectiva, nacional), su CONSTRUCCIÓN y carácter DINÁMICO, la diversidad de identidades en Bolivia, la INTERCULTURALIDAD como DIÁLOGO y convivencia en IGUALDAD, la diferencia entre MULTICULTURALIDAD e INTERCULTURALIDAD, los PREJUICIOS, ESTEREOTIPOS y la DISCRIMINACIÓN, y la construcción de una identidad plurinacional y una sociedad intercultural. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un autorretrato de su identidad cultural (raíces, lenguas, pertenencias) e identifican prejuicios y estereotipos presentes en su entorno y los medios. Diseñan una acción o campaña de promoción de la interculturalidad y de combate a la discriminación en la escuela, que ejecutan y presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la identidad y la interculturalidad? ¿Cómo lo aprendí? ¿Por qué la identidad es dinámica y múltiple? ¿En qué se diferencian multiculturalidad e interculturalidad? ¿Cómo combato los prejuicios? Valoramos nuestra identidad y la interculturalidad como diálogo en igualdad y rechazamos toda forma de discriminación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora su identidad y la interculturalidad como diálogo en igualdad y rechaza toda forma de discriminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la identidad cultural, la interculturalidad, la diferencia con la multiculturalidad y los prejuicios y estereotipos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un autorretrato de su identidad y diseña una campaña de interculturalidad y combate a la discriminación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Identidad e interculturalidad',
    'Estudio de la identidad y la interculturalidad con un autorretrato cultural y una campaña contra la discriminación.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Descolonización y diálogo de saberes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La descolonización y el diálogo de saberes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Reflexionamos sobre por qué durante siglos se consideró "superior" lo europeo y "inferior" lo indígena, y cómo eso sigue presente. Los estudiantes reconocen la colonialidad. Recuperan la colonización y la descolonización de 4° y las profundizan como colonialidad del poder, del saber y del ser y diálogo de saberes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la COLONIALIDAD (del colonialismo histórico a la colonialidad del PODER, del SABER y del SER), la DESCOLONIZACIÓN como liberación cultural, epistémica y social, la crítica al EUROCENTRISMO, la RECUPERACIÓN de los saberes de los pueblos, el DIÁLOGO DE SABERES entre el conocimiento occidental y los ancestrales, la descolonización en la EDUCACIÓN y el horizonte del VIVIR BIEN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes identifican expresiones de colonialidad en la vida cotidiana, los medios y el conocimiento, y recuperan un saber o conocimiento ancestral de su comunidad poniéndolo en diálogo con el conocimiento científico. Elaboran una propuesta de descolonización y diálogo de saberes para su contexto, que presentan con argumentos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la descolonización y el diálogo de saberes? ¿Cómo lo aprendí? ¿Qué es la colonialidad del saber y del ser? ¿Por qué revalorizar los saberes de los pueblos? ¿Cómo dialogan los conocimientos? Valoramos la descolonización y el diálogo de saberes como base de una sociedad plurinacional, justa y orientada al Vivir Bien. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la descolonización y el diálogo de saberes como base de una sociedad plurinacional, justa y orientada al Vivir Bien.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la colonialidad del poder, el saber y el ser, la descolonización, el eurocentrismo y el diálogo de saberes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Identifica expresiones de colonialidad y recupera un saber ancestral en diálogo con el conocimiento científico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Descolonización y diálogo de saberes',
    'Estudio de la descolonización y el diálogo de saberes con la recuperación de un saber ancestral en diálogo con la ciencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '5°' AND c.trimestre = 2;

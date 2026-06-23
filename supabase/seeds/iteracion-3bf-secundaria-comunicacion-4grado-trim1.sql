-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bf — Secundaria · Comunicación y Lenguajes · 4° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec → la lingüística y los niveles de la lengua, la
--   literatura universal antigua y medieval, el discurso y la pragmática, y
--   los textos discontinuos y multimodales.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la lingüística, la literatura universal antigua y medieval, el discurso y la pragmática y los textos multimodales, para fortalecer el pensamiento crítico, la expresión y la apreciación de la cultura literaria universal.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en lingüística, literatura universal y discurso. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','4°',1,1,
 'Analizamos la estructura de la lengua y el discurso, la literatura universal clásica y medieval y los textos multimodales, valorando la lengua como sistema y la literatura como patrimonio de la humanidad, para comunicarnos con criterio crítico e intercultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis lingüístico y literario. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',1,
 'La lingüística y los niveles de la lengua',
 'La lingüística como ciencia del lenguaje. El lenguaje, la lengua y el habla. Los niveles de análisis de la lengua: fonético-fonológico (sonidos), morfológico (palabras y su formación), sintáctico (oración), léxico-semántico (significado) y pragmático (uso). La formación de palabras (derivación, composición). El signo lingüístico y el sistema de la lengua. La lengua como construcción social y en evolución.',
 1, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','4°',1,
 'Los orígenes de la literatura universal',
 'La literatura universal y sus grandes épocas. La literatura de la Antigüedad: la mitología, la épica (la Ilíada, la Odisea, el Mahabharata, el Popol Vuh) y la tragedia clásica. La literatura medieval (los cantares de gesta, la poesía trovadoresca, la Divina Comedia). Los temas universales (el viaje, el héroe, el amor, la muerte). La lectura y el comentario de fragmentos representativos. El valor de los clásicos.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',1,
 'El discurso y la pragmática',
 'El discurso como uso del lenguaje en contexto. La pragmática: la enunciación, el emisor, el receptor y la situación. Los actos de habla (afirmar, preguntar, ordenar, prometer). La intención comunicativa y el significado según el contexto. La cortesía y la ironía. El sobreentendido, la presuposición y la inferencia. La coherencia y la cohesión del discurso. El análisis pragmático de textos de la vida cotidiana.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','4°',1,
 'Los textos discontinuos y multimodales',
 'Los textos discontinuos: tablas, gráficos, esquemas, mapas, infografías, formularios. Los textos multimodales que combinan palabra, imagen y diseño. La lectura e interpretación de la información presentada de forma no lineal. La relación entre el texto verbal y el visual. La producción de textos multimodales (una infografía, un afiche) para comunicar información con claridad. La alfabetización visual y de datos.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La ciencia del lenguaje"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='La lingüística y los niveles de la lengua';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Tomamos una sola frase y la "desarmamos": sus sonidos, sus palabras y cómo se forman, su estructura, su significado y su uso según quién la diga. Los estudiantes descubren que la lengua se puede estudiar en varios niveles. Recuperan la semiótica de 3° y se acercan a la lingüística como la ciencia que estudia el lenguaje. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LINGÜÍSTICA como ciencia del lenguaje y la distinción LENGUAJE-LENGUA-HABLA. Estudiamos los NIVELES de análisis: FONÉTICO-FONOLÓGICO (sonidos), MORFOLÓGICO (palabras y su formación: derivación y composición), SINTÁCTICO (oración), LÉXICO-SEMÁNTICO (significado) y PRAGMÁTICO (uso). Reflexionamos sobre el SIGNO LINGÜÍSTICO, el sistema de la lengua y su evolución como construcción social. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan palabras y oraciones en los distintos niveles (forman palabras por derivación y composición, identifican estructuras, exploran significados). Investigan cómo cambia la lengua (palabras nuevas, préstamos, regionalismos) y elaboran un breve estudio o glosario sobre un fenómeno lingüístico de su entorno, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la lingüística y los niveles de la lengua? ¿Cómo lo aprendí? ¿Por qué el lenguaje se puede estudiar científicamente? ¿Qué nivel me resultó más interesante? ¿Cómo cambia y vive la lengua? Valoramos la lengua como un sistema complejo y vivo y la lingüística como herramienta para comprenderlo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la lengua como un sistema complejo y vivo y demuestra interés y rigor en el estudio científico del lenguaje.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la lingüística, la distinción lengua-habla y los niveles de análisis de la lengua (fonológico, morfológico, sintáctico, semántico, pragmático).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza palabras y oraciones en los distintos niveles e investiga un fenómeno lingüístico de su entorno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La ciencia del lenguaje',
    'Estudio de la lingüística y los niveles de la lengua con el análisis lingüístico y un estudio de un fenómeno del entorno.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los orígenes de la literatura universal"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='Los orígenes de la literatura universal';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un mito o un fragmento de una gran epopeya (la Odisea, el Popol Vuh) y conversamos sobre por qué estas historias se cuentan desde hace miles de años. Los estudiantes reconocen temas que siguen vigentes (el viaje, el héroe, la lucha). Recuperan las corrientes literarias de 3° y se remontan a los orígenes de la literatura universal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA UNIVERSAL y sus grandes épocas. La ANTIGÜEDAD: la MITOLOGÍA, la ÉPICA (la Ilíada, la Odisea, el Mahabharata, el POPOL VUH) y la TRAGEDIA clásica. La literatura MEDIEVAL (cantares de gesta, poesía trovadoresca, la Divina Comedia). Identificamos los TEMAS UNIVERSALES (el viaje, el héroe, el amor, la muerte) y leemos y comentamos fragmentos representativos, valorando los clásicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen y analizan un fragmento de una obra clásica (origen, contexto, tema universal, personajes) y lo comparan con un relato de la tradición de los pueblos de Bolivia que comparta un tema similar. Elaboran un comentario o una exposición sobre la vigencia de los clásicos y la universalidad de ciertos temas, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los orígenes de la literatura universal? ¿Cómo lo aprendí? ¿Por qué historias tan antiguas nos siguen hablando hoy? ¿Qué temas universales reconozco también en nuestra cultura? ¿Por qué leer a los clásicos? Valoramos la literatura universal como patrimonio de la humanidad y puente entre las culturas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura universal como patrimonio de la humanidad y puente entre culturas y aprecia los clásicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los orígenes de la literatura universal (mitología, épica, tragedia y literatura medieval) y sus temas universales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un fragmento de una obra clásica y lo compara con un relato de la tradición de los pueblos de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los orígenes de la literatura universal',
    'Estudio de la literatura universal antigua y medieval con el análisis de un clásico y su comparación con la tradición boliviana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El discurso y la intención: la pragmática"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='El discurso y la pragmática';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos frases cuyo significado depende del contexto: "¡Qué frío hace aquí!" puede ser una observación o un pedido de cerrar la ventana. Los estudiantes notan que decimos más de lo que las palabras dicen. Recuperan las funciones del lenguaje y la semiótica y descubren la pragmática: el estudio del lenguaje en uso. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el DISCURSO como uso del lenguaje en CONTEXTO y la PRAGMÁTICA: la ENUNCIACIÓN (emisor, receptor, situación), los ACTOS DE HABLA (afirmar, preguntar, ordenar, prometer) y la INTENCIÓN comunicativa según el contexto. Estudiamos la CORTESÍA y la IRONÍA, el SOBREENTENDIDO, la PRESUPOSICIÓN y la INFERENCIA, y la coherencia y la cohesión del discurso. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan pragmáticamente textos y diálogos reales (una conversación, un chiste, una publicidad, un mensaje irónico) identificando la intención, los actos de habla, los sobreentendidos y la cortesía. Crean diálogos donde el significado dependa del contexto y los representan, explicando el análisis pragmático, y los presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el discurso y la pragmática? ¿Cómo lo aprendí? ¿Por qué a veces decimos algo y queremos decir otra cosa? ¿Cómo influye el contexto en el significado? ¿Cómo me ayuda esto a comunicarme y entender mejor? Valoramos la comunicación consciente del contexto y la intención para entendernos mejor y con respeto. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la comunicación consciente del contexto y la intención y demuestra respeto y cortesía en sus interacciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el discurso, la pragmática, los actos de habla, la intención según el contexto y los sobreentendidos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza pragmáticamente textos y diálogos identificando la intención, los actos de habla y los sobreentendidos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El discurso y la intención: la pragmática',
    'Estudio del discurso y la pragmática con el análisis de la intención y los actos de habla en textos y diálogos reales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Leer el mundo: textos multimodales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='Los textos discontinuos y multimodales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Observamos una infografía, un gráfico de barras, un mapa y un afiche y notamos que comunican mucha información sin ser un texto "corrido". Los estudiantes interpretan estos formatos y comentan dónde los encuentran (noticias, redes, manuales). Recuperan el análisis del discurso mediático de 3° y descubren los textos discontinuos y multimodales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los TEXTOS DISCONTINUOS (tablas, gráficos, esquemas, mapas, INFOGRAFÍAS, formularios) y los MULTIMODALES (que combinan PALABRA, IMAGEN y DISEÑO). Estudiamos la LECTURA e interpretación de la información no lineal, la relación entre el texto VERBAL y el VISUAL, la producción de textos multimodales para comunicar con claridad y la ALFABETIZACIÓN VISUAL y de datos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes interpretan y extraen información de textos discontinuos (un gráfico, una infografía, una tabla) respondiendo preguntas y detectando posibles distorsiones visuales. Luego producen su propio texto multimodal (una infografía o un afiche) sobre un tema de interés comunitario, cuidando la relación entre texto e imagen, y lo presentan y difunden. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos multimodales? ¿Cómo lo aprendí? ¿Por qué hoy es importante saber leer gráficos e infografías? ¿Cómo puede un gráfico engañar? ¿Cómo combino texto e imagen para comunicar mejor? Valoramos la alfabetización visual y de datos como competencia clave para informarse y comunicar en el mundo actual. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la alfabetización visual y de datos como competencia para informarse críticamente y comunicar con responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los textos discontinuos y multimodales, la relación entre texto e imagen y la lectura de información no lineal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Interpreta textos discontinuos detectando distorsiones y produce un texto multimodal (infografía o afiche) para la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer el mundo: textos multimodales',
    'Estudio de los textos discontinuos y multimodales con la interpretación de gráficos y la producción de una infografía.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '4°' AND c.trimestre = 1;

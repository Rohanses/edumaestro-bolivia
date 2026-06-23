-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3d — Secundaria · Comunicación y Lenguajes · 1° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: comunicación y lenguas de Bolivia, texto narrativo,
--   la oración y las clases de palabras, comprensión lectora y ortografía.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio del proceso de la comunicación y la diversidad lingüística de Bolivia, la comprensión y producción de textos narrativos y la reflexión sobre la oración y la ortografía, para fortalecer la comunicación, el pensamiento crítico y la identidad plurilingüe.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en comunicación, narrativa y reflexión lingüística. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','1°',1,1,
 'Comprendemos y producimos textos narrativos, analizamos la estructura de la oración y aplicamos las normas de ortografía, valorando la diversidad lingüística del Estado Plurinacional, para comunicarnos con claridad y corrección en la vida escolar y comunitaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y corrección lingüística. Verbo: Comprendemos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',1,
 'La comunicación y las lenguas de Bolivia',
 'El proceso de la comunicación: emisor, receptor, mensaje, código, canal y contexto. Las funciones del lenguaje. Lengua, habla y norma. La comunicación verbal y no verbal. La diversidad lingüística de Bolivia: el castellano y los 36 idiomas oficiales (CPE 2009). El plurilingüismo como riqueza. Las variedades del castellano boliviano. El respeto y la valoración de las lenguas originarias.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','1°',1,
 'El texto narrativo: cuento, mito y leyenda',
 'La narración como tipo textual. Los elementos del texto narrativo: narrador (tipos), personajes, espacio, tiempo y trama (inicio, nudo, desenlace). El cuento, el mito y la leyenda: características y diferencias. La narrativa de la tradición oral boliviana. La comprensión lectora de textos narrativos. La producción de un texto narrativo propio.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','1°',1,
 'La oración y las clases de palabras',
 'La oración: estructura, sujeto y predicado con sus núcleos. Las clases de palabras: sustantivo, adjetivo, artículo, pronombre, verbo, adverbio, preposición y conjunción. La concordancia. Los complementos básicos (nociones). La oración según la actitud del hablante (enunciativa, interrogativa, exclamativa, imperativa). La gramática como herramienta para comunicar con precisión.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',1,
 'Comprensión lectora y ortografía',
 'Estrategias de comprensión lectora: antes, durante y después de leer; idea principal e ideas secundarias; inferencias; vocabulario en contexto. Tipos de textos y propósitos. Ortografía: reglas de acentuación (palabras agudas, graves, esdrújulas y sobresdrújulas), el hiato y el diptongo, la tilde diacrítica. Los signos de puntuación. La corrección como cuidado de la comunicación escrita.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Somos un país plurilingüe"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='La comunicación y las lenguas de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos situaciones comunicativas cotidianas (una conversación, un mensaje de celular, un afiche, un gesto) e identificamos quién comunica, a quién, qué y cómo. Conversamos sobre las lenguas que se hablan en nuestras familias y comunidades. Los estudiantes comparten palabras y saludos en lenguas originarias y reflexionamos sobre la riqueza lingüística de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el PROCESO DE LA COMUNICACIÓN (emisor, receptor, mensaje, código, canal, contexto) y las FUNCIONES del lenguaje. Distinguimos lengua, habla y norma, y la comunicación verbal y no verbal. Estudiamos la DIVERSIDAD LINGÜÍSTICA de Bolivia: el castellano y los 36 idiomas oficiales (CPE 2009), el plurilingüismo como riqueza y las variedades del castellano boliviano. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes analizan distintos actos comunicativos identificando sus elementos y la función del lenguaje predominante. Investigan una lengua originaria de Bolivia (dónde se habla, algunas palabras, su situación actual) y elaboran un mapa lingüístico o una infografía sobre el plurilingüismo. Presentan sus trabajos al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comunicación y las lenguas de Bolivia? ¿Cómo lo aprendí? ¿Por qué el plurilingüismo es una riqueza? ¿Cómo puedo valorar y respetar las lenguas originarias? ¿Qué función del lenguaje uso más? Valoramos nuestra identidad plurilingüe como parte del Estado Plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la diversidad lingüística de Bolivia y el plurilingüismo como riqueza cultural y respeta las lenguas originarias.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el proceso de la comunicación, las funciones del lenguaje y la diversidad lingüística del Estado Plurinacional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza actos comunicativos identificando sus elementos e investiga y presenta la diversidad lingüística de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos un país plurilingüe',
    'Estudio del proceso de la comunicación y la diversidad lingüística de Bolivia con una infografía del plurilingüismo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Narradores de nuestra tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='El texto narrativo: cuento, mito y leyenda';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un cuento, un mito y una leyenda de la tradición boliviana (por ejemplo, una leyenda del lago Titicaca y un mito de origen). Los estudiantes comparan: ¿qué tienen en común?, ¿en qué se diferencian?, ¿qué explica cada uno? Identifican personajes, lugares y la secuencia de los hechos. Conversamos sobre las narraciones que se cuentan en sus comunidades. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el TEXTO NARRATIVO y sus elementos: el NARRADOR y sus tipos (primera/tercera persona, omnisciente, testigo), los PERSONAJES, el ESPACIO, el TIEMPO y la TRAMA (inicio, nudo, desenlace). Distinguimos el CUENTO, el MITO y la LEYENDA por sus características y propósitos. Reconocemos la riqueza de la narrativa oral boliviana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante produce un texto narrativo propio (un cuento o una leyenda) siguiendo el proceso de planificación, escritura y revisión, cuidando el narrador, los personajes, el espacio, el tiempo y la trama. Comparten sus textos en una "antología narrativa del curso" y, si recogieron una narración oral de su familia, la incluyen. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto narrativo y sus elementos? ¿Cómo lo aprendí? ¿En qué se diferencian el cuento, el mito y la leyenda? ¿Qué descubrí al crear mi propia narración? ¿Por qué es importante conservar las narraciones de nuestros pueblos? Valoramos la literatura y la tradición oral boliviana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura y la tradición oral boliviana y disfruta de la lectura y la creación de textos narrativos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los elementos del texto narrativo y distingue el cuento, el mito y la leyenda por sus características.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Comprende textos narrativos analizando sus elementos y produce un texto narrativo propio con estructura completa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Narradores de nuestra tierra',
    'Lectura y producción de textos narrativos (cuento, mito, leyenda) con una antología narrativa del curso.',
    'creativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El taller de la oración"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='La oración y las clases de palabras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Tomamos oraciones de los textos narrativos leídos y las analizamos: ¿de quién se habla?, ¿qué se dice? Los estudiantes identifican palabras que nombran, describen, indican acciones. Comparan oraciones que afirman, preguntan, exclaman u ordenan. Recogemos lo que ya saben de gramática y detectamos lo que se profundizará. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos la ORACIÓN: el SUJETO y el PREDICADO con sus núcleos, y nociones de complementos. Sistematizamos las CLASES DE PALABRAS (sustantivo, adjetivo, artículo, pronombre, verbo, adverbio, preposición, conjunción) y la CONCORDANCIA. Clasificamos la oración según la actitud del hablante (enunciativa, interrogativa, exclamativa, imperativa). Vemos la gramática como herramienta para comunicar con precisión. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan oraciones identificando sujeto, predicado, núcleos y clases de palabras, y clasifican oraciones según la actitud del hablante. Cada estudiante escribe un breve texto y analiza gramaticalmente tres de sus oraciones. En grupos elaboran un "mural gramatical" con ejemplos de cada clase de palabra. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración y las clases de palabras? ¿Cómo lo aprendí? ¿Cómo me ayuda conocer la gramática a escribir mejor? ¿Qué clase de palabra me cuesta más reconocer? Valoramos la reflexión sobre la lengua como medio para comunicarnos con claridad y precisión. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la reflexión gramatical como medio para comunicarse con claridad y muestra cuidado al escribir y revisar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura de la oración, las clases de palabras, la concordancia y la oración según la actitud del hablante.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza oraciones identificando sus elementos y clases de palabras y aplica la gramática en la producción de textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de la oración',
    'Análisis de la oración y las clases de palabras aplicado a la producción de textos con un mural gramatical.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Lectores y escritores competentes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='Comprensión lectora y ortografía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un texto de mediana extensión y los estudiantes aplican estrategias espontáneas para comprenderlo. Comparamos qué subrayó cada uno como idea principal. Revisamos un texto con errores de acentuación y puntuación y detectamos los problemas. Conversamos sobre qué hace que un texto se entienda y se lea con facilidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos las ESTRATEGIAS de comprensión lectora (antes, durante y después; idea principal y secundarias; inferencias; vocabulario en contexto) y los tipos de texto y propósitos. Estudiamos la ORTOGRAFÍA: las reglas de ACENTUACIÓN (agudas, graves, esdrújulas y sobresdrújulas), el hiato y el diptongo, la tilde diacrítica, y los SIGNOS DE PUNTUACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen un texto y elaboran un organizador gráfico con la idea principal, las secundarias y un resumen, respondiendo preguntas literales e inferenciales. Luego escriben un texto propio y lo revisan aplicando las reglas de acentuación y puntuación, y corrigen un texto con errores. Intercambian para una corrección entre pares. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comprensión lectora y la ortografía? ¿Cómo lo aprendí? ¿Qué estrategia de lectura me resulta más útil? ¿Qué regla de acentuación debo practicar más? ¿Por qué escribir correctamente ayuda a que me entiendan? Valoramos la lectura y la escritura cuidada como herramientas para la vida y el estudio. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la lectura comprensiva y la corrección ortográfica como medios para aprender y comunicarse, y revisa sus textos con cuidado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las estrategias de comprensión lectora y las reglas de acentuación, la tilde diacrítica y la puntuación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Aplica estrategias de comprensión lectora y las normas de acentuación y puntuación al leer, escribir y revisar textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lectores y escritores competentes',
    'Estrategias de comprensión lectora y normas de acentuación y puntuación aplicadas a la lectura y producción de textos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '1°' AND c.trimestre = 1;

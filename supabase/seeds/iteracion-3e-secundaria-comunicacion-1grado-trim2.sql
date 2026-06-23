-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3e — Secundaria · Comunicación y Lenguajes · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: texto descriptivo, texto expositivo, la poesía
--   y el lenguaje literario, y el verbo y la oración.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',2,1,
 'Desarrollamos las capacidades comunicativas mediante la comprensión y producción de textos descriptivos y expositivos, la apreciación de la poesía y la reflexión sobre el verbo y la oración, para fortalecer la expresión escrita, el pensamiento y la sensibilidad estética.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en descripción, exposición y poesía. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','1°',2,1,
 'Producimos textos descriptivos y expositivos, analizamos los recursos de la poesía y aplicamos el uso del verbo y la estructura de la oración, valorando la lengua como medio de expresión, conocimiento y creación literaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y análisis literario. Verbo: Producimos y analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',2,
 'El texto descriptivo',
 'La descripción como tipo textual. La descripción objetiva (técnica) y subjetiva (literaria). La descripción de personas (retrato, prosopografía y etopeya), lugares (topografía) y objetos. El orden de la descripción. La adjetivación y el lenguaje sensorial. La comprensión y producción de textos descriptivos del entorno boliviano.',
 1, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',2,
 'El texto expositivo',
 'El texto expositivo como texto para informar y explicar. Su estructura: introducción, desarrollo y conclusión. La organización de la información: descripción, secuencia, comparación, causa-efecto, problema-solución. La idea principal y las secundarias. Los conectores y los organizadores gráficos. La comprensión y producción de textos expositivos sobre temas del contexto.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',2,
 'La poesía y el lenguaje literario',
 'El género lírico y la poesía como expresión de sentimientos. El verso, la estrofa y el poema. La rima (consonante y asonante), el ritmo y la métrica (nociones). Las figuras literarias: metáfora, símil, personificación, hipérbole, anáfora. El lenguaje connotativo. La poesía boliviana (Adela Zamudio, Franz Tamayo, Óscar Alfaro). La lectura expresiva y la creación de poemas.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','1°',2,
 'El verbo y la oración',
 'El verbo: raíz y desinencia; persona, número, tiempo y modo. La conjugación regular (modo indicativo y nociones de subjuntivo e imperativo). Las formas no personales (infinitivo, gerundio, participio). La oración simple y la noción de oración compuesta. La concordancia sujeto-verbo. El uso correcto de los tiempos verbales en la narración y la descripción.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Pintar con palabras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='El texto descriptivo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos dos descripciones del mismo paisaje boliviano: una técnica (datos objetivos) y una literaria (con sensaciones y emociones). Los estudiantes comparan y descubren las diferencias. Describen oralmente un objeto o lugar para que los demás lo adivinen, notando qué detalles ayudan a "ver" lo descrito. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el TEXTO DESCRIPTIVO: la descripción OBJETIVA (técnica) y SUBJETIVA (literaria). Conocemos la descripción de PERSONAS (retrato: prosopografía y etopeya), LUGARES (topografía) y OBJETOS, y el ORDEN de la descripción. Analizamos el papel de la ADJETIVACIÓN y el LENGUAJE SENSORIAL para lograr una descripción vívida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante produce dos descripciones de un mismo referente del entorno boliviano (un paisaje, una persona, un objeto cultural): una objetiva y una literaria, cuidando el orden, la adjetivación y el lenguaje sensorial. Revisa y mejora sus textos y los comparte en una galería descriptiva del curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto descriptivo? ¿Cómo lo aprendí? ¿En qué se diferencian la descripción objetiva y la literaria? ¿Cómo logro que el lector "vea" lo que describo? Valoramos la descripción como recurso para observar y expresar con detalle nuestro entorno. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la descripción como medio de observación y expresión y muestra cuidado y creatividad al producir y revisar sus textos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el texto descriptivo, sus tipos (objetivo y literario) y el papel de la adjetivación y el lenguaje sensorial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce descripciones objetivas y literarias con orden, adjetivación y lenguaje sensorial sobre referentes del entorno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Pintar con palabras',
    'Comprensión y producción de descripciones objetivas y literarias del entorno boliviano con una galería descriptiva.',
    'creativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Explicar para comprender"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='El texto expositivo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un texto expositivo sobre un tema de interés (la biodiversidad de Bolivia, una efeméride). Los estudiantes identifican qué información da y cómo está organizada. Comparan un texto bien organizado con uno desordenado y descubren la importancia de la estructura y los conectores. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el TEXTO EXPOSITIVO: su propósito de informar y explicar y su ESTRUCTURA (introducción, desarrollo, conclusión). Conocemos las formas de ORGANIZAR la información (descripción, secuencia, comparación, causa-efecto, problema-solución), la idea principal y las secundarias, los CONECTORES y los organizadores gráficos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante investiga un tema del contexto (cultural, natural o social de Bolivia) y produce un texto expositivo con introducción, desarrollo y conclusión, usando una forma de organización clara, conectores y un organizador gráfico previo. Revisan entre pares la claridad y la organización, y arman una "revista expositiva" del curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto expositivo? ¿Cómo lo aprendí? ¿Cómo organizo la información para que se entienda? ¿Qué conectores me ayudan más? ¿Dónde uso textos expositivos en el estudio? Valoramos la exposición clara como herramienta para aprender y compartir conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el texto expositivo como medio para informar y aprender y trabaja con rigor y honestidad en la investigación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del texto expositivo, las formas de organización de la información y el uso de conectores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un tema y produce un texto expositivo bien estructurado, con organización clara y conectores adecuados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Explicar para comprender',
    'Investigación y producción de textos expositivos bien estructurados sobre temas del contexto, en una revista del curso.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El taller de poesía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='La poesía y el lenguaje literario';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos en voz alta poemas de autores bolivianos (Adela Zamudio, Óscar Alfaro) y populares. Los estudiantes comparten qué sienten y qué imágenes les evocan, e identifican expresiones que "no se entienden literalmente". Buscan las palabras que riman y el ritmo. Despertamos la sensibilidad por el lenguaje poético. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el GÉNERO LÍRICO y la poesía: el VERSO, la ESTROFA y el poema; la RIMA (consonante y asonante), el RITMO y nociones de MÉTRICA. Analizamos las FIGURAS LITERARIAS (metáfora, símil, personificación, hipérbole, anáfora) y el LENGUAJE CONNOTATIVO. Conocemos referentes de la POESÍA BOLIVIANA y su valor cultural. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante analiza un poema boliviano (tema, figuras, rima) y crea un poema propio (de al menos dos estrofas) sobre la naturaleza, la identidad o un sentimiento, usando al menos tres figuras literarias. Realizamos un recital poético y reunimos las creaciones en un poemario del curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la poesía y el lenguaje literario? ¿Cómo lo aprendí? ¿Qué figura literaria me gustó más usar? ¿Cómo me sentí al leer mi poema en voz alta? Valoramos la poesía como expresión estética y parte de la identidad cultural boliviana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Disfruta de la poesía como expresión estética y valora la poesía boliviana y las creaciones propias y de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el género lírico, el verso, la estrofa, la rima y las figuras literarias y el lenguaje connotativo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un poema reconociendo sus recursos y crea un poema propio con figuras literarias y lo lee de forma expresiva.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de poesía',
    'Análisis de poesía boliviana y creación de poemas con figuras literarias, cerrando con un recital y un poemario.',
    'creativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El verbo en acción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='El verbo y la oración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Tomamos un texto narrativo y otro descriptivo y observamos los verbos: ¿en qué tiempo están?, ¿por qué? Los estudiantes notan que la narración usa el pasado y la descripción el presente. Transforman un fragmento de un tiempo a otro y observan cómo cambia el sentido. Recogemos lo que saben del verbo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el VERBO: raíz y desinencia; persona, número, TIEMPO y MODO. Conocemos la CONJUGACIÓN regular (modo indicativo y nociones de subjuntivo e imperativo) y las FORMAS NO PERSONALES (infinitivo, gerundio, participio). Repasamos la oración simple e introducimos la ORACIÓN COMPUESTA, y la CONCORDANCIA sujeto-verbo y el uso correcto de los tiempos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes conjugan verbos en distintos tiempos y modos, identifican formas no personales y corrigen errores de concordancia y de uso de los tiempos en textos. Cada estudiante reescribe un texto propio cuidando la coherencia verbal, y en grupos elaboran un "cuadro de la conjugación" con ejemplos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el verbo y la oración? ¿Cómo lo aprendí? ¿Por qué es importante usar bien los tiempos verbales al narrar y describir? ¿Qué error de concordancia debo cuidar? Valoramos el conocimiento del verbo para escribir con coherencia y precisión. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el uso correcto del verbo y la oración para comunicarse con coherencia y revisa sus textos con cuidado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el verbo (persona, número, tiempo, modo), la conjugación, las formas no personales y la concordancia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Conjuga verbos, identifica formas no personales y aplica la concordancia y el uso correcto de los tiempos en sus textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El verbo en acción',
    'Estudio del verbo, la conjugación y la concordancia aplicado a la coherencia verbal en la producción de textos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '1°' AND c.trimestre = 2;

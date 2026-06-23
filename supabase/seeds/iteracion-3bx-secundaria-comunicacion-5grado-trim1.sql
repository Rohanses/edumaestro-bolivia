-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bx — Secundaria · Comunicación y Lenguajes · 5° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la literatura española, la gramática del texto,
--   los textos especializados y el análisis literario.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura española, la gramática del texto, los textos especializados y el análisis literario, para fortalecer el pensamiento crítico, la expresión escrita rigurosa y la apreciación de la cultura literaria hispánica.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura española, gramática textual y análisis. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','5°',1,1,
 'Analizamos la literatura española clásica, la coherencia y cohesión del texto y los textos especializados, y producimos textos rigurosos, valorando la lengua y la literatura como patrimonio y herramienta del conocimiento.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis literario y producción rigurosa. Verbo: Analizamos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',1,
 'La literatura española: de la Edad Media al Siglo de Oro',
 'La literatura española medieval (el Cantar de Mio Cid, el Mester de Clerecía, La Celestina). El Renacimiento y el Siglo de Oro: la poesía (Garcilaso, San Juan de la Cruz), la novela picaresca y Cervantes (Don Quijote de la Mancha). El Barroco (Quevedo, Góngora, el teatro de Lope de Vega y Calderón). El contexto histórico y los temas. La influencia de la literatura española en la hispanoamericana. La lectura y el comentario de fragmentos representativos.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','5°',1,
 'La gramática del texto: coherencia y cohesión',
 'La lingüística del texto. Las propiedades del texto: adecuación, coherencia y cohesión. Los mecanismos de cohesión: la referencia, la elipsis, la sustitución, los conectores y la repetición. La progresión temática (tema y rema). La estructura del párrafo y del texto. Los marcadores del discurso. La revisión de la coherencia y la cohesión en los textos propios. La construcción de textos bien estructurados y conectados.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',1,
 'Los textos especializados y técnicos',
 'Los textos especializados según el ámbito (científico, técnico, jurídico, administrativo). Las características del lenguaje especializado: precisión, objetividad, terminología. El informe técnico, el manual de instrucciones, el texto científico y el documento administrativo (la solicitud, la carta formal, el acta). La estructura y el registro de cada tipo. La comprensión y la producción de textos especializados del contexto académico y laboral.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',1,
 'El análisis literario',
 'El análisis literario como interpretación rigurosa de la obra. Los niveles del análisis: el tema y el contenido, la estructura, los personajes, el narrador o la voz, el tiempo y el espacio, el estilo y los recursos literarios. El contexto del autor y de la obra. Las corrientes de la crítica literaria (noción). La elaboración de un comentario de texto literario fundamentado. La lectura crítica y el goce estético de la literatura.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El Siglo de Oro de las letras españolas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='La literatura española: de la Edad Media al Siglo de Oro';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento del Quijote y una breve poesía del Siglo de Oro y conversamos sobre por qué siguen siendo obras maestras de nuestra lengua. Los estudiantes reconocen el origen español de mucha de la literatura que conocen. Recuperan la literatura universal moderna de 4° y se centran en la literatura española y su Siglo de Oro. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA ESPAÑOLA: la MEDIEVAL (Cantar de Mio Cid, Mester de Clerecía, La Celestina), el RENACIMIENTO y el SIGLO DE ORO (la poesía de Garcilaso y San Juan, la novela PICARESCA y CERVANTES con el Quijote) y el BARROCO (QUEVEDO, GÓNGORA, el teatro de Lope y Calderón). Analizamos el contexto, los temas y la influencia en la literatura hispanoamericana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes investigan un autor u obra de la literatura española (el Quijote, la picaresca, el teatro del Siglo de Oro) y elaboran un análisis o una exposición sobre su importancia y su influencia. Comentan un fragmento representativo relacionándolo con su contexto y presentan sus trabajos valorando el legado de las letras hispánicas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura española clásica? ¿Cómo lo aprendí? ¿Por qué el Quijote es una obra universal? ¿Cómo influyó la literatura española en la nuestra? ¿Qué obra me gustaría leer? Valoramos la literatura española como raíz compartida de la lengua y la cultura hispanoamericana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura española como raíz compartida de la lengua y la cultura hispanoamericana y cultiva el hábito lector.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura española medieval, del Siglo de Oro y del Barroco, sus autores, obras y su influencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un autor u obra de la literatura española y comenta un fragmento relacionándolo con su contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Siglo de Oro de las letras españolas',
    'Estudio de la literatura española clásica con la investigación de un autor u obra y el comentario de un fragmento.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Tejer el texto: coherencia y cohesión"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='La gramática del texto: coherencia y cohesión';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos dos textos sobre el mismo tema: uno con ideas sueltas y repeticiones, y otro bien hilado con conectores y referencias. Los estudiantes identifican qué hace que el segundo "fluya". Recuperan la oración compuesta y los conectores de 2°-3° y descubren la gramática del texto: la coherencia y la cohesión. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LINGÜÍSTICA DEL TEXTO y las propiedades del texto: ADECUACIÓN, COHERENCIA y COHESIÓN. Estudiamos los mecanismos de cohesión (la REFERENCIA, la ELIPSIS, la SUSTITUCIÓN, los CONECTORES, la repetición), la PROGRESIÓN TEMÁTICA (tema y rema), la estructura del PÁRRAFO y los MARCADORES del discurso, y la revisión de la coherencia y la cohesión en los textos propios. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan la cohesión de un texto identificando sus mecanismos (referencias, conectores, elipsis) y reescriben un texto poco cohesionado mejorándolo. Revisan y editan un texto propio aplicando los mecanismos de cohesión y la progresión temática, y comparan la versión inicial con la mejorada, presentándola. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la coherencia y la cohesión del texto? ¿Cómo lo aprendí? ¿Por qué un texto bien cohesionado se entiende mejor? ¿Qué mecanismo me ayuda más a hilar las ideas? ¿Cómo mejoré mi escritura? Valoramos la lingüística del texto como herramienta para escribir con claridad, orden y elegancia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra cuidado y autoexigencia en la escritura y valora la cohesión textual para escribir con claridad y orden.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las propiedades del texto y los mecanismos de cohesión, la progresión temática y los marcadores del discurso.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza la cohesión de un texto, reescribe textos mejorando su cohesión y revisa y edita sus propios textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Tejer el texto: coherencia y cohesión',
    'Estudio de la gramática del texto y la cohesión con la revisión y mejora de textos propios y ajenos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Escribir con precisión: textos especializados"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='Los textos especializados y técnicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Revisamos un manual de instrucciones, un informe técnico, una solicitud formal y un texto científico, y notamos que cada ámbito tiene su forma de escribir. Los estudiantes reconocen el lenguaje preciso y objetivo de estos textos. Recuperan los textos académicos de 3° y avanzan a los textos especializados del mundo académico y laboral. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los TEXTOS ESPECIALIZADOS según el ámbito (CIENTÍFICO, TÉCNICO, JURÍDICO, ADMINISTRATIVO) y las características del LENGUAJE especializado (PRECISIÓN, OBJETIVIDAD, TERMINOLOGÍA). Estudiamos el INFORME TÉCNICO, el MANUAL de instrucciones, el texto científico y los documentos ADMINISTRATIVOS (la solicitud, la carta formal, el acta), su estructura y su registro. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes producen un texto especializado de utilidad real (un informe técnico sencillo, un manual de instrucciones, una solicitud formal o un acta) aplicando el lenguaje, la estructura y el registro adecuados. Lo revisan con una pauta de precisión y objetividad y lo presentan, valorando su utilidad para la vida académica y laboral. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos especializados? ¿Cómo lo aprendí? ¿Por qué cada ámbito tiene su forma de escribir? ¿Por qué importan la precisión y la objetividad? ¿Cómo me servirá en mi futuro estudio o trabajo? Valoramos la escritura especializada como una competencia clave para la vida académica, laboral y ciudadana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la escritura especializada como competencia clave para la vida académica, laboral y ciudadana y demuestra rigor.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los textos especializados, el lenguaje técnico y la estructura del informe, el manual y los documentos administrativos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce un texto especializado (informe, manual, solicitud o acta) con el lenguaje, la estructura y el registro adecuados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Escribir con precisión: textos especializados',
    'Estudio de los textos especializados y técnicos con la producción de un texto de utilidad real (informe, manual o documento).',
    'productiva', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Interpretar la obra: el análisis literario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='El análisis literario';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema o un cuento y, en lugar de quedarnos en "me gustó", nos preguntamos: ¿de qué trata en el fondo?, ¿cómo está construido?, ¿qué recursos usa?, ¿qué quiso decir el autor? Los estudiantes descubren que una obra se puede analizar a fondo. Recuperan los géneros y recursos literarios y aprenden el análisis literario riguroso. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el ANÁLISIS LITERARIO como interpretación rigurosa de la obra y sus NIVELES: el TEMA y el contenido, la ESTRUCTURA, los PERSONAJES, el NARRADOR o la voz, el TIEMPO y el ESPACIO, el ESTILO y los recursos. Estudiamos el CONTEXTO del autor y la obra, nociones de CRÍTICA LITERARIA y la elaboración de un COMENTARIO DE TEXTO fundamentado, con goce estético. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes eligen una obra o un texto literario y elaboran un comentario de texto completo, analizando el tema, la estructura, los personajes, el narrador, el estilo y el contexto, con una valoración fundamentada. Comparten sus comentarios en un coloquio literario del aula, argumentando sus interpretaciones con respeto. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el análisis literario? ¿Cómo lo aprendí? ¿Por qué analizar una obra enriquece su lectura? ¿Qué nivel de análisis me resultó más revelador? ¿Cómo fundamento mi interpretación? Valoramos el análisis literario como camino para comprender en profundidad y disfrutar plenamente la literatura. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el análisis literario como camino para comprender y disfrutar la literatura y argumenta sus interpretaciones con respeto.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los niveles del análisis literario (tema, estructura, personajes, narrador, estilo) y el comentario de texto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Elabora un comentario de texto literario completo analizando sus niveles con una valoración fundamentada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Interpretar la obra: el análisis literario',
    'Estudio del análisis literario con la elaboración de un comentario de texto completo y un coloquio literario.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '5°' AND c.trimestre = 1;

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3an — Secundaria · Comunicación y Lenguajes · 3° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec: el lenguaje y la comunicación (semiótica), la
--   novela y sus corrientes, la oración compuesta subordinada y los textos
--   académicos.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio del lenguaje y la comunicación, la novela y sus corrientes, la oración compuesta y la producción de textos académicos, para fortalecer el pensamiento crítico, la expresión escrita y la sensibilidad literaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en comunicación, novela y sintaxis avanzada. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','3°',1,1,
 'Comprendemos y producimos textos narrativos y académicos, analizamos los signos y la comunicación y aplicamos la oración compuesta subordinada, valorando la lengua como medio de conocimiento, creación e identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y análisis lingüístico. Verbo: Comprendemos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',1,
 'El lenguaje, la comunicación y los signos',
 'El lenguaje como capacidad humana y sistema de signos. La semiótica: el signo lingüístico (significante y significado) y los signos no lingüísticos (íconos, símbolos, señales). Las funciones del lenguaje (repaso y profundización). La comunicación verbal y no verbal y el lenguaje de la imagen. La lengua como construcción social y cultural. La intención comunicativa y la interpretación del mensaje.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','3°',1,
 'La novela y las corrientes narrativas',
 'La novela como género narrativo mayor y su evolución. Las corrientes narrativas (realismo, novela contemporánea). La estructura compleja del relato: narrador, tiempo, espacio y personajes redondos. La novela hispanoamericana y boliviana. La lectura de una novela o fragmentos y su análisis. La producción de un relato extenso con planificación. El placer de la lectura literaria.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','3°',1,
 'La oración compuesta subordinada',
 'Repaso de la oración compuesta (coordinación y yuxtaposición). La subordinación: la proposición subordinada y el nexo. Las proposiciones subordinadas sustantivas, adjetivas (de relativo) y adverbiales (de tiempo, lugar, modo, causa, condición, etc.). El análisis sintáctico de la oración compuesta. El uso de la subordinación para expresar relaciones complejas de ideas con cohesión y precisión.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',1,
 'La comprensión y producción de textos académicos',
 'Los textos académicos: el resumen, el informe, la reseña y la monografía escolar. La estructura y las características del lenguaje académico (objetividad, claridad, precisión). La búsqueda y la evaluación de fuentes confiables. La cita y la referencia bibliográfica (evitar el plagio). La paráfrasis. La planificación, la textualización y la revisión. La presentación formal de un trabajo escrito.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo de los signos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=1 AND titulo='El lenguaje, la comunicación y los signos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Observamos señales de tránsito, logos, emojis, banderas y gestos, junto a palabras. Los estudiantes notan que comunicamos con muchos signos, no solo con palabras, y conversan sobre cómo interpretamos cada uno. Recuperan el proceso de la comunicación de 1° y 2° y descubren la semiótica: la ciencia de los signos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el LENGUAJE como sistema de SIGNOS y la SEMIÓTICA: el SIGNO LINGÜÍSTICO (significante y significado) y los signos NO LINGÜÍSTICOS (íconos, símbolos, señales). Profundizamos las FUNCIONES del lenguaje, la comunicación VERBAL y NO VERBAL y el lenguaje de la IMAGEN. Reflexionamos sobre la lengua como construcción social y la INTENCIÓN comunicativa y la interpretación del mensaje. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un conjunto de signos (publicidad, señalética, símbolos culturales) distinguiendo significante, significado e intención. En grupos, diseñan un sistema de signos o una infografía para comunicar un mensaje a la comunidad (una campaña), justificando cada elección, y lo presentan analizando su poder comunicativo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el lenguaje y los signos? ¿Cómo lo aprendí? ¿Por qué comunicamos con tantos signos distintos? ¿Cómo influyen los signos en lo que pensamos y sentimos? ¿Cómo interpreto críticamente los mensajes que recibo? Valoramos la comunicación consciente y crítica en un mundo lleno de signos e imágenes. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la comunicación consciente y crítica y demuestra una actitud reflexiva ante los signos y los mensajes del entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el signo lingüístico y no lingüístico, la semiótica, las funciones del lenguaje y la comunicación verbal y no verbal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza signos distinguiendo significante, significado e intención y diseña un mensaje comunicativo para la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de los signos',
    'Estudio del lenguaje, la semiótica y los signos con el análisis de mensajes y el diseño de una campaña comunicativa.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La novela: grandes historias"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=1 AND titulo='La novela y las corrientes narrativas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comentamos novelas o películas basadas en novelas que conocen los estudiantes y conversamos sobre qué hace memorable a una gran historia: personajes complejos, un mundo creíble, un conflicto profundo. Recuperan el cuento y la novela de 2° y profundizan en la novela como gran obra narrativa y sus corrientes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la NOVELA como género narrativo mayor y su EVOLUCIÓN, y las CORRIENTES NARRATIVAS (realismo, novela contemporánea). Profundizamos la ESTRUCTURA compleja del relato: NARRADOR, tiempo, espacio y PERSONAJES REDONDOS. Presentamos la novela HISPANOAMERICANA y BOLIVIANA y promovemos la lectura de una novela o fragmentos y su análisis con placer literario. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen una novela breve o fragmentos y la analizan (narrador, tiempo, espacio, personajes, corriente) en una ficha o ensayo de lectura. Luego planifican y escriben el inicio de un relato extenso propio con un personaje complejo y un conflicto, y lo comparten en un círculo de lectura y escritura del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la novela y las corrientes narrativas? ¿Cómo lo aprendí? ¿Qué hace que una novela me atrape? ¿Cómo construye el autor personajes y mundos creíbles? ¿Qué disfruté al leer y al escribir? Valoramos la novela como ventana a otras vidas y la lectura como fuente de conocimiento, empatía y disfrute. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Disfruta la lectura de novelas, valora la literatura como fuente de empatía y conocimiento y cultiva el hábito lector.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la novela como género, sus corrientes narrativas y la estructura compleja del relato (narrador, tiempo, personajes).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza una novela o fragmentos y planifica y escribe el inicio de un relato extenso con personaje y conflicto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La novela: grandes historias',
    'Estudio de la novela y las corrientes narrativas con el análisis de una obra y la escritura del inicio de un relato extenso.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Ideas dentro de ideas: la subordinación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=1 AND titulo='La oración compuesta subordinada';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos "Llegó tarde. Perdió el bus." con "Llegó tarde porque perdió el bus que pasa a las siete". Los estudiantes notan que la segunda expresa relaciones más ricas entre las ideas (causa, especificación). Recuperan la oración compuesta de 2° y descubren la subordinación, donde una proposición depende de otra. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Repasamos la COORDINACIÓN y la YUXTAPOSICIÓN y profundizamos la SUBORDINACIÓN: la PROPOSICIÓN SUBORDINADA y el NEXO. Estudiamos las subordinadas SUSTANTIVAS, ADJETIVAS (de relativo) y ADVERBIALES (de tiempo, lugar, modo, causa, condición, etc.) y el ANÁLISIS SINTÁCTICO de la oración compuesta. Mostramos cómo la subordinación expresa relaciones complejas con cohesión y precisión. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes identifican y clasifican proposiciones subordinadas en textos reales y analizan sintácticamente oraciones compuestas. Transforman series de oraciones simples en oraciones con subordinación adecuada y reescriben un párrafo propio enriqueciendo las relaciones entre ideas, comparando ambas versiones y presentando el resultado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración compuesta subordinada? ¿Cómo lo aprendí? ¿Por qué la subordinación me permite expresar ideas más complejas? ¿Qué tipo de subordinada me cuesta más reconocer? ¿Cómo mejora mi escritura al usarlas bien? Valoramos la sintaxis como herramienta del pensamiento complejo y la expresión precisa. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra rigor y cuidado en el uso de la lengua y valora la sintaxis como herramienta del pensamiento complejo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la subordinación y las proposiciones subordinadas sustantivas, adjetivas y adverbiales y su análisis sintáctico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Identifica y clasifica proposiciones subordinadas, analiza oraciones compuestas y enriquece sus textos con subordinación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ideas dentro de ideas: la subordinación',
    'Estudio de la oración compuesta subordinada y su análisis sintáctico con el enriquecimiento de textos propios.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Escribir para aprender: textos académicos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=1 AND titulo='La comprensión y producción de textos académicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Revisamos un trabajo escolar bien hecho y otro improvisado y comparamos: ¿cuál tiene fuentes, orden, lenguaje claro? Los estudiantes reconocen que los trabajos académicos tienen reglas propias. Recuperan el texto expositivo y la investigación de 2° y avanzan a producir textos académicos formales como la monografía y la reseña. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los TEXTOS ACADÉMICOS: el RESUMEN, el INFORME, la RESEÑA y la MONOGRAFÍA escolar, y las características del LENGUAJE ACADÉMICO (objetividad, claridad, precisión). Estudiamos la BÚSQUEDA y EVALUACIÓN de fuentes confiables, la CITA y la REFERENCIA bibliográfica (evitar el PLAGIO), la PARÁFRASIS y el proceso de planificar, textualizar y revisar, con la presentación formal del trabajo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes elaboran una monografía o reseña breve sobre un tema de su interés: delimitan el tema, consultan y evalúan fuentes, redactan con lenguaje académico, citan correctamente y presentan el trabajo con su estructura formal (portada, índice, desarrollo, bibliografía). Coevalúan los trabajos con una pauta y los exponen. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos académicos? ¿Cómo lo aprendí? ¿Por qué debo citar y no copiar (honestidad académica)? ¿Cómo me servirá esto en mi futuro estudio y trabajo? ¿Qué mejoré en mi forma de escribir? Valoramos la honestidad intelectual y la escritura académica como herramienta para aprender y construir conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra honestidad intelectual al citar las fuentes y valora la escritura académica como herramienta para construir conocimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los textos académicos, las características del lenguaje académico y las normas de cita y referencia bibliográfica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Elabora una monografía o reseña con lenguaje académico, fuentes evaluadas, citas correctas y presentación formal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Escribir para aprender: textos académicos',
    'Estudio de los textos académicos con la elaboración de una monografía o reseña con fuentes citadas y presentación formal.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '3°' AND c.trimestre = 1;

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3v — Secundaria · Comunicación y Lenguajes · 2° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec: la lengua y sus variedades, la narrativa
--   (cuento y novela), la sintaxis de la oración simple y la comprensión
--   lectora y la ortografía de grafías.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de las variedades de la lengua, la comprensión y producción de textos narrativos, el análisis sintáctico de la oración y la aplicación de la ortografía, para fortalecer la expresión, el pensamiento crítico y la identidad plurilingüe.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en variedades de la lengua, narrativa y sintaxis. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','2°',1,1,
 'Comprendemos y producimos textos narrativos, reconocemos las variedades de la lengua, analizamos la estructura sintáctica de la oración y aplicamos la ortografía de las grafías, valorando la lengua como medio de comunicación, conocimiento e identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y corrección lingüística. Verbo: Comprendemos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',1,
 'La lengua y sus variedades',
 'La lengua como sistema vivo y social. Las variedades de la lengua: geográficas (dialectos y regionalismos del castellano boliviano), sociales (sociolectos) y situacionales (registros formal e informal). La norma culta y el uso. La lengua estándar y las variedades de los pueblos. El plurilingüismo y los derechos lingüísticos en el Estado Plurinacional. La adecuación del lenguaje a la situación comunicativa.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',1,
 'El texto narrativo: cuento y novela',
 'Profundización en el texto narrativo. El cuento y la novela: características y diferencias (extensión, complejidad, personajes). Los subgéneros narrativos (realista, fantástico, policial, ciencia ficción). El narrador y el punto de vista (focalización). El tiempo narrativo: orden (saltos al pasado y al futuro), ritmo y duración. La estructura del relato. La comprensión y producción de un cuento propio.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',1,
 'La oración simple y su análisis sintáctico',
 'Repaso del sujeto y el predicado con sus núcleos. El sintagma nominal y el sintagma verbal. Los complementos del verbo: complemento directo, complemento indirecto y complementos circunstanciales. El atributo y el predicado nominal (verbos copulativos). El análisis sintáctico de la oración simple. La concordancia. La sintaxis como herramienta para escribir con claridad y precisión.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','2°',1,
 'Comprensión lectora y ortografía de las grafías',
 'Estrategias de comprensión de textos complejos: tema, subtemas, idea principal, inferencias y resumen. El propósito del autor. La ortografía de las grafías: uso de b/v, g/j, h, c/s/z, ll/y, r/rr. El uso de las mayúsculas. La ortografía como cuidado de la comunicación escrita y como respeto al lector. La autocorrección de los textos propios.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La lengua y sus muchas voces"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='La lengua y sus variedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos cómo hablamos en distintas situaciones: con un amigo, con una autoridad, en un mensaje de chat o en una exposición en el aula. Escuchamos expresiones propias de distintas regiones de Bolivia (paceñismos, cambas, valluno). Los estudiantes notan que la lengua cambia según el lugar, la persona y la situación, y conversan sobre cuándo conviene un lenguaje formal o informal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos las VARIEDADES DE LA LENGUA: geográficas (dialectos y regionalismos del castellano boliviano), sociales (sociolectos) y situacionales (REGISTROS formal e informal). Distinguimos la NORMA CULTA y el uso, y la lengua estándar frente a las variedades de los pueblos. Reflexionamos sobre el plurilingüismo y los DERECHOS LINGÜÍSTICOS en el Estado Plurinacional y sobre la ADECUACIÓN del lenguaje a la situación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes recogen expresiones y regionalismos de su comunidad y los clasifican según la variedad. Reescriben un mismo mensaje en registro formal e informal según el destinatario. Elaboran un "mapa de las voces de Bolivia" o un glosario de regionalismos con su significado y lo presentan al curso, valorando cada variedad sin discriminación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las variedades de la lengua? ¿Cómo lo aprendí? ¿Por qué ninguna variedad es "mejor" que otra? ¿Cómo adecuo mi lenguaje a cada situación? ¿Por qué importa respetar las formas de hablar de cada región y pueblo? Valoramos la riqueza de las variedades lingüísticas y rechazamos la discriminación por el modo de hablar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora las variedades de la lengua sin discriminación y reconoce la adecuación del lenguaje como respeto al interlocutor y al contexto.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las variedades geográficas, sociales y situacionales de la lengua, la norma culta y los registros formal e informal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Identifica y clasifica variedades lingüísticas y adecua sus textos al registro y al destinatario de la situación comunicativa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La lengua y sus muchas voces',
    'Estudio de las variedades de la lengua y los registros con un mapa de las voces de Bolivia y la adecuación del lenguaje al contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El arte de narrar: cuento y novela"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='El texto narrativo: cuento y novela';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un cuento breve y comentamos el fragmento de una novela. Los estudiantes comparan ambos textos: ¿cuál es más largo y complejo?, ¿quién cuenta la historia?, ¿la historia se cuenta en orden o salta en el tiempo? Recuperan lo que saben de la narración de 1° y descubren que hay distintos tipos de narrador y juegos con el tiempo del relato. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Profundizamos el TEXTO NARRATIVO: el CUENTO y la NOVELA (diferencias) y los SUBGÉNEROS (realista, fantástico, policial, ciencia ficción). Estudiamos el NARRADOR y el PUNTO DE VISTA (focalización: narrador omnisciente, testigo, protagonista) y el TIEMPO NARRATIVO (orden con saltos al pasado y al futuro, ritmo y duración). Analizamos la estructura del relato como herramienta del escritor. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un cuento identificando el tipo de narrador, el subgénero y el manejo del tiempo. Luego planifican y escriben un cuento propio eligiendo conscientemente un narrador y un subgénero, lo revisan con una pauta y lo comparten en una "ronda de cuentos" del curso o en una antología del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el cuento, la novela y el narrador? ¿Cómo lo aprendí? ¿Por qué el tipo de narrador cambia la forma en que vivimos la historia? ¿Qué me costó al escribir mi cuento y cómo lo mejoré? ¿Para qué me sirve leer y escribir narraciones? Valoramos la literatura como espacio de imaginación, identidad y disfrute. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Disfruta de la lectura literaria, valora la creación narrativa propia y ajena y cultiva el hábito lector.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las diferencias entre cuento y novela, los subgéneros narrativos, los tipos de narrador y el tiempo del relato.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza el narrador, el subgénero y el tiempo en un relato y planifica, escribe y revisa un cuento propio coherente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte de narrar: cuento y novela',
    'Estudio del cuento y la novela, el narrador y el tiempo narrativo con la escritura de un cuento propio para una antología del aula.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La anatomía de la oración"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='La oración simple y su análisis sintáctico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Tomamos oraciones de textos reales y preguntamos: ¿de quién o de qué se habla?, ¿qué se dice?, ¿a quién afecta la acción?, ¿dónde y cuándo ocurre? Los estudiantes responden señalando partes de la oración y notan que cada parte cumple una función. Recuperan el sujeto y el predicado de 1° y descubren que el predicado tiene complementos que conviene reconocer. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el análisis de la ORACIÓN SIMPLE: el SUJETO y el PREDICADO con sus núcleos, el sintagma nominal y el verbal. Estudiamos los COMPLEMENTOS del verbo: complemento DIRECTO, INDIRECTO y CIRCUNSTANCIALES, y el ATRIBUTO con los verbos copulativos (predicado nominal). Aprendemos a reconocer cada función con preguntas y sustituciones y a respetar la CONCORDANCIA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan sintácticamente un conjunto de oraciones identificando el sujeto, el predicado y los complementos, y corrigen oraciones con errores de concordancia o de orden. Construyen oraciones propias que incluyan complementos directo, indirecto y circunstanciales sobre un tema del contexto y las analizan, presentando su trabajo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la sintaxis de la oración? ¿Cómo lo aprendí? ¿Por qué conocer la estructura de la oración me ayuda a escribir con claridad? ¿Qué función me costó más reconocer y cómo lo resolví? ¿Dónde me sirve la concordancia para no confundir al lector? Valoramos la gramática como herramienta para pensar y comunicar con precisión. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra rigor y cuidado en el uso de la lengua y valora la gramática como herramienta para comunicarse con claridad y precisión.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura sintáctica de la oración simple: sujeto, predicado, complementos verbales y atributo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza sintácticamente oraciones simples, reconoce los complementos y construye y corrige oraciones respetando la concordancia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La anatomía de la oración',
    'Estudio del análisis sintáctico de la oración simple y sus complementos con la construcción y corrección de oraciones propias.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Leer bien, escribir correcto"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='Comprensión lectora y ortografía de las grafías';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un texto informativo de mediana dificultad y comprobamos cuánto comprendimos respondiendo preguntas literales e inferenciales. Observamos también palabras que solemos escribir con dudas (haber/a ver, b o v, g o j). Los estudiantes reconocen que comprender bien y escribir correctamente son destrezas que se entrenan y conversan sobre sus propias dificultades. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos las ESTRATEGIAS DE COMPRENSIÓN de textos complejos: tema y subtemas, idea principal, inferencias y resumen, y el propósito del autor. Estudiamos la ORTOGRAFÍA DE LAS GRAFÍAS: el uso de b/v, g/j, h, c/s/z, ll/y, r/rr, y el uso de las MAYÚSCULAS. Insistimos en la ortografía como respeto al lector y en el hábito de revisar y autocorregir los textos propios. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen un texto y elaboran su resumen jerarquizando las ideas y respondiendo preguntas inferenciales. Realizan ejercicios de ortografía de las grafías con palabras de uso frecuente y, sobre todo, revisan y corrigen un texto propio escrito antes, aplicando una lista de control ortográfico. Comparten sus textos corregidos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comprensión lectora y la ortografía? ¿Cómo lo aprendí? ¿Qué estrategia me ayuda más a entender un texto difícil? ¿Por qué escribir con corrección es un acto de respeto al lector? ¿Qué errores ortográficos voy a cuidar de ahora en adelante? Valoramos la lectura comprensiva y la escritura cuidada como herramientas para toda la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra hábito lector y cuidado en la escritura y valora la corrección ortográfica como respeto al lector.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las estrategias de comprensión lectora y las reglas de ortografía de las grafías y el uso de las mayúsculas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Comprende y resume textos complejos, infiere información y revisa y corrige la ortografía de las grafías en sus propios textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer bien, escribir correcto',
    'Estudio de las estrategias de comprensión lectora y la ortografía de las grafías con el resumen y la autocorrección de textos propios.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '2°' AND c.trimestre = 1;

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3w — Secundaria · Comunicación y Lenguajes · 2° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1: el texto expositivo y la investigación, el
--   texto argumentativo y el ensayo, el género lírico y la versificación,
--   y la oración compuesta.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',2,1,
 'Desarrollamos las capacidades comunicativas mediante la producción de textos expositivos e investigaciones, la argumentación escrita, la apreciación de la poesía y la reflexión sobre la oración compuesta, para fortalecer el pensamiento crítico, la expresión escrita y la sensibilidad estética.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en exposición, argumentación y lírica. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','2°',2,1,
 'Producimos textos expositivos y argumentativos a partir de la investigación, analizamos los recursos de la poesía y aplicamos la estructura de la oración compuesta, valorando la lengua como instrumento del conocimiento, el pensamiento crítico y la creación literaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y análisis literario y sintáctico. Verbo: Producimos y analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',2,
 'El texto expositivo y la investigación',
 'El texto expositivo para divulgar el conocimiento. La investigación escolar: elección y delimitación del tema, búsqueda y selección de fuentes confiables, fichas y notas. La organización de la información: esquema y guion. El informe y la monografía escolar (estructura). El resumen y el parafraseo. La cita y la referencia de las fuentes (evitar el plagio). Los organizadores gráficos. La exposición de un tema investigado.',
 1, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','2°',2,
 'El texto argumentativo y el ensayo',
 'La argumentación para defender una postura con razones. Estructura del texto argumentativo: tesis, argumentos, contraargumentos y conclusión. Los tipos de argumentos (autoridad, ejemplo, datos, causa). Las falacias más comunes. Los conectores argumentativos. El ensayo y el artículo de opinión como géneros argumentativos. La producción de un texto argumentativo sobre un tema del contexto social.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','2°',2,
 'El género lírico y la versificación',
 'El género lírico y la voz poética (yo lírico). El verso, la estrofa y los poemas de forma fija (soneto, copla, décima). La métrica: medida del verso, sinalefa, rima consonante y asonante, ritmo. Las figuras literarias (metáfora, símil, hipérbole, personificación, anáfora, antítesis, metonimia). El lenguaje connotativo. La poesía boliviana e hispanoamericana. La lectura expresiva y la creación de poemas.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',2,
 'La oración compuesta',
 'De la oración simple a la oración compuesta. La proposición. Las oraciones compuestas por COORDINACIÓN (copulativas, adversativas, disyuntivas) y por YUXTAPOSICIÓN. Introducción a las oraciones por SUBORDINACIÓN (sustantivas, adjetivas y adverbiales: noción). Los nexos y conectores. El uso de la oración compuesta y de los conectores para escribir con cohesión y enlazar ideas con precisión.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Investigar para explicar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='El texto expositivo y la investigación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Partimos de una pregunta real del interés del curso (un problema de la comunidad, un tema científico o cultural). Los estudiantes conversan sobre qué saben y dónde podrían averiguar más, y comparan una fuente confiable con una poco confiable de internet. Descubren que para explicar bien un tema primero hay que investigarlo y organizar la información. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el TEXTO EXPOSITIVO y la INVESTIGACIÓN escolar: delimitar el tema, BUSCAR y SELECCIONAR fuentes confiables, tomar fichas y notas, y organizar con un ESQUEMA o guion. Estudiamos la estructura del INFORME y la monografía, el RESUMEN y el parafraseo, y la CITA y la REFERENCIA de las fuentes para evitar el PLAGIO. Repasamos los conectores y los organizadores gráficos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes realizan una pequeña investigación: delimitan el tema, consultan al menos dos fuentes confiables, toman fichas, elaboran un esquema y redactan un texto expositivo o informe con introducción, desarrollo y conclusión, citando las fuentes. Lo exponen al curso con un organizador gráfico de apoyo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la investigación y el texto expositivo? ¿Cómo lo aprendí? ¿Cómo distingo una fuente confiable de una que no lo es? ¿Por qué debo citar las fuentes y no copiar (plagio)? ¿Para qué me sirve saber investigar y explicar? Valoramos la honestidad intelectual y la investigación como camino hacia el conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra honestidad intelectual al citar las fuentes y valora la investigación rigurosa como camino hacia el conocimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el texto expositivo y el proceso de investigación: selección de fuentes, organización de la información y cita de referencias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un tema con fuentes confiables, organiza la información y redacta y expone un texto expositivo o informe citando las fuentes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Investigar para explicar',
    'Estudio del texto expositivo y la investigación escolar con la redacción y exposición de un informe citando fuentes confiables.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Defender ideas con razones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='El texto argumentativo y el ensayo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Planteamos un tema polémico cercano (el uso del celular en clase, el cuidado del medio ambiente, las redes sociales). Los estudiantes opinan a favor y en contra y notan que no basta con afirmar: hay que dar razones que convenzan. Analizamos un breve artículo de opinión y descubrimos cómo el autor defiende su postura con argumentos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el TEXTO ARGUMENTATIVO: su estructura (TESIS, ARGUMENTOS, CONTRAARGUMENTOS y CONCLUSIÓN) y los TIPOS DE ARGUMENTOS (de autoridad, de ejemplo, de datos, de causa). Identificamos las FALACIAS más comunes y los CONECTORES argumentativos. Presentamos el ENSAYO y el ARTÍCULO DE OPINIÓN como géneros argumentativos y la diferencia entre hecho y opinión. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes eligen un tema del contexto social, formulan una tesis y redactan un texto argumentativo o un breve ensayo con argumentos sólidos, un contraargumento y una conclusión, usando conectores. Revisan el texto de un compañero verificando la fuerza de los argumentos y la ausencia de falacias, y publican los textos en un mural o blog del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la argumentación y el ensayo? ¿Cómo lo aprendí? ¿Por qué un buen argumento es más fuerte que una simple opinión? ¿Cómo reconozco una falacia? ¿Para qué me sirve argumentar con respeto en la vida y la democracia? Valoramos el diálogo argumentado y el respeto por las ideas distintas a las mías. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Argumenta con respeto, valora las ideas distintas a las propias y asume el diálogo argumentado como práctica democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del texto argumentativo, los tipos de argumentos, las falacias y los géneros del ensayo y el artículo de opinión.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Formula una tesis y produce un texto argumentativo o ensayo con argumentos sólidos, contraargumento, conclusión y conectores.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Defender ideas con razones',
    'Estudio del texto argumentativo y el ensayo con la producción de un texto de opinión con tesis, argumentos y conectores.',
    'productiva', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La música de las palabras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='El género lírico y la versificación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos y escuchamos poemas y coplas (también una canción conocida) y conversamos sobre lo que sentimos y sobre cómo "suenan". Los estudiantes marcan dónde rima y dónde hay un ritmo, e identifican imágenes que les llaman la atención. Recuperan lo aprendido de poesía en 1° y descubren que el poeta trabaja la forma del verso con cuidado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Profundizamos el GÉNERO LÍRICO y la voz poética (yo lírico). Estudiamos el VERSO, la ESTROFA y los poemas de forma fija (soneto, copla, décima), y la MÉTRICA: medida del verso, sinalefa, RIMA consonante y asonante y ritmo. Repasamos y ampliamos las FIGURAS LITERARIAS (metáfora, símil, hipérbole, personificación, anáfora, antítesis, metonimia) y el lenguaje connotativo, con poesía boliviana e hispanoamericana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un poema identificando el yo lírico, la medida y la rima de los versos y las figuras literarias. Luego crean su propio poema o copla sobre un tema de su entorno aplicando al menos dos figuras literarias, lo leen de forma expresiva ante el curso y participan en un recital o una antología poética del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la poesía y la versificación? ¿Cómo lo aprendí? ¿Cómo logra el poeta transmitir emociones con la forma del verso? ¿Qué figura literaria me gustó más usar y por qué? ¿Para qué me sirve la poesía en mi vida? Valoramos la poesía como expresión de la sensibilidad y la identidad de los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Aprecia la poesía como expresión estética y de identidad, disfruta de la creación poética y participa con sensibilidad en la lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el género lírico, la métrica, la rima y las figuras literarias y el lenguaje connotativo de la poesía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza la versificación y las figuras de un poema y crea y lee expresivamente un poema propio aplicando recursos literarios.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La música de las palabras',
    'Estudio del género lírico, la versificación y las figuras literarias con la creación y lectura expresiva de un poema propio.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Enlazar ideas: la oración compuesta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='La oración compuesta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos dos formas de escribir lo mismo: varias oraciones cortas y sueltas frente a un texto donde las ideas se enlazan con "y", "pero", "porque", "aunque". Los estudiantes leen ambas versiones y notan que la segunda fluye mejor. Recuperan la oración simple de 2° T1 y descubren que se pueden unir proposiciones para expresar relaciones entre ideas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la ORACIÓN COMPUESTA y la PROPOSICIÓN. Estudiamos la COORDINACIÓN (copulativas, adversativas, disyuntivas) y la YUXTAPOSICIÓN, e introducimos la SUBORDINACIÓN (sustantivas, adjetivas y adverbiales: noción) con sus nexos. Relacionamos los CONECTORES con las relaciones lógicas (adición, oposición, causa, condición) y vemos cómo la oración compuesta da COHESIÓN al texto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes identifican y clasifican oraciones compuestas en textos reales y transforman series de oraciones simples en oraciones compuestas usando los conectores adecuados. Reescriben un párrafo propio enlazando mejor las ideas con coordinación y subordinación, y comparan la versión inicial con la mejorada, presentando el resultado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración compuesta y los conectores? ¿Cómo lo aprendí? ¿Por qué enlazar bien las ideas hace que mi texto se entienda mejor? ¿Qué conector me cuesta usar y cómo lo practico? ¿Dónde noto la diferencia entre coordinar y subordinar? Valoramos la sintaxis como herramienta para expresar el pensamiento con cohesión y claridad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra cuidado y precisión al enlazar ideas y valora la cohesión textual como medio para comunicar con claridad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la oración compuesta por coordinación, yuxtaposición y subordinación y la relación de los conectores con la cohesión.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Identifica y clasifica oraciones compuestas y enlaza proposiciones con los conectores adecuados para dar cohesión a sus textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Enlazar ideas: la oración compuesta',
    'Estudio de la oración compuesta y los conectores con la transformación de oraciones simples y la mejora de la cohesión de textos propios.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '2°' AND c.trimestre = 2;

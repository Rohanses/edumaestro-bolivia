-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2p — Primaria · 6° Grado · Trimestre 3 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- CIERRE DE PRIMARIA — consolidación y preparación a la secundaria:
--   literatura y géneros, argumentación y periódico escolar ·
--   operaciones combinadas, círculo/simetría y plano cartesiano ·
--   universo, ciencia-tecnología y vida saludable del adolescente ·
--   historia de la humanidad, mundo del trabajo y proyecto de vida
-- 8 objetivos · 12 contenidos · 12 secuencias · 48 momentos
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes × 4 áreas = 8 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','6°',3,1,
 'Aprecia las obras literarias y sus géneros, produce textos argumentativos para defender sus ideas y desarrolla un proyecto comunicativo integrador, mediante la lectura crítica y la escritura creativa, para fortalecer la comunicación y el pensamiento crítico al concluir la primaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en apreciación literaria, argumentación y proyecto comunicativo. Verbo: Aprecia, produce y desarrolla.'),
('Primaria','Comunicación y Lenguajes','6°',3,1,
 'Reconoce los géneros literarios y la literatura boliviana, argumenta con razones y conectores, y participa en la producción de un periódico escolar, valorando la lengua como medio de expresión, pensamiento crítico e identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en literatura, argumentación y trabajo colaborativo. Verbo: Reconoce y argumenta.'),

-- MATEMÁTICA
('Primaria','Matemática','6°',3,1,
 'Resuelve operaciones combinadas y problemas de varios pasos, reconoce la circunferencia, el círculo y la simetría, y se inicia en el plano cartesiano y el álgebra, aplicándolos a situaciones reales, para consolidar el razonamiento matemático y prepararse para la secundaria.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en operaciones combinadas, geometría del círculo y plano cartesiano. Verbo: Resuelve y reconoce.'),
('Primaria','Matemática','6°',3,1,
 'Aplica la jerarquía de operaciones y la resolución de problemas, calcula el perímetro y el área del círculo y trabaja la simetría, y ubica puntos en el plano cartesiano resolviendo ecuaciones sencillas, desarrollando el pensamiento lógico y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación geométrica e iniciación algebraica. Verbo: Aplica y ubica.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',3,1,
 'Comprende el universo y la exploración del espacio, valora los avances de la ciencia y la tecnología, y asume hábitos de vida saludable propios de la adolescencia, para desarrollar la curiosidad científica y el autocuidado al concluir la primaria.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: énfasis en universo, ciencia-tecnología y vida saludable. Verbo: Comprende y valora.'),
('Primaria','Ciencias Naturales','6°',3,1,
 'Investiga el universo y la tecnología espacial, analiza los aportes de la ciencia y la tecnología a la comunidad, y promueve el cuidado integral de su cuerpo en la adolescencia, relacionando la ciencia con la vida, la innovación y la salud.',
 2, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante B: énfasis en investigación científica y autocuidado adolescente. Verbo: Investiga y promueve.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',3,1,
 'Reconoce las grandes etapas de la historia de la humanidad, comprende el mundo del trabajo y la economía, y elabora su proyecto de vida como ciudadano responsable, para proyectarse hacia la secundaria con identidad, valores y compromiso con su comunidad.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación productiva territorial'],
 'Variante A: énfasis en historia universal, mundo del trabajo y proyecto de vida. Verbo: Reconoce y elabora.'),
('Primaria','Ciencias Sociales','6°',3,1,
 'Investiga las etapas de la historia humana y el mundo del trabajo, y construye su proyecto de vida y su rol como ciudadano del mundo, vinculando el pasado, el presente y el futuro para asumir con responsabilidad el paso a la secundaria.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación productiva territorial'],
 'Variante B: énfasis en investigación histórica y proyección personal. Verbo: Investiga y construye.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','6°',3,
 'La literatura y sus géneros',
 'La literatura como arte de la palabra. Los géneros literarios: NARRATIVO (cuento, novela, leyenda), LÍRICO (poesía) y DRAMÁTICO (teatro). Características de cada género. La literatura boliviana y sus autores (Oscar Alfaro, Yolanda Bedregal, Adela Zamudio). La apreciación literaria: identificar el tema, el mensaje y los recursos. El gusto por la lectura como fuente de disfrute y conocimiento.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','6°',3,
 'El texto argumentativo: opinar con argumentos',
 'La opinión y el argumento. La estructura del texto argumentativo: TESIS (lo que pienso), ARGUMENTOS (razones que lo sostienen) y CONCLUSIÓN. Los conectores argumentativos (porque, por eso, sin embargo, en conclusión). La diferencia entre hecho y opinión. El debate: defender una postura escuchando a los demás con respeto. La escritura de un texto de opinión sobre un tema de interés.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','6°',3,
 'Proyecto comunicativo: el periódico escolar',
 'El periódico como medio de comunicación. Sus secciones: noticias, entrevista, opinión, cultura, deportes y pasatiempos. Los roles del equipo: redactores, editores, ilustradores. La planificación, la redacción, la revisión y la edición de un periódico. La integración de los textos aprendidos (noticia, entrevista, opinión). La comunicación al servicio de la comunidad escolar.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','6°',3,
 'Operaciones combinadas y resolución de problemas',
 'La jerarquía de las operaciones: primero los paréntesis, luego la multiplicación y división, después la suma y la resta. Operaciones combinadas con números naturales, fracciones y decimales. La estimación y la verificación. La resolución de problemas de varios pasos del contexto productivo y cotidiano. Estrategias: comprender, planificar, resolver y comprobar. El cálculo mental y la calculadora como apoyo.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',3,
 'Circunferencia, círculo y simetría',
 'La circunferencia y el círculo: el centro, el radio y el diámetro. La relación entre el diámetro y la circunferencia (el número pi, π ≈ 3,14). El perímetro (longitud de la circunferencia) y el área del círculo de forma sencilla. La simetría: el eje de simetría y las figuras simétricas. Las transformaciones: traslación y reflexión. La geometría en el arte, la naturaleza y los tejidos bolivianos.',
 3, 4, 'Educación productiva', ''),
('Primaria','Matemática','6°',3,
 'El plano cartesiano y la iniciación al álgebra',
 'El plano cartesiano: los ejes (horizontal y vertical) y el origen. Las coordenadas de un punto (par ordenado). Ubicación y lectura de puntos en el plano. Las expresiones algebraicas sencillas y la incógnita. Las ecuaciones de primer grado simples (x + 5 = 12; 2x = 10). La traducción del lenguaje común al lenguaje matemático. La preparación para el álgebra de la secundaria.',
 5, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',3,
 'El universo y la exploración del espacio',
 'El universo: las galaxias, las estrellas y el sistema solar. El Sol y los planetas. Las distancias en el espacio. La Luna y los eclipses. La exploración del espacio: telescopios, satélites, naves y estaciones espaciales. Bolivia y el espacio: el satélite Túpac Katari. La astronomía en la cosmovisión andina (la Cruz del Sur/Chakana). La curiosidad por conocer el cosmos.',
 1, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','6°',3,
 'Ciencia, tecnología e innovación',
 'La ciencia como forma de conocer el mundo y el método científico (observar, preguntar, experimentar, concluir). La tecnología y los inventos que cambiaron la vida (la rueda, la imprenta, la electricidad, internet). La tecnología en la vida cotidiana y en el trabajo de la comunidad. La innovación para resolver problemas. La tecnología responsable y apropiada. Los aportes de los científicos y la ciencia boliviana.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','6°',3,
 'Vida saludable del adolescente',
 'Los cambios de la pubertad y la adolescencia: físicos, emocionales y sociales. El cuidado y respeto del propio cuerpo. La alimentación equilibrada y la actividad física en la adolescencia. La salud emocional: las emociones, la autoestima y el manejo del estrés. La prevención de conductas de riesgo (el cuidado frente a sustancias dañinas). La importancia de hablar con adultos de confianza.',
 5, 4, 'Educación inclusiva', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',3,
 'La historia de la humanidad',
 'Las grandes etapas de la historia: la PREHISTORIA (de los primeros seres humanos a la escritura), la EDAD ANTIGUA (las primeras civilizaciones y el origen de la escritura), la EDAD MEDIA, la EDAD MODERNA (el encuentro de dos mundos) y la EDAD CONTEMPORÁNEA (las revoluciones y el mundo actual). La línea de tiempo de la humanidad. Los grandes inventos y cambios. La ubicación de la historia de Bolivia en la historia mundial.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','6°',3,
 'El mundo del trabajo y la economía',
 'El trabajo como actividad humana que transforma el mundo. Los sectores económicos y las profesiones y oficios. La economía: producción, distribución y consumo. El emprendimiento y el trabajo cooperativo. El dinero, el ahorro y el consumo responsable. El trabajo digno y los derechos laborales (nociones). La tecnología y los trabajos del futuro. La orientación vocacional inicial.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','6°',3,
 'Mi proyecto de vida y mi rol en el mundo',
 'El autoconocimiento: mis gustos, habilidades y valores. Las metas y los sueños a corto y largo plazo. El proyecto de vida: estudiar, crecer y aportar a la comunidad. El paso a la secundaria: expectativas y compromisos. El rol como ciudadano responsable de Bolivia y del mundo. Los desafíos del futuro (medio ambiente, tecnología, convivencia). El compromiso con la familia, la comunidad y la Madre Tierra.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El club de lectura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='La literatura y sus géneros';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra presenta tres textos cortos: un cuento, un poema y un fragmento de teatro de autores bolivianos. Los estudiantes los leen y comparan: ¿En qué se diferencian? ¿Cuál cuenta una historia, cuál expresa sentimientos, cuál es para actuar? Recogemos sus impresiones sobre cada tipo de texto literario. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que la LITERATURA es el arte de la palabra y tiene tres GÉNEROS: el NARRATIVO (cuenta historias: cuento, novela, leyenda), el LÍRICO (expresa sentimientos: la poesía) y el DRAMÁTICO (para representar: el teatro). Conocemos autores de la LITERATURA BOLIVIANA (Oscar Alfaro, Yolanda Bedregal, Adela Zamudio). Aprendemos a apreciar una obra: su tema, su mensaje y sus recursos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Formamos el "Club de lectura del 6°": en grupos, cada uno elige una obra de un género literario boliviano, la lee y prepara una presentación con el autor, el género, el tema, el mensaje y por qué la recomienda. Cada estudiante escribe una reseña breve de su obra favorita. Compartimos las recomendaciones en una cartelera de lectura. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura y sus géneros? ¿Cómo lo aprendí? ¿Qué género me gusta más y por qué? ¿Qué autor boliviano quiero seguir leyendo? Valoramos la literatura como fuente de disfrute, conocimiento e identidad cultural. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de la lectura literaria, valora la literatura boliviana y respeta los gustos y opiniones de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce los géneros literarios (narrativo, lírico, dramático) y a los autores de la literatura boliviana.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Identifica el género de una obra, aprecia su tema y mensaje y escribe una reseña recomendándola.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El club de lectura',
    'Lectura y apreciación de obras de los géneros literarios bolivianos con reseñas y una cartelera de recomendaciones.',
    'cultural', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "El gran debate"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='El texto argumentativo: opinar con argumentos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra plantea un tema polémico y cercano ("¿Debería haber más áreas verdes en la escuela?"). Los estudiantes dan su opinión y notamos que algunos están a favor y otros en contra. Conversamos: ¿cómo convencemos a los demás? ¿basta con decir "porque sí"? Despertamos la necesidad de dar buenas razones. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos el TEXTO ARGUMENTATIVO: la TESIS (lo que pienso), los ARGUMENTOS (las razones que la sostienen, con ejemplos o datos) y la CONCLUSIÓN. Conocemos los CONECTORES argumentativos (porque, por eso, sin embargo, en conclusión). Distinguimos el HECHO (verificable) de la OPINIÓN. Aprendemos las reglas del DEBATE: defender mi postura escuchando con respeto a los demás. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Organizamos "El gran debate": la clase se divide en dos posturas sobre un tema. Cada equipo prepara su tesis y 3 argumentos con conectores. Realizamos el debate por turnos, con respeto. Después, cada estudiante escribe individualmente un texto de opinión sobre el tema con tesis, argumentos y conclusión. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre argumentar y debatir? ¿Cómo lo aprendí? ¿Por qué es importante dar razones y no solo opinar? ¿Cómo me sentí al escuchar otras posturas? Valoramos el diálogo respetuoso y la argumentación como formas de convivir y decidir. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Defiende sus ideas con respeto, escucha las posturas diferentes y valora el diálogo como forma de convivencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del texto argumentativo (tesis, argumentos, conclusión) y la diferencia entre hecho y opinión.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Participa en un debate con argumentos y conectores y escribe un texto de opinión estructurado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El gran debate',
    'Debate con argumentos y conectores sobre un tema de interés y escritura de un texto de opinión estructurado.',
    'investigativa', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Nuestro periódico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='Proyecto comunicativo: el periódico escolar';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra trae periódicos y exploramos sus secciones (noticias, entrevista, opinión, cultura, deportes, pasatiempos). Los estudiantes identifican qué tipo de texto hay en cada una. Proponemos el reto: crear el periódico del 6° para despedir la primaria. Conversamos sobre qué queremos contar a la comunidad escolar. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos cómo se hace un PERIÓDICO: sus SECCIONES y los ROLES del equipo (redactores, editores, ilustradores). Repasamos los textos que ya sabemos producir: la NOTICIA (qué, quién, cuándo, dónde), la ENTREVISTA y el texto de OPINIÓN. Aprendemos el proceso: planificar, redactar, revisar y editar. Organizamos los equipos y las secciones del periódico. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Producimos "Nuestro periódico": cada equipo elabora su sección (noticias de la escuela, una entrevista a alguien de la unidad educativa, una página de opinión, cultura/deportes y pasatiempos). Los editores revisan y arman el periódico en hojas grandes o digital. Lo publicamos y lo compartimos con toda la escuela. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Presentamos el periódico. Reflexionamos al cerrar la primaria: ¿Qué aprendí al crear el periódico? ¿Cómo lo aprendí trabajando en equipo? ¿Qué texto me costó más? ¿Cómo usamos todo lo aprendido en Comunicación? Valoramos la comunicación al servicio de la comunidad y el trabajo colaborativo. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Trabaja con responsabilidad y colaboración en el equipo y valora la comunicación al servicio de la comunidad escolar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce las secciones y roles de un periódico y los tipos de texto periodístico (noticia, entrevista, opinión).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Produce, revisa y edita una sección del periódico escolar integrando los textos aprendidos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Nuestro periódico',
    'Proyecto integrador de producción de un periódico escolar con noticias, entrevista y opinión para cerrar la primaria.',
    'productiva', 4, 'mixto', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Desafíos matemáticos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=3 AND titulo='Operaciones combinadas y resolución de problemas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Planteamos una operación como 2 + 3 × 4 y cada uno la resuelve. Comparamos: ¡salen resultados distintos! Conversamos: ¿qué operación va primero? Mostramos un problema real de varios pasos (una compra con descuento) y vemos que necesitamos un orden para resolver. Despertamos la jerarquía de operaciones. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos la JERARQUÍA DE LAS OPERACIONES: primero los PARÉNTESIS, luego la MULTIPLICACIÓN y DIVISIÓN, y al final la SUMA y la RESTA. Practicamos OPERACIONES COMBINADAS con naturales, fracciones y decimales. Aprendemos a resolver PROBLEMAS de varios pasos con la estrategia: comprender, planificar, resolver y comprobar, estimando para verificar. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "Desafíos matemáticos", por equipos resuelven una serie de operaciones combinadas y problemas de varios pasos del contexto (presupuestos, producción, recetas) aplicando la jerarquía y comprobando. Cada estudiante crea un problema de varios pasos de su vida y lo resuelve. Cerramos con un torneo de cálculo por equipos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las operaciones combinadas y los problemas? ¿Cómo lo aprendí? ¿Por qué es importante el orden de las operaciones? ¿Qué estrategia me ayuda a resolver problemas? Valoramos el razonamiento ordenado para la secundaria. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Demuestra orden, perseverancia y confianza al resolver, y comparte sus estrategias con el grupo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la jerarquía de las operaciones y las estrategias de resolución de problemas de varios pasos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve operaciones combinadas respetando la jerarquía y problemas de varios pasos comprobando el resultado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Desafíos matemáticos',
    'Operaciones combinadas con jerarquía y resolución de problemas de varios pasos en un torneo de cálculo.',
    'ludica', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "El arte de la geometría"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=3 AND titulo='Circunferencia, círculo y simetría';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Observamos objetos redondos (platos, ruedas, monedas) y figuras simétricas (mariposas, tejidos andinos, la wiphala). Los estudiantes dibujan círculos con un compás o un hilo. Medimos el contorno de un objeto redondo con una cuerda y su diámetro. Conversamos: ¿cuántas veces cabe el diámetro en el contorno? Despertamos la idea de pi y la simetría. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos la CIRCUNFERENCIA y el CÍRCULO: el CENTRO, el RADIO y el DIÁMETRO. Descubrimos el número PI (π ≈ 3,14) como la relación entre la circunferencia y el diámetro, y calculamos el PERÍMETRO (π × diámetro) y el ÁREA del círculo de forma sencilla. Aprendemos la SIMETRÍA (eje de simetría, figuras simétricas) y las TRANSFORMACIONES (traslación y reflexión), presentes en el arte y los tejidos bolivianos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El arte de la geometría", los estudiantes calculan el perímetro y el área de círculos de distintos tamaños. Luego crean un diseño artístico con simetría inspirado en los tejidos o cerámicas bolivianas, usando ejes de simetría, traslaciones y reflexiones, y círculos. Exponemos los diseños geométricos en una galería. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el círculo y la simetría? ¿Cómo lo aprendí? ¿Qué es el número pi? ¿Dónde veo simetría en la naturaleza y el arte boliviano? Valoramos la unión entre la matemática, el arte y nuestra cultura. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Aprecia la relación entre la geometría, el arte y la cultura boliviana y trabaja con precisión y creatividad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce los elementos del círculo, el número pi y la simetría con sus transformaciones (traslación y reflexión).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Calcula el perímetro y el área del círculo y crea un diseño con simetría y transformaciones geométricas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte de la geometría',
    'Cálculo del perímetro y área del círculo y creación de diseños con simetría inspirados en el arte boliviano.',
    'creativa', 4, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Exploradores del plano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=3 AND titulo='El plano cartesiano y la iniciación al álgebra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Jugamos a la "batalla naval" sencilla o a ubicar tesoros en una cuadrícula con filas y columnas. Para encontrar un punto necesitamos dos datos. Conversamos: ¿cómo decimos exactamente dónde está algo en el plano? Despertamos la idea de las coordenadas. Luego planteamos una adivinanza numérica ("pienso un número, le sumo 5 y da 12"). (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos el PLANO CARTESIANO: el eje horizontal y el vertical y el origen. Cada punto tiene COORDENADAS (un par ordenado de números). Aprendemos a ubicar y leer puntos. Iniciamos el ÁLGEBRA: usamos una letra para la INCÓGNITA y resolvemos ECUACIONES sencillas (x + 5 = 12, 2x = 10). Aprendemos a traducir el lenguaje común al matemático, preparándonos para la secundaria. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "Exploradores del plano", cada estudiante ubica puntos en el plano cartesiano siguiendo coordenadas y, al unirlos, descubre o dibuja una figura. Luego resuelven ecuaciones sencillas hallando la incógnita y traducen frases a expresiones matemáticas ("el doble de un número"). Crean un reto de coordenadas o una ecuación para un compañero. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos cerrando la primaria: ¿Qué aprendí sobre el plano cartesiano y las ecuaciones? ¿Cómo lo aprendí? ¿Para qué sirven las coordenadas en la vida real (mapas, GPS)? ¿Cómo me preparo para el álgebra de la secundaria? Valoramos lo aprendido y el reto que viene. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra confianza y curiosidad ante los nuevos conceptos y valora su utilidad como preparación para la secundaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el plano cartesiano, las coordenadas de un punto y la noción de incógnita en ecuaciones sencillas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Ubica y lee puntos en el plano cartesiano y resuelve ecuaciones simples traduciendo del lenguaje común.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploradores del plano',
    'Ubicación de puntos en el plano cartesiano y resolución de ecuaciones simples como preparación al álgebra.',
    'investigativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Exploradores del universo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=3 AND titulo='El universo y la exploración del espacio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Observamos imágenes del universo (galaxias, planetas, naves espaciales) y del satélite boliviano Túpac Katari. Conversamos: ¿Qué hay más allá de la Tierra? ¿Cómo estudiamos el espacio? ¿Sabían que Bolivia tiene un satélite? Recogemos las preguntas y el asombro de los estudiantes por el cosmos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos sobre el UNIVERSO: las GALAXIAS, las ESTRELLAS y nuestro SISTEMA SOLAR. Conocemos las enormes DISTANCIAS del espacio, la LUNA y los ECLIPSES. Estudiamos la EXPLORACIÓN ESPACIAL: telescopios, satélites, naves y estaciones; y el satélite boliviano TÚPAC KATARI y para qué sirve. Conocemos la astronomía en la cosmovisión andina (la Cruz del Sur, la Chakana). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Exploradores del universo", en grupos elaboran una maqueta o infografía del universo y el sistema solar, o investigan un tema (la exploración espacial, el satélite Túpac Katari, los eclipses). Cada estudiante elabora una ficha de un cuerpo celeste o un dato asombroso del espacio. Compartimos en una "feria del cosmos". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el universo y la exploración del espacio? ¿Cómo lo aprendí? ¿Qué me asombra más del cosmos? ¿Qué aporta el satélite Túpac Katari a Bolivia? Valoramos la ciencia y los saberes ancestrales sobre el cielo. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra asombro y curiosidad por el universo y valora la ciencia y los saberes ancestrales sobre el cosmos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Conoce el universo, el sistema solar, los eclipses y la exploración del espacio, incluido el satélite Túpac Katari.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora una maqueta o infografía del universo e investiga un tema de la exploración espacial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploradores del universo',
    'Estudio del universo y la exploración del espacio con maquetas e infografías y una feria del cosmos.',
    'investigativa', 4, 'mixto', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Inventores e innovadores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=3 AND titulo='Ciencia, tecnología e innovación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Qué inventos usamos cada día? ¿Cómo sería la vida sin electricidad o sin internet? Los estudiantes nombran inventos y tecnologías. Mostramos cómo algunos cambiaron la historia (la rueda, la imprenta, el celular). Despertamos el interés por la ciencia y la tecnología. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la CIENCIA conoce el mundo con el MÉTODO CIENTÍFICO (observar, preguntar, experimentar, concluir) y que la TECNOLOGÍA usa ese conocimiento para crear INVENTOS que resuelven problemas. Conocemos grandes inventos que cambiaron la vida y la tecnología en la comunidad. Aprendemos sobre la INNOVACIÓN y la tecnología responsable y apropiada, y los aportes de la ciencia boliviana. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Somos "Inventores e innovadores": en grupos, identifican un problema de su comunidad o escuela y diseñan (en plano o maqueta) un invento o solución tecnológica sencilla, explicando cómo funciona y a quién ayuda. Aplican los pasos del método científico en una idea. Presentamos los inventos en una "feria de la innovación". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ciencia, la tecnología y la innovación? ¿Cómo lo aprendí? ¿Cómo puede la tecnología ayudar a mi comunidad? ¿Qué me gustaría inventar? Valoramos la ciencia y el ingenio al servicio de las personas y el cuidado del planeta. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la ciencia y la tecnología al servicio de las personas y muestra creatividad y compromiso con su comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende el método científico, el papel de la tecnología y los inventos y la importancia de la innovación responsable.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Diseña un invento o solución tecnológica sencilla para un problema de su comunidad aplicando el método científico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Inventores e innovadores',
    'Diseño de un invento o solución tecnológica para un problema de la comunidad en una feria de la innovación.',
    'productiva', 4, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Creciendo sanos y fuertes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=3 AND titulo='Vida saludable del adolescente';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos con respeto y confianza: ¿Qué cambios notan en su cuerpo y sus emociones a esta edad? ¿Es normal sentirse diferente? La maestra crea un ambiente de respeto para hablar de los cambios de crecer. Recogemos dudas e inquietudes de forma anónima en una cajita de preguntas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos sobre la PUBERTAD y la ADOLESCENCIA: los cambios FÍSICOS, EMOCIONALES y SOCIALES, que son normales y parte de crecer. Aprendemos el CUIDADO y RESPETO del propio cuerpo, la ALIMENTACIÓN equilibrada y la ACTIVIDAD FÍSICA. Conocemos la SALUD EMOCIONAL (las emociones, la autoestima, manejar el estrés), la PREVENCIÓN de conductas de riesgo y la importancia de hablar con adultos de confianza. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como cierre, cada estudiante elabora su "plan de vida saludable" para la adolescencia: metas de alimentación, ejercicio, descanso, higiene y cuidado emocional. En grupos crean carteles sobre un hábito saludable o sobre cómo cuidar las emociones y pedir ayuda. Respondemos juntos, con respeto, las dudas de la cajita de preguntas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos al cerrar la primaria: ¿Qué aprendí sobre cuidar mi cuerpo y mis emociones en la adolescencia? ¿Cómo lo aprendí? ¿Qué hábito voy a cuidar más? ¿A quién puedo pedir ayuda si lo necesito? Valoramos el respeto por nuestro cuerpo y el autocuidado al crecer. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora y respeta su cuerpo y sus emociones, asume el autocuidado y muestra una actitud positiva ante los cambios de crecer.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende los cambios de la pubertad y los pilares de la vida saludable: alimentación, actividad física y salud emocional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora un plan personal de vida saludable y participa en la creación de mensajes de autocuidado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Creciendo sanos y fuertes',
    'Estudio de los cambios de la pubertad y la vida saludable con un plan personal de autocuidado.',
    'creativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "La gran línea del tiempo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='La historia de la humanidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de distintas épocas: cavernícolas, pirámides de Egipto, castillos medievales, máquinas modernas, el mundo digital. Los estudiantes intentan ordenarlas de la más antigua a la más reciente. Conversamos: ¿cómo ha cambiado la vida de la humanidad a lo largo del tiempo? Despertamos la idea de las etapas históricas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos las grandes ETAPAS de la HISTORIA: la PREHISTORIA (de los primeros humanos a la escritura), la EDAD ANTIGUA (las primeras civilizaciones y la escritura), la EDAD MEDIA, la EDAD MODERNA (el encuentro de dos mundos) y la EDAD CONTEMPORÁNEA (las revoluciones y el mundo actual). Vemos los grandes inventos y cambios de cada etapa y ubicamos la historia de Bolivia dentro de la historia mundial. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos entre todos "La gran línea del tiempo de la humanidad" en una tira larga en la pared: cada grupo se encarga de una etapa, con sus características, inventos y un dibujo. Ubicamos también hechos de la historia de Bolivia (Tiwanaku, la Colonia, la Independencia) en la línea mundial. Cada estudiante elige el hecho que más le impactó. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la historia de la humanidad? ¿Cómo lo aprendí? ¿Qué etapa me parece más interesante? ¿Cómo se relaciona la historia de Bolivia con la del mundo? Valoramos conocer nuestro pasado para comprender el presente y construir el futuro. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la historia de la humanidad como herencia común y muestra interés por comprender el pasado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce las grandes etapas de la historia y ubica la historia de Bolivia dentro de la historia mundial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo de la humanidad ubicando etapas, inventos y hechos de la historia de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La gran línea del tiempo',
    'Construcción de una línea de tiempo de la historia de la humanidad ubicando la historia de Bolivia en ella.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Exploramos las profesiones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='El mundo del trabajo y la economía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿Qué te gustaría ser cuando seas grande? ¿Qué trabajos conoces? ¿De dónde viene el dinero de una familia? Los estudiantes comparten sus sueños y los trabajos de su entorno. Despertamos el interés por el mundo del trabajo y la economía. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que el TRABAJO transforma el mundo y que hay muchas PROFESIONES y OFICIOS y SECTORES económicos. Conocemos la ECONOMÍA: producción, distribución y consumo. Aprendemos sobre el EMPRENDIMIENTO y el trabajo cooperativo, el DINERO, el AHORRO y el consumo responsable. Conocemos el trabajo digno y los derechos laborales (nociones) y cómo la tecnología crea nuevos trabajos del futuro. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En "Exploramos las profesiones", cada estudiante investiga una profesión u oficio que le interese (qué hace, qué se necesita estudiar, cómo ayuda a la sociedad) y la presenta. En grupos diseñan una pequeña idea de emprendimiento para la comunidad (un producto o servicio) con su plan sencillo. Hacemos una "feria de profesiones y emprendimientos". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el mundo del trabajo y la economía? ¿Cómo lo aprendí? ¿Qué profesión me llama la atención y por qué? ¿Cómo puedo aportar a mi comunidad con mi trabajo futuro? Valoramos el trabajo digno y el emprendimiento al servicio del bien común. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora el trabajo digno y el emprendimiento como aportes a la comunidad y muestra interés por su futuro vocacional.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende el mundo del trabajo, las profesiones, los conceptos básicos de la economía y el emprendimiento.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga una profesión y diseña una idea de emprendimiento sencilla para su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploramos las profesiones',
    'Investigación de profesiones y diseño de una idea de emprendimiento en una feria de profesiones del aula.',
    'productiva', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Mi proyecto de vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='Mi proyecto de vida y mi rol en el mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Cerca de terminar la primaria, conversamos: ¿Cómo me siento al pasar a la secundaria? ¿Qué sueño para mi futuro? ¿En qué soy bueno? Los estudiantes comparten sus sentimientos y expectativas. Creamos un ambiente de confianza para pensar en quiénes somos y quiénes queremos ser. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos qué es un PROYECTO DE VIDA: conocerme (mis GUSTOS, HABILIDADES y VALORES), ponerme METAS a corto y largo plazo, y trazar un camino para estudiar, crecer y aportar a la comunidad. Hablamos del paso a la SECUNDARIA con expectativas y compromisos, de mi rol como CIUDADANO responsable de Bolivia y del mundo, y de los DESAFÍOS del futuro (ambiente, tecnología, convivencia). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada estudiante elabora "Mi proyecto de vida": un trabajo personal con sus gustos, habilidades y valores, sus metas para la secundaria y el futuro, y un compromiso con su familia, su comunidad y la Madre Tierra. Puede incluir un dibujo o "carta a mi yo del futuro". Compartimos, quienes lo deseen, su proyecto en una ronda de cierre de la primaria. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerramos la primaria reflexionando: ¿Qué aprendí sobre mí y mi proyecto de vida? ¿Cómo lo aprendí? ¿Qué clase de persona y ciudadano quiero ser? ¿Qué me llevo de la primaria? Valoramos todo lo aprendido y miramos con esperanza y compromiso el camino que viene. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reflexiona sobre sí mismo con autoestima, asume compromisos con su comunidad y enfrenta con esperanza el paso a la secundaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende qué es un proyecto de vida, el valor del autoconocimiento, las metas y su rol como ciudadano del mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora su proyecto de vida con sus gustos, habilidades, metas y compromisos con la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi proyecto de vida',
    'Elaboración del proyecto de vida personal con metas y compromisos como cierre de la primaria y paso a la secundaria.',
    'cultural', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 6 T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '6°' AND c.trimestre = 3;

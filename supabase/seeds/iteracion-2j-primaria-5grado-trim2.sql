-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2j — Primaria · 5° Grado · Trimestre 2 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 5° T1: poesía/teatro/ortografía · operaciones con
--   fracciones y decimales, geometría y medidas · materia-química,
--   energía-electricidad y Tierra-universo · Guerra del Pacífico,
--   Guerra del Chaco/Revolución 1952 y dictaduras-democracia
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
('Primaria','Comunicación y Lenguajes','5°',2,1,
 'Lee, disfruta y produce textos literarios —poesía y teatro— reconociendo sus recursos expresivos, y aplica las normas de acentuación y el análisis de la oración para escribir con corrección, fortaleciendo la sensibilidad estética y la comunicación cuidada en la vida escolar y comunitaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en creación literaria y corrección lingüística. Verbo: Lee, disfruta y produce.'),
('Primaria','Comunicación y Lenguajes','5°',2,1,
 'Analiza los recursos de la poesía y la estructura del texto teatral, dramatiza y crea textos literarios propios, y aplica la acentuación y el análisis morfosintáctico de la oración, valorando la lengua como medio de expresión artística e identidad cultural boliviana.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis literario y reflexión gramatical. Verbo: Analiza y crea.'),

-- MATEMÁTICA
('Primaria','Matemática','5°',2,1,
 'Resuelve operaciones con fracciones y números decimales, calcula el perímetro y el área de figuras planas y maneja el sistema métrico decimal con sus conversiones, aplicándolos a situaciones de la vida productiva y comunitaria, para fortalecer el razonamiento matemático y la resolución de problemas.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en operaciones, geometría y medida aplicadas. Verbo: Resuelve y calcula.'),
('Primaria','Matemática','5°',2,1,
 'Aplica las operaciones con fracciones y decimales, las propiedades de las figuras planas y las unidades del sistema métrico decimal en la resolución de problemas del entorno, desarrollando el cálculo, la estimación y la autonomía matemática con sentido productivo.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación y resolución de problemas geométricos y de medida. Verbo: Aplica.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',2,1,
 'Investiga las propiedades y los cambios físicos y químicos de la materia, las formas y transformaciones de la energía incluyendo la electricidad, y la estructura del sistema solar y los movimientos de la Tierra, para comprender los fenómenos naturales y usar responsablemente los recursos.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en materia, energía y astronomía. Verbo: Investiga y comprende.'),
('Primaria','Ciencias Naturales','5°',2,1,
 'Experimenta con los cambios de la materia y los circuitos eléctricos, explica las transformaciones de la energía y los movimientos de la Tierra en el sistema solar, relacionando la ciencia con el cuidado del ambiente y el uso eficiente de la energía en la comunidad.',
 2, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y en aplicación tecnológica y ambiental. Verbo: Experimenta y explica.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',2,1,
 'Comprende los hechos de la historia republicana de Bolivia —la Guerra del Pacífico, la Guerra del Chaco, la Revolución de 1952 y el retorno a la democracia—, para valorar las luchas del pueblo boliviano y fortalecer una identidad crítica y comprometida con la patria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en proceso histórico republicano siglo XIX-XX. Verbo: Comprende y valora.'),
('Primaria','Ciencias Sociales','5°',2,1,
 'Investiga y analiza las guerras y transformaciones de la Bolivia republicana, desde la pérdida del litoral hasta la recuperación de la democracia, vinculando el pasado con el presente para construir una memoria histórica crítica y una ciudadanía responsable.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación histórica y memoria colectiva. Verbo: Investiga y analiza.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','5°',2,
 'El texto literario: la poesía y sus recursos',
 'La poesía como expresión literaria. El verso y la estrofa. La rima (consonante y asonante) y el ritmo. Las figuras literarias: metáfora, símil o comparación, personificación, hipérbole y repetición. El lenguaje connotativo (sentido figurado) frente al denotativo (literal). Lectura expresiva en voz alta. Poesía boliviana y popular (coplas, rondas). Creación de poemas propios sobre la naturaleza, la patria y los sentimientos.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','5°',2,
 'El texto teatral y la dramatización',
 'El texto dramático: escrito para ser representado. Estructura: actos y escenas. Los personajes y el diálogo teatral. Las acotaciones (indicaciones del autor en cursiva o entre paréntesis). El narrador en el teatro. Elementos de la representación: voz, gesto, movimiento, vestuario y escenografía sencilla. El guion teatral. Adaptación de un cuento o leyenda boliviana a obra de teatro y su dramatización en grupo.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','5°',2,
 'Ortografía y análisis de la oración',
 'La sílaba tónica y la acentuación: palabras agudas, graves (llanas) y esdrújulas, y sus reglas de tilde. El hiato y el diptongo. Uso de la tilde diacrítica básica (él/el, tú/tu, sí/si). Reglas ortográficas frecuentes: uso de B/V, C/S/Z, G/J, H. El análisis de la oración: sujeto y predicado, núcleo del sujeto y núcleo del predicado. Signos de puntuación: coma, punto y coma, dos puntos. La corrección como cuidado de la comunicación escrita.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','5°',2,
 'Operaciones con fracciones y números decimales',
 'Suma y resta de fracciones con distinto denominador (mínimo común múltiplo). Multiplicación de fracciones. Fracción de una cantidad (2/3 de 30). Operaciones con números decimales: suma y resta alineando la coma, multiplicación de decimales, y división de un decimal entre un número natural. Relación entre fracciones y decimales (3/4 = 0,75). Resolución de problemas de la vida productiva: recetas, precios, medidas, reparto y producción.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','5°',2,
 'Geometría: figuras planas, perímetro y área',
 'Rectas: paralelas, perpendiculares y secantes. Los ángulos: recto, agudo, obtuso y llano; medición con transportador. Los polígonos: triángulos (según lados y ángulos) y cuadriláteros (cuadrado, rectángulo, rombo, trapecio). El círculo y la circunferencia (radio, diámetro). Perímetro de polígonos. Área del cuadrado, el rectángulo y el triángulo (base × altura ÷ 2). Resolución de problemas de medición de terrenos, aulas y objetos de la comunidad.',
 3, 4, 'Educación productiva', ''),
('Primaria','Matemática','5°',2,
 'El sistema métrico decimal: medidas y conversiones',
 'El sistema métrico decimal. Unidades de LONGITUD (km, m, cm, mm), de MASA (kg, g, t) y de CAPACIDAD (l, ml). Múltiplos y submúltiplos. Conversiones entre unidades (1 m = 100 cm; 1 kg = 1.000 g; 1 l = 1.000 ml). Unidades de SUPERFICIE (m², cm²). Unidades de TIEMPO y su cálculo (horas, minutos, segundos). Estimación y medición real con instrumentos. Resolución de problemas con conversiones del comercio, la construcción y la cocina.',
 5, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',2,
 'La materia: propiedades y cambios físicos y químicos',
 'La materia y sus propiedades (masa, volumen, densidad). Estados de la materia y los cambios de estado. Mezclas homogéneas y heterogéneas; métodos de separación (filtración, decantación, evaporación, imantación). Introducción a átomos y elementos: la materia está formada por partículas muy pequeñas. Cambios FÍSICOS (no cambian la sustancia: romper, derretir, mezclar) y cambios QUÍMICOS (forman una nueva sustancia: oxidación, combustión, fermentación). Ejemplos de la vida cotidiana boliviana.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','5°',2,
 'La energía: electricidad, magnetismo y fuentes',
 'La energía: capacidad de producir cambios. Formas de energía y sus transformaciones. La energía eléctrica: el circuito eléctrico simple (pila, cables, foco, interruptor); conductores y aislantes. El magnetismo: los imanes, polos y la brújula. La relación electricidad-magnetismo. Fuentes de energía renovables (solar, eólica, hídrica) y no renovables (gas, petróleo) en Bolivia. El uso eficiente y responsable de la energía y el ahorro en el hogar y la escuela.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','5°',2,
 'La Tierra y el universo',
 'El universo, las galaxias y las estrellas. El sistema solar: el Sol y los ocho planetas; los planetas rocosos y gaseosos. La Tierra: sus capas (corteza, manto, núcleo) y la atmósfera. Los movimientos de la Tierra: ROTACIÓN (día y noche, 24 horas) y TRASLACIÓN (el año y las estaciones, 365 días). La Luna: sus fases (nueva, creciente, llena, menguante) y los eclipses. La observación del cielo en la cosmovisión andina (la Chakana, las Pléyades/Qutu).',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',2,
 'La Guerra del Pacífico y la pérdida del mar',
 'La Bolivia republicana del siglo XIX: caudillos y dificultades. La Guerra del Pacífico (1879-1884): causas (el salitre y el impuesto de los 10 centavos), la defensa de Calama y Eduardo Abaroa, la pérdida del Litoral y la salida al mar. Consecuencias para Bolivia: país sin costa. El reclamo histórico marítimo y su sentido para los bolivianos. El 23 de marzo, Día del Mar.',
 1, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','5°',2,
 'La Guerra del Chaco y la Revolución de 1952',
 'La Guerra del Chaco (1932-1935) entre Bolivia y Paraguay: causas (territorio y supuesto petróleo), el sufrimiento de los combatientes, las consecuencias y la pérdida territorial. El despertar social tras la guerra. La Revolución Nacional del 9 de abril de 1952: el voto universal (incluido el de mujeres e indígenas), la Reforma Agraria de 1953 (la tierra para quien la trabaja), la nacionalización de las minas (COMIBOL) y la reforma educativa. El protagonismo de obreros, campesinos y mineros.',
 3, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','5°',2,
 'De las dictaduras a la democracia',
 'El periodo de las dictaduras militares en Bolivia (décadas de 1960-1970): la falta de libertades y la resistencia del pueblo. El retorno a la democracia el 10 de octubre de 1982. La recuperación de los derechos ciudadanos y las elecciones libres. Los grandes cambios hacia el Estado Plurinacional: la Asamblea Constituyente y la Constitución de 2009. La importancia de defender la democracia, la libertad y los derechos humanos.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El taller de poesía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='El texto literario: la poesía y sus recursos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra lee con expresividad dos o tres poemas breves (de la naturaleza, de la patria, coplas bolivianas). Los estudiantes escuchan y comparten qué sintieron y qué imágenes les vinieron a la mente. Conversamos: ¿En qué se diferencia un poema de un cuento? ¿Por qué algunas frases "no se entienden de forma literal"? Recogemos sus impresiones sobre el lenguaje poético. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los elementos de la POESÍA: el VERSO (cada línea) y la ESTROFA (grupo de versos), la RIMA (consonante o asonante) y el RITMO. Conocemos las FIGURAS LITERARIAS: la METÁFORA (decir una cosa por otra: "tus ojos son dos luceros"), el SÍMIL o comparación ("blanco como la nieve"), la PERSONIFICACIÓN (dar vida a lo inanimado: "el viento susurra"), la HIPÉRBOLE (exageración) y la REPETICIÓN. Diferenciamos el lenguaje connotativo (figurado) del denotativo (literal). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En el "Taller de poesía", cada estudiante crea un poema propio de al menos dos estrofas sobre un tema que elija (su pueblo, la naturaleza, un sentimiento), usando al menos dos figuras literarias y cuidando la rima o el ritmo. Primero hacen una lluvia de imágenes y comparaciones, luego el borrador y la revisión. Compartimos los poemas en un recital del aula y armamos el "Poemario del 5°". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Tras el recital reflexionamos: ¿Qué aprendí sobre la poesía y sus recursos? ¿Cómo lo aprendí al crear mi poema? ¿Qué figura literaria me gustó más usar? ¿Cómo me sentí al leer mi poema en voz alta? Valoramos la poesía como una forma bella de expresar lo que sentimos y como parte de nuestra cultura boliviana. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de la poesía como expresión estética, valora la creación literaria propia y de sus compañeros y aprecia la poesía boliviana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce el verso, la estrofa y la rima e identifica las principales figuras literarias y el lenguaje connotativo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Crea un poema propio con estrofas, rima o ritmo y al menos dos figuras literarias, y lo lee de forma expresiva.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de poesía',
    'Lectura y creación de poemas con figuras literarias y rima, cerrando con un recital y un poemario del aula.',
    'creativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Las tablas del 5°"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='El texto teatral y la dramatización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra un fragmento de un guion teatral y lo compara con un cuento del mismo tema. Los estudiantes observan las diferencias: los nombres de los personajes antes de cada parlamento, las acotaciones, la ausencia de narrador. Leemos en voz alta el diálogo repartiendo personajes. Conversamos: ¿Cómo se cuenta una historia en el teatro? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que el TEXTO DRAMÁTICO se escribe para ser representado. Conocemos su estructura: ACTOS y ESCENAS, los PERSONAJES y el DIÁLOGO teatral, y las ACOTACIONES (las indicaciones del autor sobre gestos, tono y escenografía, que van entre paréntesis o en cursiva). Aprendemos los elementos de la representación: voz, gesto, movimiento, vestuario y escenografía. Vemos cómo se adapta un cuento o leyenda a un guion teatral. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes eligen una leyenda o cuento boliviano y lo adaptan a un breve guion teatral con personajes, diálogos y acotaciones. Reparten los papeles, ensayan cuidando la voz, el gesto y el movimiento, y preparan vestuario y escenografía sencillos con material reciclado. Cada grupo representa su obra en "Las tablas del 5°" ante la clase. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Tras las representaciones reflexionamos: ¿Qué aprendí sobre el texto teatral? ¿Cómo lo aprendí al dramatizar? ¿Qué fue lo más difícil: escribir el guion o actuar? ¿Cómo trabajamos en equipo? Valoramos el teatro como arte colectivo que nos ayuda a expresarnos y a conocer nuestras historias. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Participa con entusiasmo en el trabajo teatral en equipo, respeta los turnos y aportes de todos y valora la dramatización como expresión cultural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce la estructura del texto dramático (actos, escenas, diálogo, acotaciones) y los elementos de la representación teatral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Adapta un relato a un guion teatral con diálogos y acotaciones y participa en su dramatización ante el grupo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las tablas del 5°',
    'Adaptación de una leyenda boliviana a guion teatral y su dramatización en grupo con vestuario y escenografía sencillos.',
    'ludica', 4, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Detectives de la ortografía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='Ortografía y análisis de la oración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra escribe en la pizarra un texto breve con errores de tildes y de B/V, C/S/Z. Los estudiantes, como "detectives", buscan los errores y proponen correcciones. Conversamos: ¿Por qué unas palabras llevan tilde y otras no? ¿Cómo sabemos qué letra usar? Despertamos la necesidad de conocer las reglas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos a separar SÍLABAS e identificar la SÍLABA TÓNICA. Clasificamos las palabras en AGUDAS (tilde si terminan en n, s o vocal), GRAVES o llanas (tilde si NO terminan en n, s o vocal) y ESDRÚJULAS (siempre llevan tilde). Conocemos el diptongo y el hiato, y la tilde diacrítica (él/el, tú/tu, sí/si). Repasamos reglas de B/V, C/S/Z, G/J, H. Aprendemos el ANÁLISIS de la oración: sujeto y predicado con sus núcleos, y el uso de la coma, el punto y coma y los dos puntos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos a los "Detectives de la ortografía": en grupos clasifican palabras en agudas, graves y esdrújulas y colocan las tildes, y corrigen un texto con errores. Luego cada estudiante escribe un párrafo propio sobre un tema libre, lo revisa aplicando las reglas de acentuación y ortografía, y analiza la oración principal separando sujeto y predicado con sus núcleos. Intercambian para una corrección entre pares. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la acentuación y el análisis de la oración? ¿Cómo lo aprendí? ¿Qué regla me cuesta más recordar y cómo puedo practicarla? ¿Por qué escribir correctamente ayuda a que me entiendan mejor? Valoramos la ortografía como una forma de cuidar y respetar nuestra comunicación. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la corrección ortográfica como cuidado de la comunicación y muestra perseverancia al revisar y mejorar sus textos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Clasifica las palabras por su acentuación, conoce las reglas de tilde y ortográficas frecuentes, e identifica sujeto y predicado con sus núcleos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Aplica las reglas de acentuación y ortografía al escribir y revisar un texto propio y analiza la oración separando sujeto y predicado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Detectives de la ortografía',
    'Juego de corrección ortográfica y acentuación con producción y revisión de un texto propio y análisis de la oración.',
    'investigativa', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "La cocina de las fracciones y decimales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='Operaciones con fracciones y números decimales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Planteamos un problema real de cocina: "Una receta necesita 1/2 taza de azúcar y 1/4 de taza de harina. ¿Cuánto es en total?" y "Si quiero hacer la mitad de la receta, ¿cuánto uso?". Los estudiantes exploran con tazas y fracciones de papel. Surge la pregunta: ¿cómo sumamos fracciones con distinto denominador? Recogemos sus estrategias. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a SUMAR y RESTAR fracciones con DISTINTO DENOMINADOR buscando el mínimo común múltiplo para igualar denominadores. Aprendemos a MULTIPLICAR fracciones (numerador × numerador, denominador × denominador) y a calcular la FRACCIÓN DE UNA CANTIDAD (2/3 de 30 = 20). Trabajamos las OPERACIONES CON DECIMALES: suma y resta alineando la coma, multiplicación de decimales y división de un decimal entre un natural. Relacionamos fracción y decimal (3/4 = 0,75). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "La cocina de las fracciones y decimales", cada grupo resuelve problemas de recetas, precios y medidas que requieren sumar, restar y multiplicar fracciones y decimales (ajustar una receta, calcular el costo de varios productos con decimales, repartir). Cada estudiante crea y resuelve un problema propio del mercado o la cocina y verifica el resultado con un compañero. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre operar con fracciones y decimales? ¿Cómo lo aprendí? ¿Por qué necesito igualar denominadores para sumar fracciones? ¿Dónde uso estas operaciones en la vida de mi familia? Compartimos el problema más útil que resolvimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Demuestra orden y perseverancia en el cálculo, comparte estrategias y valora la utilidad de las fracciones y decimales en la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la suma, resta y multiplicación de fracciones con distinto denominador y las operaciones con números decimales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve operaciones y problemas con fracciones y decimales del contexto productivo y verifica sus resultados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La cocina de las fracciones y decimales',
    'Resolución de problemas de recetas y precios con suma, resta y multiplicación de fracciones y operaciones con decimales.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "Arquitectos del 5°"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='Geometría: figuras planas, perímetro y área';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Observamos las formas geométricas del aula y la escuela: las baldosas, las ventanas, la cancha, los ladrillos. Los estudiantes identifican figuras (cuadrados, rectángulos, triángulos) y tipos de líneas (paralelas, que se cruzan). Preguntamos: ¿Cómo sabemos cuánto mide el borde de la cancha? ¿Y cuánta superficie ocupa? Despertamos la noción de perímetro y área. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las RECTAS (paralelas, perpendiculares, secantes) y los ÁNGULOS (recto, agudo, obtuso, llano) y su medición con transportador. Conocemos los POLÍGONOS: triángulos (según lados y ángulos) y cuadriláteros (cuadrado, rectángulo, rombo, trapecio), y el círculo (radio y diámetro). Aprendemos a calcular el PERÍMETRO (suma de los lados) y el ÁREA del cuadrado y el rectángulo (lado × lado, base × altura) y del triángulo (base × altura ÷ 2). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Como "Arquitectos del 5°", cada grupo mide con regla o cinta espacios y objetos reales (el aula, una mesa, la cancha, un terreno dibujado) y calcula su perímetro y su área. Luego diseñan en papel cuadriculado el plano de un espacio (su casa ideal, un huerto escolar) con figuras geométricas, calculando el perímetro y el área de cada parte. Presentan su diseño con los cálculos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las figuras planas, el perímetro y el área? ¿Cómo lo aprendí midiendo y diseñando? ¿En qué se diferencian el perímetro y el área? ¿Para qué sirve esto en la construcción o la agricultura de mi comunidad? Compartimos el diseño que más nos gustó. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con precisión y orden en la medición y el diseño, colabora con su grupo y valora la geometría en la vida productiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce rectas, ángulos y polígonos, y comprende cómo se calcula el perímetro y el área del cuadrado, el rectángulo y el triángulo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Mide figuras reales, calcula su perímetro y área y diseña un plano con figuras geométricas y sus cálculos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Arquitectos del 5°',
    'Medición de espacios reales y diseño de un plano calculando perímetros y áreas de figuras planas.',
    'creativa', 4, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Los maestros de la medida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='El sistema métrico decimal: medidas y conversiones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos al aula productos con sus etiquetas: una bolsa de azúcar (1 kg), una botella (2 litros), una cinta métrica. Los estudiantes leen las medidas y conversamos: ¿Cuántos gramos hay en un kilo? ¿Cuántos mililitros en un litro? ¿Por qué a veces medimos en metros y a veces en centímetros? Despertamos la necesidad de convertir unidades. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos el SISTEMA MÉTRICO DECIMAL: unidades de LONGITUD (km, m, cm, mm), de MASA (kg, g, t) y de CAPACIDAD (l, ml), con sus múltiplos y submúltiplos. Aprendemos las CONVERSIONES (1 m = 100 cm; 1 km = 1.000 m; 1 kg = 1.000 g; 1 l = 1.000 ml): multiplicar al pasar a unidad menor, dividir al pasar a unidad mayor. Conocemos las unidades de SUPERFICIE (m², cm²) y de TIEMPO (h, min, s). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Como "Maestros de la medida", cada grupo realiza mediciones reales (longitudes con cinta, masa con balanza si hay, capacidad con recipientes) y registra los datos. Luego resuelven una tabla de conversiones y problemas del contexto: cuántos vasos de 250 ml llenan una jarra de 2 l, cuántos gramos hay en 3,5 kg, cuántos metros mide un terreno en cm. Cada estudiante crea un problema de conversión de su entorno. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema métrico y las conversiones? ¿Cómo lo aprendí midiendo? ¿Cuándo paso de una unidad mayor a una menor multiplico o divido? ¿Dónde uso las medidas en mi casa, la chacra o el mercado? Compartimos una medición que nos sorprendió. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Mide con cuidado y honestidad, valora la precisión y reconoce la utilidad del sistema métrico en la vida productiva y cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Conoce las unidades de longitud, masa, capacidad, superficie y tiempo y comprende las conversiones entre ellas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Mide magnitudes reales, realiza conversiones de unidades y resuelve problemas de medida del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los maestros de la medida',
    'Medición real y conversiones del sistema métrico decimal resolviendo problemas de longitud, masa y capacidad.',
    'investigativa', 4, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "El laboratorio de la materia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=2 AND titulo='La materia: propiedades y cambios físicos y químicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos situaciones cotidianas: un papel que se rompe, un hielo que se derrite, una manzana que se oxida, leña que se quema. Los estudiantes observan y predicen: ¿En cuáles se puede recuperar lo de antes y en cuáles no? ¿Aparece algo nuevo? Recogemos sus ideas previas sobre los cambios de la materia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las PROPIEDADES de la materia (masa, volumen, densidad) y repasamos los estados y mezclas (homogéneas y heterogéneas) y su SEPARACIÓN (filtración, decantación, evaporación, imantación). Aprendemos que la materia está formada por partículas muy pequeñas (ÁTOMOS y ELEMENTOS). Distinguimos el CAMBIO FÍSICO (no cambia la sustancia: romper, derretir, mezclar) del CAMBIO QUÍMICO (se forma una sustancia nueva: oxidación, combustión, fermentación). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En "El laboratorio de la materia" realizamos experimentos seguros: separar una mezcla de agua, arena y sal (filtración y evaporación); observar la oxidación de un clavo; mezclar bicarbonato con vinagre (cambio químico con gas). Cada grupo registra en una bitácora qué tipo de cambio observó y por qué. Clasificamos los cambios observados en físicos y químicos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cambios físicos y químicos de la materia? ¿Cómo lo aprendí experimentando? ¿Cómo distingo un cambio físico de uno químico? ¿Qué cambios químicos veo al cocinar o al oxidarse las cosas en casa? Valoramos la observación cuidadosa y el método científico. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra curiosidad científica, trabaja con cuidado y seguridad en los experimentos y valora la observación rigurosa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende las propiedades de la materia, los métodos de separación de mezclas y la diferencia entre cambios físicos y químicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza experimentos de separación de mezclas y cambios de la materia y clasifica los cambios en físicos y químicos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El laboratorio de la materia',
    'Experimentos de separación de mezclas y cambios de la materia para distinguir cambios físicos de químicos.',
    'investigativa', 4, 'mixto', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Encendemos el circuito"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=2 AND titulo='La energía: electricidad, magnetismo y fuentes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Qué pasaría un día sin electricidad? ¿Qué aparatos usan energía eléctrica en casa? Mostramos una pila, un foquito y cables, y preguntamos: ¿cómo haremos para que el foco se encienda? Los estudiantes proponen ideas. Mostramos también imanes y observamos qué objetos atraen. Despertamos la curiosidad por la electricidad y el magnetismo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la ENERGÍA se transforma de una forma a otra. Conocemos el CIRCUITO ELÉCTRICO simple: pila (fuente), cables, foco (receptor) e interruptor; y los materiales CONDUCTORES (metales) y AISLANTES (plástico, madera). Aprendemos el MAGNETISMO: los imanes tienen polos norte y sur, atraen el hierro y orientan la brújula. Conocemos las FUENTES de energía renovables (solar, eólica, hídrica) y no renovables (gas, petróleo) de Bolivia, y la importancia del ahorro de energía. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En "Encendemos el circuito", cada grupo arma un circuito eléctrico simple con pila, cables y foquito, y prueba el interruptor; luego comprueban qué materiales conducen la electricidad. Otro reto: fabricar una brújula sencilla con una aguja imantada. Cada estudiante dibuja su circuito rotulando las partes y elabora una lista de acciones para ahorrar energía en casa y la escuela. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electricidad y el magnetismo? ¿Cómo lo aprendí armando el circuito? ¿Por qué es importante ahorrar energía? ¿Qué energía renovable podría aprovechar más mi comunidad? Asumimos compromisos de uso responsable de la energía. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el uso responsable y el ahorro de la energía, trabaja con cuidado en los montajes y aprecia las energías limpias de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende el circuito eléctrico simple, los conductores y aislantes, el magnetismo y las fuentes de energía renovables y no renovables.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Arma un circuito eléctrico simple, identifica conductores y aislantes y propone acciones de ahorro de energía.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Encendemos el circuito',
    'Montaje de un circuito eléctrico simple y una brújula, con identificación de conductores y compromisos de ahorro de energía.',
    'productiva', 4, 'mixto', 'bs_10_30', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Viajeros del sistema solar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=2 AND titulo='La Tierra y el universo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos mirando imágenes del cielo: ¿Por qué hay día y noche? ¿Por qué cambian las estaciones? ¿Qué es lo que vemos de noche: estrellas, planetas, la Luna? Los estudiantes comparten lo que saben y sus preguntas sobre el cielo. Recordamos que nuestros abuelos también leían el cielo (las Pléyades, la Chakana) para sembrar. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos sobre el UNIVERSO, las galaxias y las estrellas, y el SISTEMA SOLAR: el Sol y los ocho planetas (rocosos y gaseosos). Conocemos la TIERRA: sus capas (corteza, manto, núcleo) y la atmósfera. Aprendemos sus MOVIMIENTOS: la ROTACIÓN (gira sobre sí misma en 24 horas: día y noche) y la TRASLACIÓN (gira alrededor del Sol en 365 días: el año y las estaciones). Conocemos las FASES DE LA LUNA y los eclipses, y la observación del cielo en la cosmovisión andina. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Viajeros del sistema solar", cada grupo construye una maqueta o un cartel del sistema solar con los planetas en orden y a escala sencilla, usando material reciclado. Otros representan con una linterna y dos pelotas los movimientos de rotación y traslación, y las fases de la Luna. Cada estudiante elabora una ficha de un planeta o de las fases lunares con sus datos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Tierra y el universo? ¿Cómo lo aprendí con las maquetas? ¿Cómo explico ahora el día, la noche y las estaciones? ¿Qué me asombra del universo? Valoramos la observación del cielo como ciencia y como saber ancestral de nuestros pueblos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra asombro y curiosidad por el universo y valora tanto la ciencia astronómica como los saberes ancestrales sobre el cielo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Conoce el sistema solar, las capas de la Tierra y explica los movimientos de rotación y traslación y las fases de la Luna.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye una maqueta del sistema solar y representa los movimientos de la Tierra y las fases de la Luna.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Viajeros del sistema solar',
    'Construcción de una maqueta del sistema solar y representación de los movimientos de la Tierra y las fases de la Luna.',
    'creativa', 4, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "La defensa del mar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La Guerra del Pacífico y la pérdida del mar';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos un mapa antiguo de Bolivia CON costa y el actual SIN costa. Los estudiantes comparan y reaccionan: ¿Bolivia tenía mar? ¿Qué pasó? Conversamos sobre el 23 de marzo, el Día del Mar, y por qué los bolivianos seguimos reclamando una salida al océano. Recogemos lo que saben y sienten sobre el tema. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre la GUERRA DEL PACÍFICO (1879-1884): sus causas (la riqueza del salitre y el impuesto de los 10 centavos), la defensa heroica de Calama por EDUARDO ABAROA ("¿Rendirme yo? ¡Que se rinda su abuela!") y la pérdida del Litoral, que dejó a Bolivia sin salida al mar. Conocemos las consecuencias económicas y sociales de quedar sin costa, y el sentido del reclamo marítimo histórico para los bolivianos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un aspecto de la Guerra del Pacífico (las causas, Eduardo Abaroa, el territorio perdido, el reclamo actual) y elaboran un afiche informativo. Construimos juntos un mapa comparativo del territorio antes y después. Cada estudiante escribe un texto breve explicando por qué Bolivia recuerda el Día del Mar. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Guerra del Pacífico y la pérdida del mar? ¿Cómo lo aprendí? ¿Qué siento al conocer la historia de Eduardo Abaroa? ¿Por qué es importante recordar nuestra historia territorial? Valoramos la defensa de la patria y la memoria histórica. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la memoria histórica de la Guerra del Pacífico, honra la defensa de la patria y reflexiona sobre el reclamo marítimo con sentido crítico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende las causas, hechos y consecuencias de la Guerra del Pacífico y el significado del Día del Mar.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga y presenta un aspecto de la Guerra del Pacífico y elabora un mapa comparativo del territorio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La defensa del mar',
    'Estudio de la Guerra del Pacífico con afiches, mapa comparativo del territorio y reflexión sobre el Día del Mar.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "El pueblo cambia la historia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La Guerra del Chaco y la Revolución de 1952';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿Sabías que antes muchas personas no podían votar? ¿Que muchos campesinos no eran dueños de la tierra que trabajaban? Mostramos imágenes de la Guerra del Chaco y de la Revolución de 1952. Los estudiantes comparten lo que han oído de sus abuelos sobre esos tiempos. Despertamos el interés por las grandes transformaciones del país. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre la GUERRA DEL CHACO (1932-1935) entre Bolivia y Paraguay: sus causas, el sufrimiento de los soldados y la pérdida territorial, y cómo despertó la conciencia social del país. Conocemos la REVOLUCIÓN NACIONAL del 9 de abril de 1952 y sus grandes conquistas: el VOTO UNIVERSAL (también para mujeres e indígenas), la REFORMA AGRARIA de 1953 (la tierra para quien la trabaja) y la NACIONALIZACIÓN DE LAS MINAS. Valoramos el protagonismo de obreros, campesinos y mineros. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran una línea de tiempo del periodo (Guerra del Chaco 1932 → Revolución 1952 → Reforma Agraria 1953) y un cuadro de "antes y después" de la Revolución (quién votaba, quién tenía la tierra y las minas). Cada estudiante entrevista a un familiar mayor sobre cómo era la vida antes y comparte lo que descubrió. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Guerra del Chaco y la Revolución de 1952? ¿Cómo lo aprendí? ¿Por qué fue importante el voto universal y la reforma agraria? ¿Qué derechos disfruto hoy gracias a esas luchas? Valoramos las conquistas sociales del pueblo boliviano. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora las conquistas sociales del pueblo boliviano (voto universal, reforma agraria) y reconoce el protagonismo de obreros, campesinos e indígenas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende las causas y consecuencias de la Guerra del Chaco y las transformaciones de la Revolución Nacional de 1952.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo y un cuadro de cambios del periodo y recoge un testimonio familiar sobre la época.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El pueblo cambia la historia',
    'Estudio de la Guerra del Chaco y la Revolución de 1952 con línea de tiempo, cuadro de cambios y testimonio familiar.',
    'cultural', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "El regreso de la democracia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='De las dictaduras a la democracia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿Qué es la democracia? ¿Qué pasaría si no pudiéramos elegir a nuestras autoridades ni opinar libremente? Presentamos que hubo una época en Bolivia con dictaduras militares, sin libertades. Los estudiantes reflexionan sobre el valor de vivir en democracia y poder expresarse. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre el periodo de las DICTADURAS MILITARES en Bolivia (décadas de 1960-1970): la falta de libertades, la persecución y la resistencia del pueblo que luchó por sus derechos. Conocemos el RETORNO A LA DEMOCRACIA el 10 de octubre de 1982, con elecciones libres y la recuperación de los derechos ciudadanos. Aprendemos cómo el país avanzó hasta la Asamblea Constituyente y la Constitución de 2009, y por qué debemos defender siempre la democracia y los derechos humanos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un mural o cartel sobre "Los valores de la democracia" (libertad, participación, respeto, elecciones libres, derechos humanos), contrastándolos con lo que ocurría en una dictadura. Construyen una línea de tiempo desde 1982 hasta hoy. Cada estudiante escribe un compromiso para defender la democracia en su vida diaria. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerrando el recorrido histórico, reflexionamos: ¿Qué aprendí sobre las dictaduras y el regreso de la democracia? ¿Cómo lo aprendí? ¿Por qué debo cuidar y defender la democracia? ¿Cómo puedo practicar valores democráticos en mi aula y comunidad? Valoramos la democracia y los derechos humanos como una conquista que debemos proteger. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la democracia, la libertad y los derechos humanos como conquistas del pueblo y asume el compromiso de defenderlos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende el contraste entre dictadura y democracia y conoce el proceso del retorno democrático de Bolivia desde 1982.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora un mural sobre los valores democráticos y una línea de tiempo del periodo democrático y formula compromisos ciudadanos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El regreso de la democracia',
    'Estudio del paso de las dictaduras a la democracia con mural de valores democráticos, línea de tiempo y compromisos ciudadanos.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 5 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '5°' AND c.trimestre = 2;

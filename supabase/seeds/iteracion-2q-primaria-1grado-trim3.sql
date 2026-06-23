-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2q — Primaria · 1° Grado · Trimestre 3 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- CIERRE DE 1° — consolidación de la lectoescritura:
--   leer y comprender, poemas/rimas y escribir experiencias ·
--   números hasta 100, sumas y restas y medidas ·
--   alimentos y salud, seres vivos/no vivos y materiales ·
--   trabajos de la comunidad, Bolivia mi país y cuidar el entorno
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
('Primaria','Comunicación y Lenguajes','1°',3,1,
 'Lee y comprende textos cortos, disfruta de poemas, rimas y adivinanzas, y escribe textos breves sobre sus experiencias, mediante actividades lúdicas de lectura y escritura, para consolidar la lectoescritura y la comunicación al concluir el primer grado.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en lectura comprensiva, textos lúdicos y escritura de experiencias. Verbo: Lee, disfruta y escribe.'),
('Primaria','Comunicación y Lenguajes','1°',3,1,
 'Comprende textos breves respondiendo preguntas sencillas, recita y crea rimas y adivinanzas, y produce textos cortos con sentido sobre su vida, valorando la lengua como medio de comunicación y disfrute.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en comprensión y expresión lúdica y personal. Verbo: Comprende y produce.'),

-- MATEMÁTICA
('Primaria','Matemática','1°',3,1,
 'Cuenta, lee, escribe y ordena números hasta 100, resuelve sumas y restas sencillas hasta 50 y compara medidas y nociones básicas, aplicándolos a situaciones cotidianas, para consolidar el razonamiento matemático del primer grado.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en números hasta 100, operaciones y medida. Verbo: Cuenta y resuelve.'),
('Primaria','Matemática','1°',3,1,
 'Maneja los números hasta 100, comprende la suma y la resta en situaciones de la vida diaria y reconoce medidas, el tiempo y el dinero, desarrollando el pensamiento lógico-matemático con material concreto y juego.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación de operaciones y medida cotidiana. Verbo: Maneja y comprende.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','1°',3,1,
 'Reconoce los alimentos saludables y el cuidado del cuerpo, distingue los seres vivos de las cosas sin vida e identifica los materiales de los objetos, a través de la observación y la experiencia, para valorar la vida y practicar hábitos saludables en armonía con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante A: énfasis en alimentos, seres vivos y materiales. Verbo: Reconoce y distingue.'),
('Primaria','Ciencias Naturales','1°',3,1,
 'Observa y describe los alimentos saludables, las características de los seres vivos y los materiales de los objetos de su entorno, relacionando el cuidado del cuerpo y de las cosas con el bienestar y el respeto a la naturaleza.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante B: énfasis en observación del entorno y hábitos saludables. Verbo: Observa y describe.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','1°',3,1,
 'Reconoce los trabajos y oficios de su comunidad, identifica a Bolivia como su país con sus símbolos, y practica el cuidado y la convivencia en su entorno, para fortalecer la identidad, el respeto y la pertenencia a la comunidad y al país.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en trabajos, país y cuidado del entorno. Verbo: Reconoce y practica.'),
('Primaria','Ciencias Sociales','1°',3,1,
 'Identifica los oficios de su comunidad, reconoce a Bolivia y sus símbolos básicos y asume actitudes de cuidado y buena convivencia en su entorno, valorando a las personas que trabajan y el lugar donde vive.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante B: énfasis en valoración del trabajo y la identidad. Verbo: Identifica y valora.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','1°',3,
 'Leemos y comprendemos',
 'Lectura de textos cortos (3 a 6 oraciones) con apoyo de imágenes. La comprensión: ¿de qué trata?, ¿quién?, ¿qué pasó? Responder preguntas sencillas sobre el texto. Relacionar el texto con la imagen y con la propia experiencia. La lectura en voz alta con entonación. El gusto por leer cuentos e historias.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','1°',3,
 'Poemas, rimas y adivinanzas',
 'Los textos para jugar con la lengua: poemas cortos, rimas, adivinanzas y trabalenguas. Las palabras que riman (suenan parecido al final). El ritmo y la repetición. La memorización y recitación de poemas y rimas. La creación de rimas sencillas y adivinanzas. El disfrute de la sonoridad de las palabras y la tradición oral boliviana.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','1°',3,
 'Escribo mis experiencias',
 'La escritura de oraciones y textos breves (3 a 5 oraciones) sobre experiencias propias (un paseo, una fiesta, mi mascota). La oración con sentido: mayúscula al inicio y punto al final. El orden de las ideas (qué pasó primero y después). La relación entre el dibujo y el texto. La revisión y mejora del propio escrito. El gusto por contar lo vivido por escrito.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','1°',3,
 'Números hasta 100',
 'Conteo, lectura y escritura de números del 0 al 100. Conteo de 1 en 1, de 5 en 5 y de 10 en 10. La decena y la unidad: agrupar de a 10 (decenas completas: 10, 20, 30...). Comparación y orden de números hasta 100 (mayor, menor, igual). El número anterior y el siguiente. La tabla del 100 y sus patrones. Uso de los números en la vida diaria.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','1°',3,
 'Sumamos y restamos',
 'La suma como juntar o agregar y la resta como quitar o separar. Sumas y restas sencillas hasta 50 con material concreto. Estrategias de cálculo mental (sumar 10, contar hacia adelante y hacia atrás). La relación entre la suma y la resta. Resolución de problemas cotidianos sencillos de una operación. El registro de la operación en el cuaderno.',
 3, 4, 'Educación productiva', ''),
('Primaria','Matemática','1°',3,
 'Medimos y comparamos',
 'Comparación de longitudes (largo/corto, alto/bajo), de masa (pesado/liviano) y de capacidad (lleno/vacío, más/menos). Medición con unidades no convencionales (palmos, pasos, vasos). Nociones de tiempo: día y noche, días de la semana, el reloj en horas en punto. El dinero: reconocer monedas y billetes bolivianos y su uso sencillo para comprar.',
 5, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','1°',3,
 'Los alimentos y mi salud',
 'Los alimentos que comemos. Alimentos saludables (frutas, verduras, cereales, agua) y los que debemos comer poco (golosinas, gaseosas). El plato saludable. La importancia del desayuno y de tomar agua. La higiene de los alimentos (lavar frutas, lavarse las manos antes de comer). Los alimentos de mi región. La buena alimentación para crecer sanos y fuertes.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','1°',3,
 'Seres vivos y cosas sin vida',
 'La diferencia entre los seres vivos y las cosas sin vida. Las características de los seres vivos: nacen, crecen, se alimentan y se reproducen. Ejemplos del entorno: personas, animales y plantas (vivos) frente a piedras, juguetes y muebles (sin vida). El respeto y cuidado por todos los seres vivos. La observación de la vida en el entorno cercano.',
 3, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','1°',3,
 'Los materiales y los objetos',
 'De qué están hechas las cosas: madera, plástico, metal, tela, papel, vidrio, barro. Las características de los materiales (duro/blando, liso/rugoso, transparente/opaco). El uso de cada material según para qué sirve. El origen de algunos materiales (la madera del árbol, la lana de la oveja). El cuidado de los objetos y la reutilización de materiales.',
 5, 4, 'Educación productiva territorial', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','1°',3,
 'Los trabajos de mi comunidad',
 'Los oficios y trabajos de las personas de la comunidad: panadero, médico, maestra, agricultor, comerciante, albañil, policía. Qué hace cada uno y cómo nos ayuda. Las herramientas que usan. La importancia y el valor de todos los trabajos. El trabajo de las personas de mi familia. El respeto y el agradecimiento a quienes trabajan por la comunidad.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','1°',3,
 'Bolivia, mi país',
 'Bolivia, el país donde vivimos. Los símbolos que nos identifican: la bandera tricolor, la wiphala y, de forma sencilla, el himno y el escudo. El respeto a los símbolos patrios. Somos bolivianos y bolivianas. La diversidad de personas y lugares de Bolivia. El orgullo y el cariño por nuestro país.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','1°',3,
 'Cuidamos nuestro lugar',
 'El lugar donde vivimos: la casa, la escuela, el barrio o la comunidad. El cuidado de los espacios que compartimos (no ensuciar, no rayar, cuidar las plantas). Las normas de convivencia en los lugares públicos. El cuidado del medio ambiente cercano (la basura en su lugar, cuidar el agua y las plantas). La responsabilidad de cuidar entre todos nuestro lugar.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "Pequeños lectores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='Leemos y comprendemos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra un texto corto con dibujos y pregunta: "¿De qué creen que trata?". Leemos juntos en voz alta señalando cada palabra. Luego los niños leen en parejas. Conversamos sobre lo que entendieron y lo relacionamos con sus propias vivencias. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos a COMPRENDER lo que leemos: antes de leer miramos los dibujos y pensamos de qué tratará; mientras leemos preguntamos ¿quién?, ¿qué pasó?, ¿dónde?; y al terminar contamos con nuestras palabras lo que entendimos. Aprendemos que leer no es solo "decir" las palabras, sino entender lo que dicen. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Como "Pequeños lectores", cada niño lee un texto corto (con apoyo) y responde 3 preguntas sencillas con dibujos o palabras: ¿quién?, ¿qué pasó?, ¿dónde? Luego dibuja la parte que más le gustó y le pone un título. Compartimos algunos trabajos en una ronda de lectura. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos con palabras sencillas: ¿Qué aprendí al leer hoy? ¿Cómo lo aprendí? ¿Entendí mejor el cuento? ¿Me gusta leer? Valoramos lo que ya podemos leer y comprender, y nos animamos a leer más. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Muestra gusto e interés por leer y participa con confianza en las actividades de lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Comprende de qué trata un texto corto e identifica quién, qué pasó y dónde.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Lee un texto corto con apoyo y responde preguntas sencillas de comprensión.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Pequeños lectores',
    'Lectura comprensiva de textos cortos con preguntas sencillas de comprensión y dibujo del contenido.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Jugamos con rimas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='Poemas, rimas y adivinanzas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra recita un poema corto y unas adivinanzas con alegría. Los niños escuchan, adivinan y descubren las palabras que suenan parecido (riman). Jugamos a decir un trabalenguas. Conversamos: ¿qué palabras terminan igual? Despertamos el disfrute de jugar con las palabras. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que algunos textos sirven para JUGAR con la lengua: los POEMAS, las RIMAS, las ADIVINANZAS y los TRABALENGUAS. Aprendemos que dos palabras RIMAN cuando suenan parecido al final (gato-pato, flor-amor). Descubrimos el RITMO y la repetición. Buscamos juntos palabras que riman entre sí. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos a "Jugamos con rimas": en grupos buscan parejas de palabras que riman y crean una rima sencilla o una adivinanza con ayuda de la maestra. Cada niño memoriza y recita un poema o rima corta y lo ilustra. Hacemos un "mural de rimas y adivinanzas" del aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí jugando con rimas y adivinanzas? ¿Cómo lo aprendí? ¿Qué poema o adivinanza me gustó más? ¿Pude crear una rima? Valoramos jugar con las palabras y los versos de nuestra tradición. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de los poemas, rimas y adivinanzas y participa con alegría en los juegos con la lengua.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce las palabras que riman y los textos lúdicos (poema, rima, adivinanza, trabalenguas).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Recita un poema o rima y crea una rima o adivinanza sencilla con apoyo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Jugamos con rimas',
    'Disfrute, recitación y creación de poemas, rimas y adivinanzas con un mural del aula.',
    'ludica', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Mi diario de clase"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='Escribo mis experiencias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre algo que vivimos: un paseo, una fiesta, un juego. Los niños cuentan su experiencia al curso. La maestra escribe en la pizarra una oración que dicta un niño, mostrando cómo lo que contamos se puede escribir. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos a ESCRIBIR lo que vivimos en oraciones con sentido: cada oración empieza con MAYÚSCULA y termina con PUNTO. Aprendemos a ordenar las ideas: qué pasó PRIMERO y qué DESPUÉS. Vemos que el DIBUJO acompaña a nuestro texto. Practicamos juntos a escribir 2 o 3 oraciones sobre un mismo hecho. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Cada niño escribe en "Mi diario de clase" un texto breve (3 a 5 oraciones) sobre una experiencia suya, con mayúscula y punto, y lo ilustra. Lo revisa con ayuda de la maestra para mejorarlo. Compartimos algunos textos en una ronda y los guardamos en el diario. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al escribir mis experiencias? ¿Cómo lo aprendí? ¿Qué me gustó contar? ¿Cómo me sentí siendo escritor? Valoramos poder escribir y compartir lo que vivimos al terminar el primer grado. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de escribir sobre su vida y muestra confianza en sus producciones escritas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Comprende que se escriben oraciones con sentido (mayúscula y punto) ordenando las ideas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe un texto breve sobre una experiencia propia con orden y lo acompaña de un dibujo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi diario de clase',
    'Escritura de textos breves sobre experiencias propias con orden de ideas e ilustración, en un diario del aula.',
    'productiva', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "El camino hasta 100"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Números hasta 100';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Contamos juntos hasta 100 con semillas y tapitas, agrupando de a 10 con ligas. Los niños cuentan cuántos grupos de 10 hay. Conversamos: ¿cuántas decenas hay en 100? Jugamos a contar de 10 en 10 saltando. Despertamos la idea de los números grandes y las decenas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a leer y escribir los números hasta 100. Contamos de 1 en 1, de 5 en 5 y de 10 en 10. Aprendemos que 10 unidades forman una DECENA y que en 100 hay 10 decenas. Comparamos números (MAYOR, MENOR, IGUAL) y decimos el ANTERIOR y el SIGUIENTE. Observamos los patrones de la tabla del 100. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El camino hasta 100", cada niño completa números que faltan en la tabla del 100, colorea los conteos de 5 en 5 y de 10 en 10 y descubre patrones. En parejas comparan números con tarjetas. Cada niño ordena de menor a mayor un grupo de números y escribe el anterior y el siguiente de tres de ellos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números hasta 100? ¿Cómo lo aprendí contando? ¿Hasta qué número puedo contar ahora? ¿Dónde veo números grandes en mi casa? Valoramos lo que aprendimos a contar al terminar el primer grado. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con entusiasmo en el conteo y los juegos numéricos y muestra confianza al trabajar con números.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Lee, escribe, cuenta y ordena números hasta 100 y comprende la decena y la unidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Cuenta de 1, 5 y 10, compara y ordena números hasta 100 e indica el anterior y el siguiente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El camino hasta 100',
    'Conteo, lectura, escritura y orden de números hasta 100 con la tabla del 100 y agrupación en decenas.',
    'ludica', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "Sumar y restar es fácil"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Sumamos y restamos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Con semillas resolvemos problemas cotidianos: "Tengo 12 y me dan 5, ¿cuántos tengo?" y "Tengo 15 y regalo 4, ¿cuántos quedan?". Los niños juntan y quitan objetos y cuentan el resultado. Conversamos sobre cuándo sumamos y cuándo restamos en la vida. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Repasamos que SUMAR es JUNTAR o AGREGAR (signo +) y RESTAR es QUITAR o SEPARAR (signo −), hasta 50. Aprendemos trucos de CÁLCULO MENTAL: sumar 10, contar hacia adelante para sumar y hacia atrás para restar. Vemos que la suma y la resta son contrarias. Escribimos las operaciones con el signo igual (=). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "Sumar y restar es fácil", en parejas resuelven problemas de juntar y quitar hasta 50 con material y luego escriben la operación. Cada niño inventa un problema de su vida (con frutas, juguetes) y lo resuelve con un dibujo. Jugamos a la "suma y resta veloz" con tarjetas para practicar el cálculo mental. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre sumar y restar? ¿Cómo lo aprendí con las semillas? ¿Cuándo sumo y resto en mi casa? ¿Qué truco de cálculo me gustó? Compartimos un problema que resolvimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra esfuerzo y confianza al resolver y comparte sus formas de calcular con sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la suma como juntar y la resta como quitar y su relación, hasta 50.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve sumas y restas sencillas hasta 50 y problemas cotidianos con material y cálculo mental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sumar y restar es fácil',
    'Sumas y restas hasta 50 con material concreto, cálculo mental y problemas de la vida diaria.',
    'productiva', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Pequeños medidores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Medimos y comparamos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Comparamos objetos del aula: ¿cuál es más largo?, ¿cuál más pesado?, ¿cuál vaso tiene más agua? Los niños ordenan objetos por su tamaño. Medimos la mesa con palmos y contamos cuántos caben. Mostramos un reloj y monedas. Despertamos las ideas de medir y comparar. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a COMPARAR: largo/corto, alto/bajo, pesado/liviano, lleno/vacío, más/menos. Aprendemos a MEDIR con palmos, pasos y vasos (medidas no convencionales). Repasamos el TIEMPO: el día y la noche, los días de la semana y el RELOJ en horas en punto. Conocemos el DINERO boliviano (monedas y billetes) y para qué sirve. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En estaciones de "Pequeños medidores": una de longitud (miden objetos con palmos y los ordenan), una de capacidad (comparan recipientes con agua), una de tiempo (ubican días y leen horas en punto) y una "tiendita" donde compran con monedas. Cada niño registra con dibujos lo que hizo en una estación. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre medir y comparar? ¿Cómo lo aprendí en las estaciones? ¿Qué estación me gustó más? ¿Dónde mido y comparo en mi casa? Compartimos algo que medimos o comparamos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con entusiasmo en las estaciones, trabaja con orden y valora medir y comparar en la vida diaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce las comparaciones de tamaño, masa y capacidad, las nociones de tiempo y el dinero boliviano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Mide con unidades no convencionales, compara objetos, lee el reloj en horas y usa monedas en compras sencillas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Pequeños medidores',
    'Estaciones de comparación y medida con palmos, recipientes, el reloj en horas y una tiendita con monedas.',
    'investigativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Como sano, crezco fuerte"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=3 AND titulo='Los alimentos y mi salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Qué desayunaste hoy? ¿Qué comida te gusta? Mostramos alimentos reales o imágenes (frutas, verduras, golosinas, gaseosas). Los niños los separan en "hacen bien" y "hacen mal si comemos mucho". Despertamos el interés por comer sano. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos qué alimentos son SALUDABLES (frutas, verduras, cereales, agua) y cuáles debemos comer POCO (golosinas, gaseosas). Conocemos el PLATO SALUDABLE y la importancia del desayuno y de tomar agua. Aprendemos la HIGIENE de los alimentos: lavar las frutas y lavarnos las manos antes de comer. Valoramos los alimentos de nuestra región. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Cada niño elabora su "plato saludable" en un plato de cartulina, dibujando o pegando alimentos sanos de su región. Hacemos entre todos un cartel de "Comer bien para crecer" con buenos hábitos. Si es posible, compartimos una fruta lavándonos antes las manos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los alimentos y mi salud? ¿Cómo lo aprendí? ¿Qué alimento sano voy a comer más? ¿Por qué debo lavarme las manos antes de comer? Valoramos cuidar nuestra alimentación para crecer sanos y fuertes. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la alimentación saludable y la higiene y asume el compromiso de cuidar su salud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Distingue los alimentos saludables de los que se deben comer poco y conoce hábitos de higiene de los alimentos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora un plato saludable con alimentos de su región y reconoce buenos hábitos de alimentación e higiene.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Como sano, crezco fuerte',
    'Reconocimiento de los alimentos saludables y la higiene con un plato saludable de la región.',
    'productiva', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "¿Tiene vida?"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=3 AND titulo='Seres vivos y cosas sin vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos cosas y seres: una planta, un insecto en un frasco, una piedra, un juguete. Los niños los separan en "tiene vida" y "no tiene vida" y explican por qué. Conversamos: ¿cómo sabemos si algo está vivo? Recogemos sus ideas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que los SERES VIVOS nacen, crecen, se alimentan y se reproducen, como las personas, los animales y las plantas. Las COSAS SIN VIDA (piedras, juguetes, muebles) no hacen nada de eso. Aprendemos a distinguirlos con ejemplos de nuestro entorno. Aprendemos a respetar y cuidar a todos los seres vivos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Salimos a observar el patio o miramos imágenes y, en una ficha de dos columnas (SERES VIVOS / SIN VIDA), los niños dibujan o pegan lo que encuentran. En grupos juegan a "¿Tiene vida?": muestran una tarjeta y los demás responden y explican. Armamos un mural con los seres vivos y las cosas sin vida del entorno. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los seres vivos y las cosas sin vida? ¿Cómo lo aprendí observando? ¿Cómo cuido a los seres vivos? Valoramos la vida que nos rodea y el respeto por las plantas y los animales. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Muestra respeto y cuidado por los seres vivos y curiosidad por observar la vida de su entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Distingue los seres vivos de las cosas sin vida y reconoce las características de los seres vivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Clasifica elementos de su entorno en seres vivos y cosas sin vida en una ficha y un mural.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    '¿Tiene vida?',
    'Observación y clasificación de seres vivos y cosas sin vida del entorno con un mural del aula.',
    'investigativa', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "¿De qué está hecho?"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=3 AND titulo='Los materiales y los objetos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Tocamos objetos del aula y de casa: una silla de madera, una botella de plástico, una cuchara de metal, un trapo de tela. Los niños sienten y describen: ¿es duro o blando?, ¿liso o rugoso? Conversamos: ¿de qué está hecho cada objeto? Despertamos la curiosidad por los materiales. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los MATERIALES de que están hechas las cosas: MADERA, PLÁSTICO, METAL, TELA, PAPEL, VIDRIO y BARRO. Conocemos sus características (duro/blando, liso/rugoso, transparente/opaco) y para qué sirve cada uno. Aprendemos de dónde vienen algunos (la madera del árbol, la lana de la oveja). Aprendemos a cuidar los objetos y a reutilizar materiales. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Jugamos a "¿De qué está hecho?": en grupos clasifican objetos (o imágenes) según su material en cajas rotuladas (madera, plástico, metal, tela). Cada niño dibuja 3 objetos y escribe de qué material son. Con materiales reutilizados (una botella, un cartón) creamos un objeto útil sencillo. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los materiales? ¿Cómo lo aprendí tocando los objetos? ¿De qué están hechas las cosas que más uso? ¿Cómo cuido y reutilizo los objetos? Valoramos los materiales y el cuidado de las cosas. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el cuidado y la reutilización de los objetos y muestra curiosidad por los materiales de su entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce los materiales de los objetos (madera, plástico, metal, tela) y sus características.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Clasifica objetos según su material y crea un objeto útil con material reutilizado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    '¿De qué está hecho?',
    'Clasificación de objetos según su material y creación de un objeto útil con material reutilizado.',
    'ludica', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "Los trabajadores de mi pueblo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='Los trabajos de mi comunidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Jugamos a "¿Qué trabajo es?": la maestra imita un oficio (amasar pan, curar, enseñar) y los niños adivinan. Conversamos: ¿en qué trabajan tus papás, tus vecinos? ¿Quién hace el pan, quién nos cura? Recogemos los trabajos que conocen los niños. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los OFICIOS y trabajos de la comunidad: el panadero, el médico, la maestra, el agricultor, el comerciante, el albañil, el policía. Conocemos qué hace cada uno, cómo nos ayuda y qué HERRAMIENTAS usa. Aprendemos que TODOS los trabajos son importantes y que debemos respetar y agradecer a quienes trabajan por la comunidad. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada niño dibuja un trabajo de su comunidad (o el de alguien de su familia) con su herramienta y dice cómo ayuda a los demás. En grupos relacionan tarjetas de oficios con sus herramientas. Armamos un mural "Los trabajadores de mi pueblo". Algunos juegan a representar oficios. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los trabajos de mi comunidad? ¿Cómo lo aprendí? ¿Qué trabajo me gustaría hacer cuando sea grande? ¿Por qué todos los trabajos son importantes? Valoramos y agradecemos a las personas que trabajan por todos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora y respeta el trabajo de todas las personas de la comunidad y agradece su aporte.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los oficios y trabajos de la comunidad, qué hacen y las herramientas que usan.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa un trabajo de la comunidad con su herramienta y explica cómo ayuda a los demás.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los trabajadores de mi pueblo',
    'Reconocimiento de los oficios de la comunidad, sus herramientas y su aporte, con un mural de los trabajadores.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Soy boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='Bolivia, mi país';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos la bandera y la wiphala y escuchamos un pedacito del himno. Los niños comentan: ¿Han visto la bandera? ¿De qué colores es? ¿Saben cómo se llama nuestro país? Conversamos con alegría sobre Bolivia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que nuestro país se llama BOLIVIA y que somos BOLIVIANOS y BOLIVIANAS. Conocemos los símbolos que nos identifican: la BANDERA tricolor (rojo, amarillo y verde), la WIPHALA y, de forma sencilla, el HIMNO y el ESCUDO. Aprendemos a respetarlos. Conocemos que en Bolivia hay muchas personas y lugares distintos, y eso es lindo. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada niño colorea la bandera y la wiphala con sus colores correctos y dibuja algo que le gusta de Bolivia (un paisaje, una comida, un animal). Armamos un mural "Soy boliviano" con todos los trabajos. Cantamos juntos un pedacito del himno o una canción a Bolivia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre Bolivia, mi país? ¿Cómo lo aprendí? ¿Por qué debemos respetar la bandera? ¿Qué me gusta de Bolivia? Valoramos a nuestro país con cariño y orgullo de ser bolivianos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Demuestra cariño y respeto por Bolivia y sus símbolos y orgullo de ser boliviano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce a Bolivia como su país y sus símbolos básicos (bandera, wiphala, himno).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa los símbolos básicos de Bolivia y algo que valora de su país.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Soy boliviano',
    'Reconocimiento de Bolivia y sus símbolos básicos con un mural de lo que valoramos de nuestro país.',
    'cultural', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Cuidamos nuestro lugar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='Cuidamos nuestro lugar';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Miramos imágenes de un lugar limpio y uno sucio (un parque, una calle). Los niños dicen cuál les gusta más y por qué. Conversamos: ¿cómo está nuestra aula, nuestro patio? ¿Qué pasa cuando ensuciamos? Despertamos el deseo de cuidar nuestro lugar. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que compartimos muchos LUGARES: la casa, la escuela, el barrio o la comunidad, y que entre todos debemos CUIDARLOS (no ensuciar, no rayar, cuidar las plantas). Aprendemos las NORMAS de los lugares públicos y a cuidar el medio ambiente cercano: botar la basura en su lugar, cuidar el agua y las plantas. Cuidar nuestro lugar es tarea de todos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Hacemos una pequeña acción de cuidado: limpiamos y ordenamos el aula o el patio entre todos. Cada niño dibuja una acción para cuidar su lugar (botar la basura, cuidar una planta) y elaboramos un cartel con las "Reglas para cuidar nuestro lugar". Cada niño asume un compromiso sencillo. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerrando el primer grado, reflexionamos: ¿Qué aprendí sobre cuidar nuestro lugar? ¿Cómo lo aprendí? ¿Qué voy a hacer para cuidar mi escuela y mi comunidad? ¿Cómo me siento en un lugar limpio? Valoramos cuidar entre todos el lugar donde vivimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Asume actitudes de cuidado y respeto por los lugares que comparte y por el medio ambiente cercano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los lugares que compartimos y las normas y acciones para cuidarlos y cuidar el ambiente.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Participa en una acción de cuidado de su lugar y representa acciones y normas para cuidarlo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuidamos nuestro lugar',
    'Acción de cuidado del aula o el patio y elaboración de las reglas para cuidar nuestro lugar y el ambiente.',
    'productiva', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 1 T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '1°' AND c.trimestre = 3;

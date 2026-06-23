-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2l — Primaria · 2° Grado · Trimestre 2 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 2° T1: el cuento, textos funcionales y juego con
--   palabras · suma/resta con reagrupación, inicio a la multiplicación,
--   figuras y medidas · plantas, animales y los sentidos · el tiempo,
--   Bolivia (símbolos y departamentos) y las fiestas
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
('Primaria','Comunicación y Lenguajes','2°',2,1,
 'Escucha, comprende y recrea cuentos, produce textos cotidianos sencillos (notas, listas e invitaciones) y juega con las palabras reconociendo el abecedario, las sílabas y los signos, para fortalecer la comunicación oral y escrita en la vida familiar y comunitaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en narración, textos funcionales y conciencia lingüística. Verbo: Escucha, comprende y produce.'),
('Primaria','Comunicación y Lenguajes','2°',2,1,
 'Comprende la secuencia de los cuentos y los recrea, escribe textos breves de uso cotidiano y reconoce el orden alfabético, las sílabas y los signos de interrogación y exclamación, para comunicarse con claridad y disfrutar de la lengua en su entorno.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en comprensión narrativa y reflexión lúdica sobre la lengua. Verbo: Comprende y recrea.'),

-- MATEMÁTICA
('Primaria','Matemática','2°',2,1,
 'Resuelve adiciones y sustracciones con reagrupación hasta 100, se inicia en la multiplicación como suma de grupos iguales y reconoce figuras geométricas y medidas básicas, aplicándolos a situaciones cotidianas, para fortalecer el razonamiento matemático y la autonomía en el cálculo.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en cálculo con reagrupación, inicio a la multiplicación y geometría-medida. Verbo: Resuelve y reconoce.'),
('Primaria','Matemática','2°',2,1,
 'Aplica la adición y sustracción con reagrupación, comprende la multiplicación como grupos iguales con las tablas del 2 y el 5, e identifica figuras, longitudes, el tiempo y el dinero en situaciones del entorno, desarrollando el pensamiento lógico-matemático con sentido práctico.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación de operaciones y medida en la vida cotidiana. Verbo: Aplica y comprende.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','2°',2,1,
 'Reconoce las partes y la utilidad de las plantas, identifica los animales y sus formas de vida, y conoce los sentidos y el cuidado de su cuerpo, a través de la observación y la experiencia, para valorar la vida y practicar hábitos saludables en armonía con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante A: énfasis en plantas, animales, sentidos y salud. Verbo: Reconoce e identifica.'),
('Primaria','Ciencias Naturales','2°',2,1,
 'Observa y describe las plantas y los animales de su entorno y sus cuidados, y reconoce los sentidos y los hábitos de higiene y alimentación saludable, relacionando el cuidado de los seres vivos y del propio cuerpo con el bienestar de la comunidad.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante B: énfasis en observación de seres vivos y cuidado del cuerpo. Verbo: Observa y describe.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','2°',2,1,
 'Reconoce el paso del tiempo y los cambios en su vida y su familia, identifica a Bolivia, sus símbolos patrios y departamentos, y valora las fiestas y tradiciones de su tierra, para fortalecer la identidad personal, familiar y plurinacional.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en tiempo, país y tradiciones. Verbo: Reconoce y valora.'),
('Primaria','Ciencias Sociales','2°',2,1,
 'Comprende las nociones de pasado y presente en su historia familiar, conoce los símbolos patrios y los departamentos de Bolivia, y participa en la valoración de las fiestas y costumbres de su comunidad, asumiendo orgullo y respeto por su identidad cultural.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante B: énfasis en historia familiar e identidad cultural. Verbo: Comprende y participa.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','2°',2,
 'El cuento: escuchamos, comprendemos y creamos',
 'El cuento como narración. La secuencia narrativa: inicio, desarrollo y final. Los personajes y el lugar donde ocurre. Escuchar cuentos con atención y recontarlos con palabras propias. Ordenar las partes de un cuento (qué pasó primero, después y al final). Creación oral y escrita de un cuento sencillo a partir de imágenes. Cuentos y leyendas de la tradición boliviana.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','2°',2,
 'Textos para comunicarnos: la nota, la lista y la invitación',
 'Los textos que usamos en la vida diaria. La NOTA o mensaje breve (para quién, qué le digo). La LISTA (de compras, de tareas, de útiles). La INVITACIÓN (a quién, a qué, cuándo y dónde). Para qué sirve cada texto. Escritura de textos funcionales cortos con sentido. Uso de mayúscula al inicio y punto al final.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','2°',2,
 'Jugamos con las palabras: abecedario, sílabas y signos',
 'El abecedario y el orden alfabético. Las sílabas: separar palabras en sílabas (palmadas), palabras de 1, 2, 3 y más sílabas. Familias de palabras y palabras que riman. Los signos de interrogación (¿?) y de exclamación (¡!) y su entonación. La mayúscula en nombres propios y al inicio de la oración. El juego con la lengua como camino para leer y escribir mejor.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','2°',2,
 'Adición y sustracción con reagrupación hasta 100',
 'La reagrupación o "llevar": cuando las unidades suman 10 o más. Algoritmo de la adición con reagrupación hasta 100. La sustracción con desagrupación o "prestar". Estrategias con material concreto (base 10, semillas, palillos en grupos de 10). Resolución de problemas cotidianos de juntar, agregar, quitar y comparar. Verificación del resultado.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','2°',2,
 'Empezamos a multiplicar: grupos iguales, dobles y tablas del 2 y el 5',
 'La multiplicación como suma de grupos iguales (3 grupos de 4 = 4 + 4 + 4 = 12). El signo ×. El doble de un número. Construcción de las tablas del 2 y del 5 con material concreto y conteo de 2 en 2 y de 5 en 5. Representación con dibujos y arreglos rectangulares. Resolución de problemas sencillos de grupos iguales del contexto familiar y comunitario.',
 3, 4, 'Educación productiva', ''),
('Primaria','Matemática','2°',2,
 'Figuras geométricas, medidas y el dinero',
 'Figuras planas: círculo, cuadrado, triángulo y rectángulo; sus características (lados y vértices). Cuerpos del entorno (caja, pelota, lata). Medidas de longitud no convencionales (palmos, pasos) y convencionales (el centímetro y la regla). Nociones de tiempo: días de la semana, meses y el reloj en horas. El dinero boliviano: monedas y billetes, comprar y dar vuelto en situaciones sencillas.',
 5, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','2°',2,
 'Las plantas: partes, cuidado y utilidad',
 'Partes de la planta: raíz, tallo, hojas, flor y fruto. Lo que la planta necesita para vivir: agua, luz, aire y suelo. La utilidad de las plantas: alimento, sombra, medicina, oxígeno. Plantas útiles de Bolivia (papa, maíz, manzanilla). El cultivo y cuidado de una planta. Respeto por las plantas como seres vivos de la Madre Tierra.',
 1, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','2°',2,
 'Los animales y dónde viven',
 'Características de los animales. Animales domésticos y salvajes. Dónde viven (en la tierra, en el agua, en el aire) y de qué se alimentan (comen plantas, comen otros animales). El nacimiento: de huevo o del vientre de la madre. Animales de las regiones de Bolivia (llama, cóndor, jaguar, bufeo). El cuidado y respeto por los animales.',
 3, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','2°',2,
 'Mis sentidos y el cuidado de mi cuerpo',
 'Los cinco sentidos y sus órganos: vista (ojos), oído (oídos), olfato (nariz), gusto (lengua) y tacto (piel). Para qué nos sirven y cómo nos cuidan del peligro. El cuidado de los sentidos. La higiene personal (lavado de manos, dientes, baño). La alimentación saludable y el agua. El descanso y el juego. El respeto a las personas con alguna discapacidad sensorial.',
 5, 4, 'Educación inclusiva', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','2°',2,
 'El tiempo pasa: antes y ahora',
 'Las nociones de pasado, presente y futuro. Antes y ahora: cómo hemos cambiado desde que nacimos. La historia personal y familiar (mi nacimiento, mis primeros pasos, mi primer día de escuela). Los objetos de antes y de ahora. La línea de tiempo personal sencilla. Los relatos de los abuelos sobre cómo era la vida antes.',
 1, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','2°',2,
 'Bolivia, mi país: símbolos patrios y departamentos',
 'Bolivia, nuestro país. Los símbolos patrios: la bandera tricolor, el escudo, el himno nacional, la wiphala, la flor de la cantuta y el patujú, el cóndor. El respeto a los símbolos patrios. El mapa de Bolivia y sus 9 departamentos y sus capitales (de forma sencilla). Bolivia como un país de muchos pueblos y culturas.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','2°',2,
 'Las fiestas y tradiciones de mi tierra',
 'Las fiestas y tradiciones de la comunidad y de Bolivia. Las danzas y la música (Carnaval, Gran Poder, Pujllay, Anata). Las comidas típicas. Los trajes y la vestimenta tradicional. Las costumbres que se transmiten de los abuelos. El valor de las tradiciones como parte de nuestra identidad y el respeto a la diversidad cultural.',
 5, 4, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El cuento viajero"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='El cuento: escuchamos, comprendemos y creamos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra narra un cuento boliviano corto con voces y gestos. Los niños escuchan con atención y luego responden con alegría: ¿Quiénes salían en el cuento? ¿Dónde pasaba? ¿Qué pasó primero? ¿Cómo terminó? Recordamos juntos el cuento ayudándonos con preguntas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que un CUENTO tiene tres partes: el INICIO (se presentan los personajes y el lugar), el DESARROLLO (lo que pasa, el problema) y el FINAL (cómo termina). Conocemos a los PERSONAJES y el LUGAR. Con tarjetas de imágenes del cuento, ordenamos juntos qué pasó primero, qué después y qué al final. Usamos las palabras: primero, luego, después y al final. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Creamos "El cuento viajero": en grupos, los niños reciben 3 imágenes (inicio, desarrollo y final) y inventan un cuento ordenándolas. Lo cuentan y la maestra ayuda a escribirlo. Luego cada niño dibuja su parte favorita y escribe una oración sobre ella. Juntamos los dibujos en un librito de cuentos del aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos con palabras sencillas: ¿Qué aprendí hoy sobre los cuentos? ¿Cómo lo aprendí? ¿Qué parte del cuento me gustó más: el inicio, el medio o el final? ¿Qué cuento me cuentan en mi casa? Valoramos los cuentos como una forma linda de imaginar y compartir. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de escuchar y crear cuentos, participa con entusiasmo y respeta los cuentos e ideas de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce las partes del cuento (inicio, desarrollo y final), sus personajes y el lugar donde ocurre.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Ordena la secuencia de un cuento, lo recrea con palabras propias y escribe una oración sobre él.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El cuento viajero',
    'Escucha, ordenamiento y recreación de un cuento con imágenes y creación de un librito de cuentos del aula.',
    'creativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "El cartero del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='Textos para comunicarnos: la nota, la lista y la invitación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra una nota ("Mamá, fui a jugar"), una lista de compras y una invitación de cumpleaños. Los niños observan y responden: ¿Para qué sirve cada una? ¿Cuál usamos para invitar? ¿Cuál para no olvidar lo que vamos a comprar? Conversamos sobre cuándo usamos estos textos en casa. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos tres textos útiles: la NOTA (un mensaje corto: a quién y qué le digo), la LISTA (cosas anotadas una debajo de otra) y la INVITACIÓN (a quién invito, a qué, cuándo y dónde). Vemos que cada uno sirve para algo distinto. Aprendemos a empezar con mayúscula y terminar las oraciones con punto. Escribimos juntos un ejemplo de cada uno en la pizarra. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos a "El cartero del aula": cada niño escribe una nota corta a un compañero, hace una lista de 5 útiles que necesita y crea una invitación para una actividad del curso. Decoran su invitación. El "cartero" reparte las notas y cada uno lee la que recibió. Exponemos las invitaciones en el aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la nota, la lista y la invitación? ¿Cómo lo aprendí? ¿Cuál me gustó más escribir? ¿Para qué me sirven estos textos en mi vida? Valoramos la escritura como una forma de comunicarnos y organizarnos cada día. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la escritura para comunicarse y organizarse y respeta los mensajes que escriben sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce para qué sirven la nota, la lista y la invitación y sus elementos básicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe una nota, una lista y una invitación sencillas con mayúscula inicial y punto final.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El cartero del aula',
    'Escritura de notas, listas e invitaciones sencillas con un juego de cartero para repartir los mensajes.',
    'productiva', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "El juego de las palabras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='Jugamos con las palabras: abecedario, sílabas y signos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Cantamos la canción del abecedario y damos palmadas separando en sílabas nuestros nombres (Ma-rí-a, Juan). Los niños cuentan cuántas palmadas tiene cada nombre. Jugamos a decir palabras que empiezan con una letra. Despertamos el gusto por jugar con los sonidos de las palabras. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos el ABECEDARIO y el ORDEN ALFABÉTICO. Separamos palabras en SÍLABAS con palmadas y las clasificamos por cantidad de sílabas (1, 2, 3 o más). Descubrimos palabras que RIMAN (gato-pato). Aprendemos los signos de PREGUNTA (¿?) y de EXCLAMACIÓN (¡!) y cómo cambian la voz al leer. Recordamos la MAYÚSCULA en los nombres propios y al empezar una oración. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos a "El juego de las palabras" por estaciones: en una, ordenan tarjetas de palabras por la primera letra (orden alfabético); en otra, clasifican palabras según sus sílabas; en otra, buscan parejas que rimen; y en otra, leen oraciones con ¿? y ¡! con la entonación correcta. Cada niño escribe 3 nombres propios con mayúscula y una pregunta con sus signos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí jugando con las palabras? ¿Cómo lo aprendí? ¿Qué juego me gustó más? ¿Para qué me sirve conocer el abecedario y las sílabas? Valoramos que jugar con las palabras nos ayuda a leer y escribir mejor cada día. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Participa con alegría en los juegos con la lengua y colabora respetando los turnos de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce el abecedario y el orden alfabético, separa palabras en sílabas y reconoce los signos de interrogación y exclamación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Ordena palabras alfabéticamente, las separa en sílabas y escribe nombres propios y preguntas con sus signos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El juego de las palabras',
    'Juego por estaciones con el abecedario, las sílabas, las rimas y los signos de interrogación y exclamación.',
    'ludica', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Sumamos y restamos llevando"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Adición y sustracción con reagrupación hasta 100';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Con palillos en grupos de 10 y sueltos, resolvemos un problema: "Tengo 27 figuritas y me regalan 18, ¿cuántas tengo?". Los niños juntan y descubren que 7 + 8 forman más de 10, así que hacen un nuevo grupo de 10. Conversamos sobre qué pasa cuando las unidades pasan de 10. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a SUMAR LLEVANDO (reagrupación): cuando las unidades suman 10 o más, formamos una decena y la "llevamos" a las decenas. Aprendemos a RESTAR PRESTANDO (desagrupación): cuando no alcanzan las unidades, pedimos prestada una decena. Lo mostramos con material de base 10 y con el algoritmo vertical. Repasamos que sumar y restar son operaciones contrarias. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En parejas, los niños resuelven problemas cotidianos de juntar, agregar, quitar y comparar (compras, figuritas, frutas) usando primero material concreto y luego el algoritmo con reagrupación. Cada niño inventa un problema de su vida con suma o resta llevando, lo dibuja y lo resuelve. Verificamos los resultados juntos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre sumar y restar llevando? ¿Cómo lo aprendí con los palillos? ¿Qué fue lo más difícil? ¿Dónde sumo y resto en mi casa? Valoramos el esfuerzo y compartimos un problema que resolvimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Demuestra esfuerzo y perseverancia al resolver, comparte sus estrategias y valora la matemática en la vida diaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la reagrupación en la adición y la desagrupación en la sustracción hasta 100.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve adiciones y sustracciones con reagrupación hasta 100 y problemas cotidianos con material y algoritmo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sumamos y restamos llevando',
    'Adición y sustracción con reagrupación hasta 100 con material de base 10 y problemas cotidianos.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "Grupos iguales: empezamos a multiplicar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Empezamos a multiplicar: grupos iguales, dobles y tablas del 2 y el 5';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Repartimos semillas en grupos iguales: "Hagamos 4 montoncitos de 2 semillas cada uno. ¿Cuántas hay en total?". Los niños cuentan de 2 en 2. Luego hacemos grupos de 5 y contamos de 5 en 5. Conversamos: ¿hay una forma más rápida que contar uno por uno? Despertamos la idea de la multiplicación. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos que MULTIPLICAR es sumar GRUPOS IGUALES: 3 grupos de 4 es 4 + 4 + 4 = 12, que se escribe 3 × 4 = 12. Conocemos el signo ×. Aprendemos el DOBLE de un número (el doble de 5 es 10). Construimos juntos la TABLA DEL 2 (contando de 2 en 2) y la TABLA DEL 5 (de 5 en 5) con material y dibujos en filas y columnas (arreglos). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Jugamos a formar grupos iguales con material y a escribir la multiplicación que representa cada uno. Cada niño dibuja arreglos (filas de igual cantidad) y escribe la multiplicación. Resolvemos problemas sencillos de grupos iguales ("4 bolsas con 5 panes cada una"). Armamos entre todos un cartel con las tablas del 2 y del 5. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la multiplicación? ¿Cómo lo aprendí con los grupos? ¿Por qué multiplicar es más rápido que sumar muchas veces? ¿Dónde veo grupos iguales en mi casa? Compartimos la tabla que más nos gustó aprender. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con interés y perseverancia, colabora con sus compañeros y valora la utilidad de la multiplicación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la multiplicación como suma de grupos iguales, el doble y las tablas del 2 y del 5.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Representa grupos iguales y arreglos, escribe la multiplicación correspondiente y resuelve problemas sencillos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Grupos iguales: empezamos a multiplicar',
    'Iniciación a la multiplicación como suma de grupos iguales con dobles y las tablas del 2 y el 5.',
    'ludica', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Figuras, medidas y monedas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Figuras geométricas, medidas y el dinero';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Buscamos figuras en el aula: la ventana (rectángulo), el reloj (círculo), una señal (triángulo). Los niños nombran las formas que ven. Luego medimos la mesa con palmos y comparamos. Mostramos monedas y billetes de Bolivia y preguntamos: ¿cuánto cuesta un pan? Despertamos el interés por las figuras, las medidas y el dinero. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las FIGURAS PLANAS (círculo, cuadrado, triángulo, rectángulo) y contamos sus lados y vértices. Conocemos cuerpos del entorno (caja, pelota, lata). Aprendemos a MEDIR con palmos y pasos, y con la regla en centímetros. Repasamos los DÍAS de la semana y el RELOJ en horas. Conocemos el DINERO boliviano (monedas y billetes) y cómo se usa para comprar y dar vuelto. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En estaciones: una de figuras (arman dibujos con figuras geométricas y cuentan lados); una de medidas (miden objetos con palmos y con regla); una de tiempo (ubican días y leen horas en punto); y una "tiendita" donde compran con monedas didácticas y dan vuelto. Cada niño registra en su cuaderno lo que hizo en una estación. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las figuras, las medidas y el dinero? ¿Cómo lo aprendí en las estaciones? ¿Qué estación me gustó más? ¿Dónde uso esto en mi vida (la tienda, el reloj, las formas)? Compartimos algo que medimos o compramos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con entusiasmo en las estaciones, trabaja con orden y valora el uso de las medidas y el dinero en la vida diaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce las figuras planas y sus elementos, las medidas de longitud y tiempo y el dinero boliviano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Identifica figuras, mide longitudes, lee el reloj en horas y compra y da vuelto con dinero en situaciones sencillas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Figuras, medidas y monedas',
    'Estaciones de figuras geométricas, medición con palmos y regla, el reloj y una tiendita con dinero boliviano.',
    'investigativa', 4, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Sembramos y cuidamos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=2 AND titulo='Las plantas: partes, cuidado y utilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Observamos una planta de verdad con lupa y la tocamos con cuidado. Los niños señalan sus partes y dicen lo que ven. Conversamos: ¿Qué necesita la planta para vivir? ¿Las plantas toman agua? ¿Comen? Recogemos las ideas de los niños antes de aprender. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las PARTES de la planta y para qué sirven: la RAÍZ (toma agua y la sostiene), el TALLO (la sostiene y lleva el agua), las HOJAS (fabrican el alimento), la FLOR y el FRUTO (con las semillas). La planta necesita AGUA, LUZ, AIRE y SUELO. Aprendemos que las plantas nos dan alimento, sombra, medicina y el aire que respiramos. Conocemos plantas útiles de Bolivia. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Cada niño siembra una semilla en un vaso con tierra o algodón húmedo y le pone su nombre. La colocamos junto a la ventana. Empezamos un "diario de mi planta" donde cada día dibujamos cómo va creciendo y anotamos si le dimos agua. Dibujamos también las partes de una planta y las rotulamos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las plantas? ¿Cómo lo aprendí sembrando? ¿Qué pasa si me olvido de regar mi planta? ¿Cómo cuido las plantas de mi casa? Valoramos las plantas como seres vivos de la Madre Tierra que debemos cuidar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora las plantas como seres vivos y demuestra responsabilidad y cuidado al sembrar y observar su planta.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce las partes de la planta y sus funciones, lo que necesita para vivir y su utilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Siembra y cuida una planta, registra su crecimiento en un diario y rotula las partes de la planta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sembramos y cuidamos',
    'Siembra de una semilla con diario de crecimiento, reconociendo las partes, necesidades y utilidad de las plantas.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "El mundo de los animales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=2 AND titulo='Los animales y dónde viven';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Jugamos a imitar animales con sonidos y movimientos, y los demás adivinan. Conversamos: ¿Qué animales conoces? ¿Cuáles viven en tu casa y cuáles en el campo? ¿Dónde vive cada uno? Recogemos lo que los niños saben sobre los animales de su entorno. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos sobre los ANIMALES: los DOMÉSTICOS (viven con las personas: perro, gallina, llama) y los SALVAJES (viven libres: cóndor, jaguar). Dónde viven: en la TIERRA, en el AGUA o en el AIRE. De qué se alimentan (plantas u otros animales). Cómo nacen: de HUEVO (gallina, pez) o del vientre de la madre (perro, vaca). Conocemos animales de las regiones de Bolivia. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos, los niños clasifican tarjetas de animales: domésticos/salvajes, dónde viven y cómo nacen. Cada niño elige un animal boliviano, lo dibuja y completa una mini-ficha (dónde vive, qué come, cómo nace). Armamos un mural "Los animales de Bolivia" con todos los dibujos por regiones. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los animales y dónde viven? ¿Cómo lo aprendí? ¿Qué animal me gustó más conocer? ¿Cómo cuido a los animales? Valoramos a los animales como seres vivos que merecen respeto y cuidado. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Muestra respeto y cuidado por los animales y participa con interés en las actividades de observación y clasificación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce animales domésticos y salvajes, dónde viven, qué comen y cómo nacen, con ejemplos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Clasifica animales según criterios sencillos y elabora una ficha de un animal boliviano.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de los animales',
    'Clasificación de animales domésticos y salvajes por dónde viven, qué comen y cómo nacen, con un mural de la fauna de Bolivia.',
    'ludica', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Exploro con mis sentidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=2 AND titulo='Mis sentidos y el cuidado de mi cuerpo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Con los ojos cerrados, los niños adivinan un sonido, un olor (una fruta), una textura (algodón, lija) y un sabor seguro. Al abrir los ojos conversamos: ¿cómo supieron qué era sin ver? ¿qué parte del cuerpo usaron? Despertamos la idea de los cinco sentidos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los CINCO SENTIDOS y sus órganos: la VISTA (ojos), el OÍDO (oídos), el OLFATO (nariz), el GUSTO (lengua) y el TACTO (piel). Cada sentido nos da información y nos cuida del peligro. Aprendemos a cuidar nuestros sentidos y el cuerpo: lavarnos las manos y los dientes, bañarnos, comer sano y tomar agua, dormir bien. Aprendemos a respetar a las personas que no pueden ver u oír. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Montamos estaciones de los sentidos con retos sencillos (reconocer sonidos, olores, sabores, texturas y colores). Cada niño registra en una ficha qué sentido usó en cada estación. Luego dibujamos "Mi cuerpo sano": el plato saludable, lavarse las manos, dormir y jugar, y elaboramos juntos los acuerdos de higiene del aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre mis sentidos y el cuidado de mi cuerpo? ¿Cómo lo aprendí? ¿Qué sentido me sorprendió más? ¿Qué hábito de cuidado voy a mejorar? Valoramos nuestro cuerpo y nos comprometemos a cuidarlo cada día. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora su cuerpo y sus sentidos, practica hábitos de higiene y respeta a las personas con alguna discapacidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce los cinco sentidos y sus órganos y los hábitos de higiene y alimentación saludable.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Explora con los sentidos en las estaciones y representa hábitos de cuidado del cuerpo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploro con mis sentidos',
    'Estaciones de los cinco sentidos y representación de los hábitos de higiene y alimentación saludable.',
    'productiva', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "La máquina del tiempo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='El tiempo pasa: antes y ahora';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'La maestra muestra una foto de un bebé y una de un niño grande, y objetos de antes y de ahora (una radio vieja y un celular). Los niños comparan: ¿qué cambió? Conversamos: ¿Cómo eran ustedes de bebés? ¿Qué hacen ahora que antes no podían? Despertamos la idea del paso del tiempo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos las palabras del tiempo: PASADO (lo que ya pasó), PRESENTE (ahora) y FUTURO (lo que vendrá). Aprendemos a usar "antes" y "ahora". Vemos que las personas y las cosas CAMBIAN con el tiempo: crecemos, aprendemos, y los objetos también cambian. Conocemos qué es una LÍNEA DE TIEMPO: poner en orden lo que pasó primero y después. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada niño elabora "Mi línea de tiempo" en una tira de papel con 4 momentos de su vida (bebé, primeros pasos, primer día de escuela, ahora), con dibujos en orden. Con ayuda de la familia, traen un dato de cómo era la vida antes (un juego, una comida) y lo comparten. Hacemos un cuadro de "Antes y ahora". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el antes y el ahora? ¿Cómo lo aprendí? ¿Cómo he cambiado desde que nací? ¿Qué me contó mi familia sobre antes? Valoramos nuestra historia y a las personas mayores que recuerdan cómo era la vida antes. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora su historia personal y familiar y aprecia los relatos de las personas mayores sobre el pasado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende las nociones de pasado, presente y futuro y reconoce los cambios entre el antes y el ahora.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo personal y compara objetos y costumbres del antes y el ahora.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La máquina del tiempo',
    'Nociones de pasado y presente con una línea de tiempo personal y la comparación del antes y el ahora.',
    'cultural', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Conozco mi Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='Bolivia, mi país: símbolos patrios y departamentos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos la bandera, el escudo y la wiphala, y escuchamos un fragmento del himno. Los niños comentan: ¿Dónde han visto la bandera? ¿De qué colores es? ¿Saben cómo se llama nuestro país? Conversamos con orgullo sobre Bolivia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que nuestro país es BOLIVIA y conocemos sus SÍMBOLOS PATRIOS: la BANDERA tricolor (rojo, amarillo y verde), el ESCUDO, el HIMNO NACIONAL, la WIPHALA, la flor de la CANTUTA y el PATUJÚ, y el CÓNDOR. Aprendemos a respetarlos. Conocemos que Bolivia tiene 9 DEPARTAMENTOS y los ubicamos en el mapa de forma sencilla. Bolivia es un país de muchos pueblos y culturas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada niño colorea la bandera y la wiphala con sus colores correctos y dibuja un símbolo patrio que le guste, escribiendo su nombre. Entre todos armamos un mapa grande de Bolivia y ubicamos los 9 departamentos con su nombre. Señalamos en cuál vivimos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre Bolivia y sus símbolos? ¿Cómo lo aprendí? ¿Por qué debemos respetar la bandera y el himno? ¿En qué departamento vivo? Valoramos a Bolivia, nuestro país, con orgullo y respeto. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Demuestra respeto y orgullo por Bolivia y sus símbolos patrios y valora la diversidad de pueblos del país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los símbolos patrios de Bolivia y sabe que el país tiene 9 departamentos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa los símbolos patrios y ubica los departamentos de Bolivia en un mapa sencillo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Conozco mi Bolivia',
    'Reconocimiento de los símbolos patrios y los 9 departamentos de Bolivia con un mapa del aula.',
    'investigativa', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "La fiesta de mi comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='Las fiestas y tradiciones de mi tierra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes o un video corto de danzas y fiestas bolivianas (Carnaval, Caporales, Tinku). Los niños observan los trajes y los colores y conversan: ¿Han visto estas fiestas? ¿Alguien de tu familia baila? ¿Qué fiesta hay en tu comunidad? Recogemos sus experiencias con alegría. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que las TRADICIONES son las costumbres que nos enseñan nuestros abuelos y se repiten cada año: las FIESTAS, las DANZAS, la MÚSICA, las COMIDAS típicas y la vestimenta. Conocemos algunas fiestas de Bolivia (Carnaval de Oruro, Gran Poder, Pujllay, Anata). Aprendemos que cada comunidad tiene sus propias fiestas y que son parte de lo que somos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Preparamos una pequeña "Fiesta de mi comunidad" en el aula: cada niño dibuja una danza, un traje o una comida típica de su tierra y cuenta qué es. Decoramos un rincón festivo. Si se puede, aprendemos unos pasos de una danza sencilla o compartimos un dulce típico traído de casa. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Disfrutamos del rincón festivo y reflexionamos: ¿Qué aprendí sobre las fiestas de mi tierra? ¿Cómo lo aprendí? ¿Qué fiesta me gusta más y por qué? ¿Qué tradición quiero que no se pierda? Valoramos nuestras fiestas y tradiciones con alegría y orgullo. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora y disfruta las fiestas y tradiciones de su comunidad y de Bolivia y respeta la diversidad cultural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce las fiestas, danzas, comidas y costumbres de su comunidad y de Bolivia como parte de su identidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa una fiesta, danza o comida típica y participa en la recreación de una fiesta de la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fiesta de mi comunidad',
    'Recreación de una fiesta tradicional con danzas, trajes y comidas típicas, valorando las costumbres de la comunidad.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 2 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '2°' AND c.trimestre = 2;

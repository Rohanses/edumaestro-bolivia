-- ════════════════════════════════════════════════════════════════════
-- EduMaestro · Catálogo SEP · Primaria · Trimestre 1 (grados 1°-6°)
-- Bundle regenerado 2026-06-19 (fix enfoque y costo_aprox).
-- PRERREQUISITO: schema-v2.sql ya ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ─────────── iteracion-2a-primaria-1grado-trim1.sql ───────────

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2a — Primaria · 1° Grado · Trimestre 1 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Base: Planes y Programas Primaria SEP 2023 + RM 0001/2026
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: ejecutar schema-v2.sql primero.
-- Cada secuencia se inserta en su propio bloque DO $$ para evitar
-- conflictos de variables entre bloques.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes × 4 áreas = 8 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','1°',1,1,
 'Desarrolla la conciencia fonológica reconociendo vocales, consonantes iniciales y sílabas directas en palabras significativas de su entorno familiar y comunitario, mediante actividades lúdicas de escucha, habla y escritura inicial, para fortalecer las habilidades comunicativas orales y escritas en castellano.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en fonología y oralidad. Verbo: Desarrolla.'),
('Primaria','Comunicación y Lenguajes','1°',1,1,
 'Reconoce y traza las letras del abecedario asociando cada grafía con su fonema, escribe su nombre y palabras simples de su contexto comunitario, a través del juego, la manipulación de materiales y la producción de textos breves ilustrados, para iniciarse en la lectura y escritura convencional.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva'],
 'Variante B: énfasis en escritura inicial. Verbo: Reconoce y traza.'),

-- MATEMÁTICA
('Primaria','Matemática','1°',1,1,
 'Reconoce, lee, escribe y compara números naturales del 0 al 20, usando elementos del entorno natural y cultural como material de conteo, para desarrollar el pensamiento lógico-matemático y la resolución de situaciones problemáticas sencillas de la vida familiar y comunitaria.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en número y conteo. Verbo: Reconoce.'),
('Primaria','Matemática','1°',1,1,
 'Resuelve adiciones sencillas con números naturales hasta 20 aplicando el algoritmo de la suma en situaciones problemáticas del contexto familiar (compras, repartos, distribuciones), para fortalecer el cálculo mental y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en adición aplicada. Verbo: Resuelve.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','1°',1,1,
 'Identifica las partes externas del cuerpo humano, los sentidos y sus funciones, practicando hábitos de higiene personal en la familia, la escuela y la comunidad, para asumir el cuidado integral de la salud en armonía con la Madre Tierra.',
 1, ARRAY['Educación inclusiva','Educación productiva territorial'],
 'Variante A: énfasis en cuerpo y salud. Verbo: Identifica.'),
('Primaria','Ciencias Naturales','1°',1,1,
 'Describe las características y funciones de los animales y las plantas de su comunidad, clasificándolos según criterios sencillos, a través de la observación directa y la investigación en el entorno, para valorar la biodiversidad local y su importancia para la vida comunitaria.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: énfasis en seres vivos del entorno. Verbo: Describe.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','1°',1,1,
 'Reconoce la estructura y los roles de la familia en su contexto comunitario y cultural, identifica los espacios de la comunidad y practica los derechos y deberes de la niñez, para fortalecer su identidad, la convivencia armónica y la participación comunitaria.',
 1, ARRAY['Educación comunitaria','Despatriarcalización'],
 'Variante A: énfasis en familia, comunidad y derechos. Verbo: Reconoce.'),
('Primaria','Ciencias Sociales','1°',1,1,
 'Describe las características de su familia y comunidad valorando la diversidad cultural, reconoce los servicios públicos del entorno y ejerce sus derechos y deberes con responsabilidad, a través de la participación en actividades comunitarias, para construir una convivencia inclusiva y solidaria.',
 2, ARRAY['Educación comunitaria','Educación intracultural, intercultural y plurilingüe'],
 'Variante B: énfasis en diversidad y servicios. Verbo: Describe.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','1°',1,
 'Conciencia fonológica: vocales y letras iniciales',
 'Identificación y discriminación de los fonemas vocálicos (a, e, i, o, u). Reconocimiento de consonantes de uso frecuente: m, p, s, l, t, d, n, r. Asociación fonema-grafema. Juegos de sonidos: palabras que empiezan igual, palabras que riman. Reconocimiento de palabras en castellano y/o en lengua originaria del entorno.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','1°',1,
 'Sílabas directas y palabras simples con sentido',
 'Formación y lectura de sílabas directas (ma, me, mi, mo, mu; pa, pe, pi, po, pu; sa, se, si...). Segmentación silábica de palabras bisílabas y trisílabas del entorno: mamá, papá, mesa, pato, luna, mano, sala, puma. Clasificación de palabras por cantidad de sílabas.',
 2, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','1°',1,
 'Escritura inicial: mi nombre, letras y palabras con sentido',
 'Trazado correcto de letras mayúsculas y minúsculas aprendidas. Escritura del propio nombre y apellido con autonomía. Copia y escritura de palabras simples de su entorno. Producción de texto breve ilustrado (2-3 palabras o una oración). Distinción entre dibujo y escritura.',
 4, 4, 'Educación productiva', ''),

-- MATEMÁTICA
('Primaria','Matemática','1°',1,
 'Números naturales del 0 al 20: conteo, lectura y escritura',
 'Conteo oral y con material concreto hasta 20. Lectura y escritura de numerales del 0 al 20. Correspondencia uno a uno entre cantidad y numeral. Identificación del antecesor y sucesor. Representación en la recta numérica. Uso de elementos naturales para contar: semillas, piedritas, hojas.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','1°',1,
 'Comparación y orden de cantidades hasta 20',
 'Comparación de conjuntos usando los signos >, < e =. Ordenamiento de números de menor a mayor y de mayor a menor. Identificación de cuál es más y cuál es menos en situaciones concretas. Estimación y verificación de cantidades en el entorno comunitario.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','1°',1,
 'Adición de números naturales hasta 20',
 'Concepto de suma como reunir o juntar. Algoritmo de la adición sin reagrupación con números hasta 20. Resolución de situaciones problemáticas sencillas: compras en la tienda, reparto de alimentos, distribución de materiales. Registro en el cuaderno con operación y resultado.',
 4, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','1°',1,
 'El cuerpo humano: partes externas, los sentidos y la higiene',
 'Partes externas del cuerpo: cabeza, tronco y extremidades. Los cinco sentidos: vista, oído, olfato, gusto, tacto; sus órganos y cuidado. Hábitos de higiene: lavado de manos, aseo corporal, cepillado de dientes, corte de uñas. Importancia de la salud para el aprendizaje y la convivencia.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','1°',1,
 'Los animales de la comunidad: características y clasificación',
 'Animales domésticos y silvestres del entorno comunitario. Características externas: cubierta corporal (pelaje, plumas, escamas), número de patas, desplazamiento. Clasificación sencilla: salvajes/domésticos, con o sin pelo, que vuelan/nadan/caminan. Importancia de los animales para la comunidad.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','1°',1,
 'Las plantas: partes, funciones y utilidad para la comunidad',
 'Partes de la planta: raíz, tallo, hojas, flores y frutos. Función de cada parte. Plantas del entorno comunitario: alimenticias, medicinales y ornamentales. Cuidado y valoración de las plantas como parte de la Madre Tierra. Observación y registro del crecimiento de una planta.',
 4, 4, 'Educación productiva territorial', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','1°',1,
 'La familia: tipos, roles y valores comunitarios',
 'Tipos de familia: nuclear, extensa, monoparental. Roles de cada integrante en la familia. Valores de convivencia familiar: respeto, solidaridad, responsabilidad, cariño. La familia como núcleo de la comunidad. Diversidad de familias en el entorno cultural.',
 1, 4, 'Educación comunitaria', ''),
('Primaria','Ciencias Sociales','1°',1,
 'La comunidad y sus espacios: plaza, mercado, escuela, posta',
 'Espacios de la comunidad: plaza central, mercado, unidad educativa, posta de salud, iglesia, campo deportivo. Función social de cada espacio. Los trabajadores de la comunidad y sus roles. Normas de convivencia en los espacios públicos.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Ciencias Sociales','1°',1,
 'Derechos y deberes de la niñez boliviana',
 'Los derechos de la niñez: a la educación, la salud, el juego, la identidad, la familia, la protección. Los deberes en la familia y la escuela: responsabilidad, respeto, participación. Convenio sobre los Derechos del Niño (nivel básico). Actitudes de buen ciudadano desde la infancia.',
 4, 4, 'Despatriarcalización', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS — Bloque por bloque (DO $$)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · Contenido 1 · "Ruleta de vocales y sonidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='Conciencia fonológica: vocales y letras iniciales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Nos sentamos en ronda y jugamos a "¿Con qué letra empieza?" mientras la maestra gira una ruleta casera con imágenes de objetos del entorno (olla, mamá, puma, sol, luna, mano, pato). Al caer la imagen, cada niño y niña dice su nombre y exagera el sonido inicial: "¡sss-ol!", "¡mmm-amá!". Luego buscamos en el aula objetos que empiecen con cada vocal: señalamos la oreja (o), la acuarela (a), el imán (i), etc. Finalmente escuchamos una canción de las vocales y la repetimos con palmadas. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Conocemos las cinco vocales con su nombre, sonido y grafía en la pizarra: "La letra A suena /a/ como en aguayo y en ají." Aprendemos que cada vocal tiene una boca diferente al pronunciarla (nos miramos en un espejo o imagen). La maestra escribe en la pizarra palabras del contexto: mamá, olla, uva, iglesia, escuela; los estudiantes subrayan las vocales que encuentran. Comparamos palabras en castellano con palabras equivalentes en lengua originaria del entorno para notar semejanzas de sonidos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Elaboramos en grupos un "Mural de las vocales": en cartulina grande dibujamos y recortamos imágenes que empiecen con cada vocal (de revistas, dibujos propios o recortes del periódico) y las pegamos bajo la letra correspondiente. Individualmente, completamos en el cuaderno una ficha de vocales: escribimos la letra grande y pequeña y dibujamos un objeto que empiece con ella. En casa, buscamos y traemos el nombre de un alimento de nuestra comunidad para cada vocal. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Cerramos el círculo de aprendizaje: respondemos en voz alta o con dibujos en el cuaderno: ¿Qué aprendí hoy sobre las letras y los sonidos? ¿Cómo me di cuenta de que una palabra empieza con "a" o con "m"? ¿En qué palabras de mi vida diaria escucho esos sonidos? ¿Qué se me hizo difícil al encontrar palabras? ¿Cómo podría seguir practicando en casa? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Participa con entusiasmo y respeto en los juegos de lenguaje, escuchando atentamente los aportes de sus compañeros sin interrumpirlos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Identifica y nombra las cinco vocales reconociendo su fonema y grafía, y distingue el sonido inicial de palabras simples de su entorno.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Pronuncia claramente palabras segmentando su sonido inicial y las asocia con su grafía, participando en juegos orales y actividades de escritura inicial guiada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Comunicación y Lenguajes','Primaria','material',
   'Ruleta de imágenes del entorno',
   'Ruleta casera elaborada con cartulina y un clip, con imágenes de objetos cotidianos de la comunidad (una por letra). Usada para juegos fonológicos.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ruleta de vocales y sonidos',
    'Juego de ruleta con imágenes del entorno para identificar el sonido inicial de palabras y asociar fonema con grafía.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · Contenido 1 · "Letras de arena y semillas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='Conciencia fonológica: vocales y letras iniciales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Preparamos bandejas o tapas de caja con arena fina, harina o sal gruesa (material del entorno). Cuando la maestra pronuncia una vocal (¡A!), trazamos la letra en la arena con el dedo índice y decimos en voz alta el nombre de una cosa que empiece con ese sonido. Rotamos las bandejas y repetimos con las cinco vocales. También formamos las letras con semillas (habas, maíz) sobre cartones oscuros para que resalten. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la diferencia entre letras y dibujos: "Las letras son signos que representan sonidos; juntas forman palabras." Analizamos con la maestra 5 palabras escritas en tarjetas grandes: identificamos cuántas letras tienen, cuáles son vocales. Conocemos que el castellano tiene 27 letras y las vocales son 5 especiales porque pueden sonar solas. Relacionamos cada vocal con un objeto del entorno cotidiano y comunitario. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Elaboramos individualmente un "Cuadernillo de vocales": 5 páginas, una por vocal. En cada página trazamos la letra grande con lápiz, la repasamos con marcador, pegamos 2 semillas o piedritas formando la letra y dibujamos 2 palabras que empiecen con ella. Al finalizar, presentamos nuestro cuadernillo a un compañero y le enseñamos los sonidos que descubrimos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos respondiendo: ¿Qué aprendí al trazar las letras en la arena? ¿Cuál vocal me costó más reconocer y por qué? ¿Cómo sé cuándo una palabra empieza con "e" o con "i"? ¿Para qué me sirve conocer las vocales en la vida de todos los días? Compartimos una palabra con compañero y le explicamos qué vocal tiene. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Demuestra cuidado y organización al trabajar con los materiales del aula, respetando el trabajo de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce que las letras representan sonidos, identifica las 5 vocales y distingue letras de dibujos en textos del entorno.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Traza correctamente las cinco vocales en distintos soportes (arena, cuaderno, cartón) asociándolas con palabras del entorno comunitario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Comunicación y Lenguajes','Primaria','material',
   'Bandeja de arena o harina para trazado',
   'Tapas de caja o bandejas planas con arena fina, harina o sal gruesa para trazar letras con el dedo. Material reciclado de bajo costo.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Letras de arena y semillas',
    'Trazado de vocales en arena y construcción con semillas para anclar la grafía a través del tacto y el movimiento.',
    'ludica', 4, 'naturales', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · Contenido 2 · "Tren de sílabas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec1_id uuid; v_rec2_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='Sílabas directas y palabras simples con sentido';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Jugamos al "Tren de sílabas": cada estudiante lleva una tarjeta con una sílaba (ma, me, mi, mo, mu, pa, pe, pi...). La maestra dice una palabra (ej. "puma") y los niños que tienen "pu" y "ma" corren y se juntan formando el vagón del tren. Contamos cuántos vagones (sílabas) tiene cada palabra palmoteando. Luego pronunciamos palabras del entorno en voz alta separando cada sílaba con un golpe de mano en el escritorio. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos qué es una sílaba: "La sílaba es cada golpe de voz al hablar." Analizamos con tarjetas la familia silábica de "m": ma-me-mi-mo-mu. Leemos juntos palabras que se forman: mamá, mano, mula, mesa, miel. Diferenciamos palabras monosílabas (sol, pan, luz), bisílabas (luna, pato, mesa) y trisílabas (madera, paloma, camino). Ordenamos tarjetas de sílabas para formar palabras conocidas. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Construimos en parejas el "Dado silábico": un dado de cartón con sílabas pegadas en cada cara (ma, pa, sa, la, mi, tu). Tiramos el dado y formamos una palabra con esa sílaba que empiece o termine así. Escribimos en el cuaderno 5 palabras que encontramos, las silabamos y las ilustramos con un dibujo. En casa practicamos diciendo 3 palabras de nuestra familia y contando sus sílabas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Respondemos en el cuaderno o en voz alta: ¿Qué es una sílaba y cómo la cuento? ¿Qué palabra nueva aprendí hoy y cuántas sílabas tiene? ¿Cómo me ayuda separar las sílabas cuando voy a escribir una palabra? ¿Qué fue lo más divertido del juego del tren? ¿Qué dificultad tuve al leer las sílabas? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Colabora activamente con su pareja o grupo, compartiendo materiales y celebrando los logros de sus compañeros durante el juego del tren de sílabas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Comprende que las palabras se forman con sílabas e identifica la cantidad de sílabas en palabras de dos y tres sílabas de uso frecuente.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Lee sílabas directas y forma palabras bisílabas y trisílabas combinando tarjetas, palmoteando la cantidad de sílabas con corrección.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Comunicación y Lenguajes','Primaria','material',
   'Tarjetas de sílabas (juego de tren)',
   'Tarjetas de cartulina o cartón con sílabas directas en letra grande y clara. Una sílaba por tarjeta. Suficientes para que cada estudiante tenga al menos una.')
  RETURNING id INTO v_rec1_id;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Comunicación y Lenguajes','Primaria','material',
   'Dado silábico de cartón',
   'Dado de cartón grande (10×10 cm) con una sílaba pegada en cada una de sus 6 caras. Se puede fabricar con cajas recicladas de medicamentos o leche.')
  RETURNING id INTO v_rec2_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Tren de sílabas',
    'Juego corporal en que los estudiantes se convierten en vagones de tren formando palabras con tarjetas de sílabas.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec1_id, v_rec2_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Com. y Lenguajes · Contenido 3 · "Mi primer librito ilustrado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='Escritura inicial: mi nombre, letras y palabras con sentido';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Cada estudiante practica escribir su nombre en la pizarrita individual o en el cuaderno: primero con el dedo en el aire imitando a la maestra, luego en grande sobre una hoja, finalmente en el cuaderno con tamaño normal. Practicamos el trazado de las letras aprendidas siguiendo el trazo desde arriba hacia abajo y de izquierda a derecha. Jugamos a "El cartero entrega": cada uno escribe su nombre en un sobre de papel y lo entrega al compañero de la derecha. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que la escritura sirve para comunicar ideas y guardar información. La maestra muestra el cartel del aula con los nombres de todos y señala que cada nombre es diferente y único. Analizamos la diferencia entre imprenta y cursiva (reconocemos ambas). Revisamos la postura correcta para escribir: posición del cuerpo, cómo se toma el lápiz, distancia entre los ojos y el cuaderno. Observamos un libro ilustrado y diferenciamos las imágenes del texto escrito. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Creamos "Mi primer librito ilustrado": doblamos 3 hojas para hacer un libro de 12 páginas. En la portada escribimos nuestro nombre y un dibujo de nosotros. En las páginas internas: en cada hoja escribimos una palabra aprendida (mamá, casa, luna, sol, agua, árbol, mano, pato), la silabamos y dibujamos lo que significa. Al finalizar, presentamos nuestro librito al grupo diciendo una palabra y su significado. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos sobre nuestro librito y respondemos: ¿Qué aprendí al escribir mi nombre y las palabras? ¿Cómo sé cuándo una letra está bien trazada? ¿Qué palabra me resultó más difícil de escribir? ¿Para qué me va a servir saber escribir? ¿Qué haré para practicar en casa? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora y cuida sus producciones escritas y las de sus compañeros, reconociendo el esfuerzo en cada trazo y cada palabra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce la función social de la escritura y reconoce el trazado correcto de las letras aprendidas en imprenta.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe su nombre con autonomía y copia palabras simples aprendidas con trazado legible, produciendo un texto breve ilustrado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi primer librito ilustrado',
    'Producción de un librito con las palabras aprendidas en el trimestre, ilustradas por el propio estudiante.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · Contenido 1 · "Saltando en la recta numérica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=1 AND titulo='Números naturales del 0 al 20: conteo, lectura y escritura';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Pegamos en el piso del aula (o en el patio) una recta numérica con papeles del 0 al 20. Los estudiantes se turnan: la maestra dice un número y el estudiante salta hasta él. Jugamos a "¿Quién llega primero?": dos estudiantes cuentan a la vez, uno de 1 en 1 y el otro da saltos de 2. Luego distribuimos semillas (maíz, habas) y cada grupo cuenta la cantidad que le tocó y escribe el número en la pizarrita. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Conocemos los números del 0 al 20: su nombre, su símbolo y la cantidad que representa. Aprendemos que el 0 significa "ninguno" y el 20 significa "veinte objetos". Identificamos en la recta numérica que cada número tiene un antecesor (el que va antes) y un sucesor (el que va después). La maestra escribe en la pizarra números en desorden y los estudiantes los ubican en la recta. Aprendemos a leer números en situaciones reales: fechas, edades, precios del mercado. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos en el cuaderno nuestra propia "Recta numérica ilustrada" del 0 al 20: escribimos cada número y debajo dibujamos la cantidad de puntos o estrellitas correspondientes. En grupos, ordenamos 20 tarjetas con números revueltos de menor a mayor y luego de mayor a menor. Finalmente, completamos una tabla con los antecesores y sucesores de 10 números dados por la maestra. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Cerramos el día respondiendo: ¿Qué aprendí sobre los números del 0 al 20? ¿Cómo cuento objetos sin perderme? ¿Para qué me sirve saber contar en mi vida diaria? ¿Qué número me costó más escribir? ¿Qué haré para practicar en casa? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Demuestra responsabilidad y entusiasmo al participar en actividades de conteo, respetando el turno y el ritmo de aprendizaje de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce los números naturales del 0 al 20, identifica su nombre, símbolo y la cantidad que representan, e identifica el antecesor y el sucesor de un número dado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Cuenta oralmente y con material concreto hasta 20, lee y escribe numerales del 0 al 20 con corrección, y los ubica en orden en la recta numérica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','material',
   'Semillas del entorno (maíz, habas, frejol)',
   'Semillas locales para conteo y representación de cantidades. Accesibles, culturalmente pertinentes y de costo cero para la comunidad.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Saltando en la recta numérica',
    'Recta numérica en el piso del aula para que los estudiantes practiquen el conteo y el orden con el cuerpo en movimiento.',
    'ludica', 4, 'naturales', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · Contenido 2 · "¿Cuál es más? ¿Cuál es menos?"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=1 AND titulo='Comparación y orden de cantidades hasta 20';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Formamos dos equipos. Cada equipo recibe una bolsa con semillas. Al contar, el equipo con más semillas gana la ronda. Usamos los brazos del cuerpo como la balanza: cuando uno tiene más, ese lado baja. Decimos en voz alta "8 es mayor que 5" o "3 es menor que 10" señalando con el brazo correspondiente. Jugamos también con naipes sencillos del 0 al 20: el que saca el mayor número lleva el par. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos los símbolos >, < e =: "El cocodrilo siempre abre la boca hacia el número más grande porque quiere comer más." Practicamos leer: "15 > 9 se lee: quince es mayor que nueve." La maestra presenta parejas de números en la pizarra y los estudiantes deciden qué símbolo corresponde. Contextualizamos con situaciones del mercado: "¿Tiene más manzanas la señora que tiene 12 o el señor que tiene 8?" (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Completamos en el cuaderno 15 ejercicios de comparación: __7__ __12__, __5__ __5__, __18__ __9__. En grupos de 4, ordenamos 10 tarjetas con números del 0 al 20 de menor a mayor y pegamos el resultado en una tira de papel. Finalmente resolvemos 3 situaciones problemáticas: "Ana tiene 14 plátanos y Beto tiene 9. ¿Quién tiene más? ¿Cuántos más tiene?" (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre comparar números? ¿Cómo decido cuál número es mayor sin contar con los dedos? ¿En qué situaciones de la vida real necesito comparar cantidades? ¿Cuál fue el ejercicio más difícil? ¿Cómo podría practicar comparar cantidades fuera del aula? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Acepta con deportividad los resultados del juego de comparación, valorando el esfuerzo propio y el de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el significado de los símbolos >, < e = e identifica cuál cantidad es mayor, menor o igual en pares de números hasta 20.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Compara correctamente pares de números hasta 20 usando los símbolos >, < e = y ordena conjuntos de números de menor a mayor en situaciones concretas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','juego',
   'Naipes numéricos del 0 al 20',
   'Baraja de 42 tarjetas con números del 0 al 20 (2 juegos). Elaborada con cartulina y marcador. Usada para juegos de mayor-menor y ordenamiento.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    '¿Cuál es más? ¿Cuál es menos?',
    'Juego de comparación con semillas y naipes que introduce los símbolos >, < e = en contextos cotidianos.',
    'ludica', 4, 'naturales', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Matemática · Contenido 3 · "La tiendita del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=1 AND titulo='Adición de números naturales hasta 20';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Organizamos una "tiendita del aula" con productos de juguete o recortes con precios sencillos (entre 1 y 10 Bs. cada uno). Por turnos, un estudiante es el vendedor y otro el comprador. El comprador elige 2 productos y debe sumar cuánto pagará en total. Usamos semillas como "monedas". Primero juntamos los 2 grupos de semillas en una sola pila y contamos el total. Verbalizamos: "Tengo 6 semillas de un producto y 4 del otro: 6 más 4 es igual a 10." (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Formalizamos el concepto de suma: "Sumar es juntar o reunir grupos de objetos." Aprendemos el símbolo + y el símbolo =. La maestra escribe en la pizarra la operación vertical y horizontal: 6 + 4 = 10. Identificamos los términos: sumando + sumando = suma (resultado). Practicamos sumas con apoyo de la recta numérica: "Me paro en el 6 y salto 4 hacia adelante: llego al 10." Resolvemos 5 sumas en la pizarra en forma grupal. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Resolvemos en el cuaderno la "Factura de la tiendita": 10 problemas de suma con resultados hasta 20, presentados como situaciones concretas ("Compré 7 naranjas por la mañana y 5 por la tarde. ¿Cuántas naranjas compré?"). Elaboramos en cartulina el "Cartel de operaciones" del aula con las sumas que aprendimos decorado con dibujos del mercado comunitario. Lo pegamos en la pared para referencia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos en círculo: ¿Qué aprendí sobre la suma? ¿Cómo me ayuda sumar en la vida de todos los días? ¿Cuál problema me costó más resolver y por qué? ¿Qué estrategia usé para sumar: conté con los dedos, usé la recta, usé semillas? ¿Cuál estrategia me parece más fácil? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Demuestra honestidad y responsabilidad en el juego de la tiendita, verificando los resultados y corrigiendo errores sin pena.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la adición como reunión de cantidades, identifica los términos de la suma (sumando + sumando = resultado) y reconoce el símbolo + y =.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve adiciones de dos sumandos con resultados hasta 20 usando material concreto, la recta numérica o el cálculo mental en situaciones problemáticas del entorno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','juego',
   'Kit de tiendita del aula',
   'Productos de juguete o recortes plastificados de alimentos/artículos con etiquetas de precio (1 a 10 Bs.). Semillas como monedas. Elaborado con material reciclado.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La tiendita del aula',
    'Simulación de un mercado comunitario donde los estudiantes compran y venden practicando la adición en contexto real.',
    'productiva', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · Contenido 1 · "Silueta de mi cuerpo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=1 AND titulo='El cuerpo humano: partes externas, los sentidos y la higiene';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Un estudiante se recuesta sobre papel kraft grande y trazamos su silueta. Entre todos señalamos y nombran las partes externas del cuerpo: cabeza, cuello, hombros, brazos, manos, tronco, piernas, pies. Luego jugamos a "Toca y nombra": la maestra dice una parte del cuerpo y todos la tocan rápidamente. Exploramos los sentidos: cerramos los ojos y tocamos objetos de distintas texturas (suave, rugoso, frío, caliente), olemos hierbas aromáticas, probamos sal y azúcar, escuchamos sonidos grabados. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las tres regiones del cuerpo: cabeza (cerebro, cara: ojos, nariz, boca, orejas), tronco (pecho y abdomen) y extremidades (brazos y piernas). Conocemos los 5 sentidos, su órgano y su función: vista-ojos (ver), oído-orejas (escuchar), olfato-nariz (oler), gusto-lengua (saborear), tacto-piel (tocar). Aprendemos que los sentidos nos dan información del entorno. Identificamos hábitos de higiene asociados a cada parte: lavado de manos (30 segundos con jabón), cepillado dental (2 min), aseo corporal diario. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Completamos la silueta grupal: cada estudiante pega en la silueta una etiqueta con el nombre de una parte del cuerpo señalando con una flecha. En el cuaderno dibujamos el cuerpo humano con las tres regiones claramente marcadas y coloreamos según instrucción. Elaboramos el "Cartel de los buenos hábitos de higiene": 5 dibujos secuenciales del lavado de manos, del cepillado dental, del baño diario y del cuidado de ojos y oídos. Lo exponemos en el aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Respondemos en el cuaderno o en voz alta: ¿Qué aprendí sobre las partes de mi cuerpo y los sentidos? ¿Cómo cuido cada sentido? ¿Cuál hábito de higiene me cuesta más practicar en casa y por qué? ¿Qué me enseñaron los ancianos de mi comunidad sobre el cuidado del cuerpo? ¿Qué cambiaré en mi rutina diaria para estar más sano/a? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Practica voluntariamente hábitos de higiene personal en la escuela y los promueve entre sus compañeros con actitud solidaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Identifica las partes externas del cuerpo humano, nombra los cinco sentidos con su órgano y función, y menciona los hábitos de higiene correspondientes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Señala y etiqueta correctamente las partes del cuerpo en siluetas y diagramas, y demuestra el procedimiento correcto del lavado de manos y el cepillado dental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Silueta de mi cuerpo',
    'Trazado en papel kraft de la silueta de un estudiante para identificar y etiquetar las partes del cuerpo y los sentidos de forma vivencial.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · Contenido 2 · "Observadores de animales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=1 AND titulo='Los animales de la comunidad: características y clasificación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Salimos al patio o a los alrededores de la unidad educativa con una "Libreta de observadores": anotamos (con dibujos) los animales que vemos. En el aula, completamos el registro: nombre del animal, dónde lo vimos, cómo se desplaza (camina, vuela, nada, repta). Jugamos a "Soy un animal": un estudiante imita un animal con su cuerpo y los demás adivinan. Listamos los animales observados en la pizarra y los clasificamos en domésticos y silvestres. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las características externas de los animales: cobertura corporal (pelos, plumas, escamas, piel lisa), número de patas (ninguna, dos, cuatro, seis, ocho), modo de desplazamiento, cómo nacen (huevo o vivos). Clasificamos: mamíferos (perra, vaca, llama), aves (paloma, pato, loro), peces (trucha, mauri), reptiles (lagarto), insectos (abeja, mariposa). Contextualizamos con animales andinos y amazónicos: llama, alpaca, cóndor, oso hormiguero. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos el "Álbum de animales de mi comunidad": 8 páginas en hojas dobladas. En cada página dibujamos o pegamos la imagen de un animal, escribimos su nombre y señalamos: doméstico o silvestre, cobertura corporal, modo de desplazamiento. Compartimos el álbum con la familia y añadimos un animal que los abuelos recuerden haber visto en la zona. Presentamos el álbum al grupo. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué animales vi hoy que no había notado antes? ¿Qué aprendí sobre cómo clasificar los animales? ¿Cuál animal de mi comunidad me parece más importante y por qué? ¿Qué le preguntaría a un anciano de la comunidad sobre los animales que había antes? ¿Cómo podemos cuidar a los animales del entorno? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra respeto y cuidado hacia los animales del entorno, evitando hacerles daño durante las actividades de observación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Identifica características externas de los animales (cobertura, patas, desplazamiento) y los clasifica en domésticos y silvestres, con referencia a la fauna local.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Observa, registra con dibujos y clasifica animales del entorno según criterios dados, elaborando un álbum con datos básicos de cada especie observada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Naturales','Primaria','material',
   'Libreta de campo del observador',
   'Cuadernillo de 8 hojas dobladas para registrar animales observados en el entorno: nombre, dibujo, características. Elaborada por el propio estudiante.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Observadores de animales en la comunidad',
    'Salida de observación al entorno escolar para registrar, clasificar y documentar animales de la comunidad con libreta de campo.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Naturales · Contenido 3 · "Mini jardín del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=1 AND titulo='Las plantas: partes, funciones y utilidad para la comunidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Traemos de casa plantas pequeñas o semillas. Desenterramos con cuidado una plantita y observamos sus partes: raíz, tallo, hojas. Buscamos flores o frutos en el patio. Hacemos una "feria de plantas": cada grupo presenta una planta del entorno diciendo su nombre en castellano y/o en lengua originaria, para qué sirve en la familia (alimento, medicina, sombra, adorno). Preguntamos a los abuelos o cuidadores el nombre de plants medicinales de la zona. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las partes de la planta y sus funciones: raíz (absorbe agua y minerales, ancla la planta), tallo (conduce agua y nutrientes, sostiene la planta), hojas (fabrican el alimento con la luz del sol — fotosíntesis en lenguaje sencillo), flores (reproducción), frutos (contienen las semillas). Clasificamos plantas según su utilidad: alimenticias (papa, maíz, quinua, tomate), medicinales (manzanilla, muña, cedrón), ornamentales (flor de kantuta). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Sembramos el "Mini jardín del aula": cada estudiante siembra una semilla (haba, lechuga, rabanito o cebolla) en un vasito con tierra. Rotulamos el vasito con nuestro nombre y el nombre de la planta. Elaboramos un "Diario de la planta": cada semana anotamos y dibujamos cómo crece (¿germinó?, ¿cuántas hojas tiene?). En cartulina grande dibujamos la planta con sus partes etiquetadas para decorar el aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las partes y la utilidad de las plantas? ¿Cuál planta de las que conocemos es más importante para mi familia y por qué? ¿Qué pasaría si no hubiera plantas en la Madre Tierra? ¿Cómo cuidaré mi plantita del aula en las semanas siguientes? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora las plantas como parte fundamental de la Madre Tierra y asume actitudes de cuidado y responsabilidad con su planta del aula.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Nombra e identifica las partes de la planta (raíz, tallo, hojas, flor, fruto) y su función, y clasifica plantas del entorno como alimenticias, medicinales u ornamentales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Siembra una semilla y registra su crecimiento, dibuja y etiqueta las partes de una planta y presenta información sobre plantas útiles de la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mini jardín del aula',
    'Siembra de semillas en vasitos y registro de crecimiento semanal para observar las partes y ciclo de vida de las plantas de forma vivencial.',
    'productiva', 4, 'naturales', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · Contenido 1 · "Árbol de mi familia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='La familia: tipos, roles y valores comunitarios';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Compartimos en ronda: "¿Con quién vivís en tu casa?" Cada niño o niña menciona a los miembros de su familia. Observamos la diversidad: familias grandes y pequeñas, con abuelos, con tíos, con un solo progenitor. Jugamos a "El lazarillo de mi familia": un estudiante camina con los ojos cerrados guiado por un compañero, representando la confianza familiar. Reconocemos que todas las familias son diferentes y todas son válidas y valiosas. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los tipos de familia: nuclear (papá, mamá, hijos), extensa (abuelos, tíos, primos), monoparental (un solo progenitor). Conocemos los roles dentro de la familia: quién trabaja, quién cocina, quién cuida a los niños, quién toma decisiones. Dialogamos sobre los valores de convivencia: respeto, solidaridad, cariño, responsabilidad, cooperación. Relacionamos con los valores de la comunidad andina o amazónica: el ayni (reciprocidad), la minka (trabajo comunitario). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Construimos el "Árbol de mi familia": en una hoja grande dibujamos un árbol con raíces (abuelos), tronco (padres) y ramas con frutos o flores (hermanos y yo). Cada miembro lleva su nombre. Decoramos con símbolos que representen las actividades de nuestra familia (un arado, una olla, un libro, herramientas). Compartimos el árbol con el compañero de al lado y le contamos un recuerdo especial de nuestra familia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre mi familia hoy? ¿En qué se parece mi familia a la de mis compañeros y en qué se diferencia? ¿Cuál valor de la familia me parece más importante y por qué? ¿Cómo puedo yo colaborar más en las responsabilidades de la familia? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Respeta y valora la diversidad de estructuras familiares de sus compañeros, reconociendo que todas las familias son válidas e importantes para la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Describe los tipos de familia (nuclear, extensa, monoparental), los roles de sus integrantes y los valores de convivencia familiar y comunitaria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el árbol genealógico de su familia identificando a sus integrantes y sus roles, expresando oralmente un valor que practica en el hogar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Árbol de mi familia',
    'Elaboración de un árbol genealógico ilustrado para reconocer la diversidad familiar y los valores de convivencia comunitaria.',
    'cultural', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · Contenido 2 · "Recorrido por la comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='La comunidad y sus espacios: plaza, mercado, escuela, posta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Realizamos un recorrido breve por los alrededores de la unidad educativa o un "recorrido virtual" usando fotos o dibujos del barrio/comunidad en la pizarra. Observamos y nombramos los espacios: plaza, mercado, posta de salud, iglesia, campo deportivo, unidad educativa. En grupos dibujamos en papel el camino que recorremos de casa a la escuela, señalando los lugares que pasamos. Compartimos y comparamos los caminos. (Práctica)',
   '45 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Conocemos los servicios públicos de la comunidad y para qué sirve cada espacio: la escuela (aprender), la posta de salud (atender enfermos), el mercado (comprar y vender alimentos), la plaza (reuniones comunitarias, fiestas, deportes), el registro civil (documentos). Identificamos a las personas que trabajan en cada espacio: maestra/o, médico/enfermero, policía, comerciante, autoridad comunal. Dialogamos sobre el rol de cada trabajador en la vida comunitaria. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos en grupos la "Maqueta de la comunidad" con cajas recicladas, cartón, plasticina o arcilla: construimos la plaza, la escuela, el mercado, la posta y las casas. Rotulamos cada lugar. Presentamos la maqueta al resto del aula y explicamos la función de cada espacio. Individualmente dibujamos en el cuaderno el mapa del camino de casa a la escuela con los espacios importantes del camino. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerramos reflexionando: ¿Qué espacios de la comunidad son más importantes para mi familia? ¿Cuál de esos espacios visito con más frecuencia y para qué? ¿Qué pasaría si no existiera la posta de salud o el mercado en mi comunidad? ¿Cómo puedo yo cuidar los espacios y bienes de la comunidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Respeta los espacios y bienes públicos de la comunidad y reconoce la importancia del trabajo de las personas que prestan servicios en ella.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Identifica los principales espacios de la comunidad (plaza, mercado, escuela, posta), su función social y los trabajadores que los atienden.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Construye una maqueta de la comunidad señalando sus espacios, y dibuja el recorrido de su casa a la escuela identificando lugares significativos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Recorrido y maqueta de la comunidad',
    'Recorrido observacional y construcción de maqueta para reconocer los espacios de la comunidad y su función social.',
    'investigativa', 6, 'mixto', 'bs_10_30', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 13: Ciencias Sociales · Contenido 3 · "El dado de los derechos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='Derechos y deberes de la niñez boliviana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Jugamos al "Dado de los derechos": un dado grande de cartón con un derecho dibujado en cada cara (educación, salud, nombre, familia, juego, protección). Al tirar el dado, el estudiante que lo ve debe decir: "Yo tengo derecho a..." y contar si alguna vez no pudo ejercer ese derecho o si lo ejerce siempre. Luego hacemos lo mismo con el "Dado de los deberes": respetar, responsabilidad, estudiar, ayudar, cuidar, participar. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos la diferencia entre derecho (lo que me corresponde recibir) y deber (lo que debo hacer). Conocemos 6 derechos de la niñez boliviana: educación, salud, identidad (nombre y apellido), familia, juego y protección contra la violencia. Conocemos los deberes: respetar a las personas mayores, cuidar los bienes de la escuela, estudiar con responsabilidad, ayudar en casa, participar en la comunidad. Relacionamos con la Ley 548 (Código Niña, Niño, Adolescente). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos el "Mural de derechos y deberes": en un papel grande dividido en dos columnas, cada estudiante dibuja y escribe un derecho y el deber que le corresponde. Ej.: Derecho a la educación — Deber: estudiar y llegar puntual. Elaboramos también individualmente el "Carnet del buen ciudadano": una tarjeta con nuestro nombre, un derecho que defendemos y un deber que prometemos cumplir. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerramos reflexionando: ¿Qué aprendí sobre mis derechos y deberes? ¿Siento que todos mis derechos se cumplen en la escuela y en casa? ¿Cuál deber me cuesta más cumplir? ¿Cómo puedo yo ayudar a que los derechos de mis compañeros también se respeten? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Ejerce sus deberes con responsabilidad y defiende respetuosamente sus derechos y los de sus compañeros en el aula y la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Diferencia entre derechos y deberes, nombra al menos 4 derechos de la niñez boliviana y los deberes que les corresponden en la familia y la escuela.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el mural de derechos y deberes asociando cada derecho con su deber correspondiente, y expresa oralmente cómo ejerce sus deberes en la vida diaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Sociales','Primaria','juego',
   'Dado de derechos y dado de deberes',
   'Dos dados de cartón grandes (12×12 cm) con imágenes de derechos y deberes en cada cara. Elaborados con cajas recicladas y dibujos de los propios estudiantes.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El dado de los derechos',
    'Juego de dados con imágenes de derechos y deberes que motiva la reflexión y el compromiso ciudadano desde 1° de primaria.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ════════════════════════════════════════════════════════════════════
-- FIN ITERACIÓN 2a — Primaria · 1° Grado · Trimestre 1
-- Resumen:
--   8  objetivos de aprendizaje (2 variantes × 4 áreas)
--  12  contenidos (3 × 4 áreas)
--  13  secuencias didácticas completas
--  52  momentos formativos (4 por secuencia)
--  ~39 criterios de evaluación SER/SABER/HACER
--  ~10 recursos didácticos específicos
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-2b-primaria-2grado-trim1.sql ───────────

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2b — Primaria · 2° Grado · Trimestre 1 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Base: Planes y Programas Primaria SEP 2023 + RM 0001/2026
-- Progresión desde 1°: lectura y escritura de oraciones · números
-- hasta 100 · agua y ecosistema · comunidad y municipio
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
('Primaria','Comunicación y Lenguajes','2°',1,1,
 'Lee con fluidez oraciones y textos breves aplicando las habilidades fonológicas y grafomotrices adquiridas, comprende el mensaje de narraciones y descripciones de su entorno comunitario, y produce textos escritos simples con coherencia, para fortalecer la comunicación oral y escrita en situaciones cotidianas.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en lectura comprensiva y producción. Verbo: Lee.'),
('Primaria','Comunicación y Lenguajes','2°',1,1,
 'Desarrolla la comprensión lectora a través de textos narrativos y descriptivos breves vinculados al entorno comunitario y cultural, ampliando su vocabulario en castellano y/o lengua originaria, y produce descripciones y oraciones con sentido completo para comunicarse con claridad en la vida escolar y familiar.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en comprensión y vocabulario. Verbo: Desarrolla.'),

-- MATEMÁTICA
('Primaria','Matemática','2°',1,1,
 'Lee, escribe, compara y ordena números naturales hasta 100 identificando el valor posicional de decenas y unidades, y resuelve adiciones y sustracciones sin reagrupación en situaciones problemáticas del contexto familiar y comunitario, para fortalecer el razonamiento matemático y la autonomía en el cálculo.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en sistema numérico y operaciones. Verbo: Lee y resuelve.'),
('Primaria','Matemática','2°',1,1,
 'Comprende el valor posicional de los números naturales hasta 100 y aplica estrategias de cálculo mental para resolver adiciones y sustracciones sencillas en problemas del entorno comunitario, para desarrollar el pensamiento lógico-matemático y la resolución de problemas con autonomía.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en cálculo mental y resolución de problemas. Verbo: Comprende y aplica.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','2°',1,1,
 'Reconoce las propiedades del agua, sus estados de la materia y el ciclo del agua en la naturaleza, valora el agua como recurso fundamental para la vida de los seres vivos y la comunidad, practicando acciones concretas de cuidado y uso responsable en la familia, la escuela y el entorno comunitario.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: énfasis en agua y ciclo hídrico. Verbo: Reconoce.'),
('Primaria','Ciencias Naturales','2°',1,1,
 'Describe las características y relaciones de los seres vivos y no vivos en el ecosistema local, identifica los órganos internos del cuerpo humano y sus funciones principales, relacionando el cuidado de la salud con el equilibrio de la Madre Tierra y los saberes de la comunidad.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: énfasis en ecosistema y cuerpo humano. Verbo: Describe.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','2°',1,1,
 'Identifica la organización de la comunidad, reconoce a las autoridades comunales y sus funciones, valora la participación y el trabajo comunitario como formas de convivencia armónica, para asumir actitudes de responsabilidad y compromiso ciudadano desde la escuela.',
 1, ARRAY['Educación comunitaria','Despatriarcalización'],
 'Variante A: énfasis en comunidad y organización. Verbo: Identifica.'),
('Primaria','Ciencias Sociales','2°',1,1,
 'Conoce la organización política del municipio y los servicios básicos que presta a la comunidad, rescata las tradiciones e historia local como parte de la identidad cultural, para valorar la diversidad y asumir compromisos de participación ciudadana en la vida comunitaria.',
 2, ARRAY['Educación comunitaria','Educación intracultural, intercultural y plurilingüe'],
 'Variante B: énfasis en municipio y tradiciones. Verbo: Conoce.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','2°',1,
 'Lectura de oraciones y textos breves con comprensión',
 'Lectura fluida de oraciones simples y textos de 3 a 8 oraciones relacionados con el entorno comunitario y familiar. Estrategias de comprensión lectora: antes de leer (¿De qué trata?), durante (¿Qué dijo?) y después de leer (¿Qué aprendí?). Identificación de idea principal. Vocabulario en contexto: palabras desconocidas inferidas por el texto.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','2°',1,
 'El texto descriptivo: describir personas, animales y objetos del entorno',
 'Características del texto descriptivo: responde ¿cómo es? Estructura: presentación + características + evaluación. Vocabulario de descripción: adjetivos de color, tamaño, forma, textura, utilidad. Descripción oral y escrita de personas (familia, docente), animales del entorno y objetos culturalmente relevantes.',
 2, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','2°',1,
 'Producción escrita: oraciones y textos cortos con sentido completo',
 'Estructura de la oración: sujeto (¿quién?) + predicado (¿qué hace?). Uso de mayúscula al inicio y punto al final. Conectores simples: y, pero, porque, entonces. Producción de oraciones sobre la vida cotidiana. Escritura de un texto breve de 4-6 oraciones sobre un tema elegido. Revisión y mejora del texto propio.',
 4, 4, 'Educación productiva', ''),

-- MATEMÁTICA
('Primaria','Matemática','2°',1,
 'Números naturales hasta 100: valor posicional de decenas y unidades',
 'Lectura y escritura de números del 0 al 100. Sistema de numeración decimal: valor posicional de la decena (D) y la unidad (U). Descomposición: 47 = 4 decenas + 7 unidades. Representación con material concreto (ábacos, base 10 con palillos o semillas). Comparación y ordenamiento de números hasta 100. Lectura de números en situaciones reales: precios, edades, páginas, fechas.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','2°',1,
 'Adición de números naturales hasta 100 sin reagrupación',
 'Algoritmo de la adición vertical y horizontal con sumandos hasta 100 sin reagrupación. Propiedad conmutativa de la adición: 34 + 25 = 25 + 34. Estrategias de cálculo: sumar decenas, luego unidades. Resolución de situaciones problemáticas de una operación con contexto familiar, escolar y comunitario. Verificación del resultado.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','2°',1,
 'Sustracción de números naturales hasta 100 sin reagrupación',
 'Concepto de sustracción: quitar, comparar, completar. Algoritmo de la sustracción vertical sin reagrupación hasta 100. Relación entre adición y sustracción (operaciones inversas). Resolución de situaciones problemáticas: "¿Cuánto sobra?", "¿Cuánto le falta?", "¿Cuántos más tiene?". Prueba de la sustracción.',
 4, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','2°',1,
 'El agua: propiedades, estados y cuidado comunitario',
 'Propiedades del agua: líquido, incoloro, inodoro, insípido. Estados del agua: sólido (hielo/granizo), líquido (ríos, lluvia), gaseoso (vapor, nubes). El ciclo del agua: evaporación, condensación, precipitación. Fuentes de agua en la comunidad: ríos, vertientes, lagunas, pozos. Acciones para el cuidado y uso responsable del agua: no desperdiciar, no contaminar, recoger agua de lluvia.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','2°',1,
 'El ecosistema local: seres vivos, no vivos y sus relaciones',
 'Definición sencilla de ecosistema: seres vivos (plantas, animales, hongos, personas) + componentes no vivos (agua, suelo, aire, luz solar). Relaciones básicas: cadena alimentaria simple. Ecosistemas del entorno boliviano: puna, valle, llano, selva (reconocer según región). Importancia del equilibrio ecológico. Problemas locales: basura, quema de pastizales, contaminación del río.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','2°',1,
 'Órganos internos del cuerpo humano y su cuidado',
 'Principales órganos internos y sus funciones básicas: corazón (bombea la sangre), pulmones (respiración), estómago e intestinos (digestión), cerebro (piensa, siente, ordena). Higiene interna: alimentación saludable, ejercicio físico, sueño suficiente, evitar el estrés. Primeros auxilios básicos: qué hacer ante un cortado o una caída. Relación entre salud individual y salud comunitaria.',
 4, 4, 'Educación inclusiva', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','2°',1,
 'La comunidad: organización, autoridades y participación',
 'Formas de organización de la comunidad: consejo comunal, junta de vecinos, organización de mujeres, sindicato agrario. Autoridades comunales: corregidor, subalcalde, secretario general, curaca (según región). Sus funciones: resolver conflictos, organizar el trabajo colectivo, representar a la comunidad. El ayni y la minka como formas tradicionales de participación. Asambleas y cabildos.',
 1, 4, 'Educación comunitaria', ''),
('Primaria','Ciencias Sociales','2°',1,
 'El municipio: organización, servicios básicos y presupuesto participativo',
 'Definición de municipio. Autoridades municipales: alcalde, concejales, subalcaldes. Servicios básicos que presta el municipio: agua potable, alcantarillado, recojo de basura, alumbrado, registro civil. Presupuesto participativo: los vecinos deciden en qué se usa el dinero. Diferencia entre comunidad y municipio.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Ciencias Sociales','2°',1,
 'Historia local: origen, tradiciones y fiestas de la comunidad',
 'Historia oral: cómo se fundó la comunidad o barrio (relatos de los ancianos). Tradiciones culturales locales: fiestas patronales, carnavales, feria del pueblo, rituales agrícolas. El calendario festivo y productivo de la comunidad. Símbolos culturales: wiphala, mascaras, danzas, vestimenta típica. La identidad cultural como orgullo y pertenencia.',
 4, 4, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · Contenido 1 · "Antes, durante y después de leer"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='Lectura de oraciones y textos breves con comprensión';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Antes de leer: la maestra muestra la portada de un texto breve con imágenes del entorno comunitario y pregunta: "¿De qué creen que va a tratar? ¿Qué ven en el dibujo? ¿Han vivido algo parecido?" Anotamos las predicciones en la pizarra. Luego leemos el texto en voz alta todos juntos, la maestra en voz alta mientras los estudiantes siguen con el dedo. Después, en parejas, releemos el texto susurrando. Identificamos palabras que no conocemos y las subrayamos. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos las tres estrategias de comprensión lectora: ANTES de leer (activar lo que ya sé, predecir), DURANTE (subrayar ideas importantes, preguntar qué significa lo que no entiendo) y DESPUÉS de leer (resumir, relacionar con mi vida). Conocemos que la idea principal es "el mensaje más importante del texto". Analizamos juntos: ¿Cuál es la oración más importante? ¿Qué quiso decirnos quien escribió este texto? Buscamos en el diccionario o preguntamos el significado de 3 palabras desconocidas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Respondemos individualmente en el cuaderno 5 preguntas de comprensión del texto: 2 literales (¿Qué dice el texto?), 2 inferenciales (¿Por qué crees que...?) y 1 crítica (¿Estás de acuerdo con...? ¿Por qué?). En grupos de 4 comparamos las respuestas y discutimos las diferencias. Finalmente elaboramos el "Cartel de la lectura": título del texto, idea principal en una oración y un dibujo que lo ilustre. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre cómo leer para comprender mejor? ¿Qué estrategia me fue más útil: la del antes, el durante o el después? ¿Qué palabras nuevas aprendí y cómo las voy a usar? ¿En qué momento de mi vida diaria leo textos? ¿Qué haré diferente la próxima vez que lea algo difícil? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Demuestra curiosidad e interés genuino por los textos leídos, participando activamente en las discusiones sobre el contenido y respetando las interpretaciones de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce las estrategias de comprensión lectora (antes, durante y después) e identifica la idea principal de un texto breve de su entorno comunitario.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Lee en voz alta con fluidez textos de 5-8 oraciones, responde preguntas literales e inferenciales y expresa oralmente la idea principal del texto leído.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Antes, durante y después de leer',
    'Aplicación de las tres fases de comprensión lectora con un texto del entorno comunitario seguida de preguntas literales, inferenciales y críticas.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · Contenido 2 · "El espejo de las palabras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='El texto descriptivo: describir personas, animales y objetos del entorno';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Jugamos al "Espejo de las palabras": un estudiante piensa en un animal o persona de la comunidad sin decir el nombre, y lo describe usando solo palabras: "Es grande, tiene cuatro patas, pelaje café, come hierba, nos da leche". Los compañeros adivinan. Rotamos roles 5 veces. Luego seleccionamos un objeto del aula y lo describimos: ¿De qué color es? ¿Qué forma tiene? ¿Para qué sirve? ¿Cómo se llama? Anotamos las palabras descriptivas en la pizarra. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos qué es un texto descriptivo: "Es el que nos cuenta CÓMO ES algo o alguien." Su estructura: 1) Presentación (¿Qué es o quién es?), 2) Características (¿Cómo es?), 3) Valoración (¿Para qué sirve o qué pienso?). Conocemos los adjetivos como palabras que describen: colores, tamaños, formas, texturas, estados de ánimo. La maestra lee una descripción modelo de un animal andino (llama, cóndor, vicuña) y los estudiantes identifican la estructura y los adjetivos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante elige un animal, persona u objeto significativo de su comunidad y escribe su descripción en el cuaderno siguiendo la estructura: presentación (1 oración), características (3-5 oraciones), valoración (1 oración). Revisamos con el compañero si están las tres partes y si los adjetivos son variados. Pasamos en limpio e ilustramos. Al final hacemos el "Museo de descripciones": pegamos los textos en la pared del aula para que todos puedan leerlos y adivinar de qué se trata sin ver el dibujo. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre cómo describir? ¿Qué diferencia hay entre un texto descriptivo y una narración? ¿Cuáles adjetivos me costó más usar y por qué? ¿En qué momentos de la vida diaria describimos cosas: cuando compramos, cuando pedimos ayuda, cuando explicamos algo? ¿Cómo mejoraría mi descripción si tuviera que volver a escribirla? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Aprecia y respeta las producciones escritas de sus compañeros, brindando comentarios constructivos en el museo de descripciones del aula.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Identifica la estructura del texto descriptivo (presentación, características, valoración) y comprende la función de los adjetivos para enriquecer una descripción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Produce una descripción escrita de un elemento de su entorno comunitario con estructura reconocible, usando al menos 5 adjetivos variados y una ilustración coherente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El espejo de las palabras',
    'Juego de adivinanzas descriptivas que conduce a la producción de un texto descriptivo estructurado sobre un elemento de la comunidad.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · Contenido 3 · "Mi primera noticia de la comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='Producción escrita: oraciones y textos cortos con sentido completo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Traemos al aula un recorte de periódico con una noticia sencilla o la maestra escribe una noticia breve de la escuela en la pizarra. La leemos en voz alta. Identificamos quién actúa, qué pasó, cuándo, dónde y para qué. Luego pensamos en algo que ocurrió en nuestra comunidad esta semana (una feria, una visita, una lluvia, una fiesta) y cada uno cuenta su "noticia" oralmente al grupo. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura de la oración: sujeto (¿quién?) + predicado (¿qué hace?). Analizamos oraciones en la pizarra identificando sujeto y predicado con colores. Conocemos las reglas básicas de puntuación: mayúscula al inicio, punto al final. Practicamos el uso de conectores: "y" (añade), "pero" (contrasta), "porque" (explica). La maestra muestra cómo se transforma una idea en una oración completa y cómo se unen oraciones para formar un texto. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Escribimos "Mi primera noticia de la comunidad": un texto de 4 a 6 oraciones sobre algo que ocurrió en la escuela, el barrio o la familia. Seguimos la guía: Oración 1 = ¿Qué pasó? Oración 2 = ¿Cuándo y dónde? Oración 3 = ¿Quién participó? Oración 4 = ¿Por qué fue importante? Revisamos con un compañero: ¿Tiene mayúscula al inicio? ¿Tiene punto al final? ¿Se entiende? Pasamos en limpio con título e ilustración. Publicamos las noticias en el "periódico del aula". (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre cómo se escribe una oración y un texto? ¿Qué fue lo más difícil al escribir mi noticia: empezar, encontrar las palabras, la puntuación? ¿Para qué sirve escribir textos en la vida de las personas? ¿Cómo mejoraré mi escritura en la próxima tarea? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la escritura como medio de comunicación y participa con responsabilidad en la revisión y mejora de sus textos y los de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Identifica la estructura de la oración (sujeto + predicado), conoce las reglas básicas de puntuación y el uso de conectores para enlazar ideas en un texto breve.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe un texto de 4-6 oraciones sobre un hecho de la comunidad con mayúsculas, punto final, al menos 2 conectores y coherencia entre las ideas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi primera noticia de la comunidad',
    'Producción de un texto breve informativo sobre un evento comunitario, publicado en el periódico del aula.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · Contenido 1 · "Ábaco de palillos: decenas y unidades"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=1 AND titulo='Números naturales hasta 100: valor posicional de decenas y unidades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Cada grupo recibe palillos o fósforos usados. Hacemos grupos de 10: "Cuando tenemos 10 palillos sueltos, los atamos con una goma y forman una decena." Representamos números: la maestra dice 47 y los grupos arman 4 atados de 10 + 7 sueltos. Jugamos al "Banco": un estudiante es el banquero con billetes de 10 y monedas de 1; el otro compra cosas y paga con la cantidad justa. Contamos: ¿Cuántas decenas? ¿Cuántas unidades? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Construimos la tabla de valor posicional D|U en la pizarra. Aprendemos: "En 73, el 7 está en el lugar de las decenas y vale 70; el 3 está en el lugar de las unidades y vale 3. En total: 70 + 3 = 73." Practicamos descomposición: 58 = 50 + 8 = 5D + 8U. Reconocemos que 10 unidades = 1 decena y 10 decenas = 100 (la centena). Leemos y escribimos números en palabras: 67 = sesenta y siete. La maestra dicta 10 números y los estudiantes los escriben en la tabla D|U. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos el "Ábaco de cartón": un rectángulo con dos columnas (D y U) donde ensartamos papeles circulares o cuentas por una línea. Representamos 10 números dictados por la maestra y los escribimos debajo en cifras y en palabras. Completamos en el cuaderno una tabla de doble entrada con los números del 10 al 100 (de 10 en 10) identificando cuántas decenas tiene cada uno. Resolvemos 5 situaciones problemáticas con números hasta 100 del contexto de la comunidad. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Respondemos en el cuaderno: ¿Qué es el valor posicional y para qué sirve? ¿Cómo sé cuántas decenas y cuántas unidades tiene un número? ¿Cuál número me costó más representar en el ábaco? ¿En qué situaciones de la vida real necesito conocer los números hasta 100? ¿Qué estrategia usé para no confundirme con las decenas y las unidades? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con orden y perseverancia al manipular material concreto, reconociendo el error como parte del aprendizaje matemático.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el valor posicional de decenas y unidades en el sistema decimal, descompone números hasta 100 en decenas y unidades y los lee y escribe en cifras y en palabras.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Representa números hasta 100 con material concreto (palillos, ábaco), los ubica en la tabla de valor posicional D|U y los ordena de menor a mayor en situaciones contextualizadas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','material',
   'Palillos o fósforos para base 10',
   'Palillos de madera o fósforos sin cabeza, y gomas elásticas para atarlos en grupos de 10. Representan unidades y decenas de forma concreta y manipulable.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ábaco de palillos: decenas y unidades',
    'Construcción de base 10 con palillos y elaboración de ábaco de cartón para representar el valor posicional de números hasta 100.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · Contenido 2 · "Sumamos en el mercado de la comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=1 AND titulo='Adición de números naturales hasta 100 sin reagrupación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Simulamos el "Mercado de la comunidad": productos con precios de dos cifras (papa: 23 Bs., zanahoria: 14 Bs., manzana: 12 Bs., leche: 35 Bs.). Los estudiantes eligen 2 productos y suman el total con palillos o ábaco. Verbalizamos: "Primero sumo las unidades: 3 + 4 = 7. Luego las decenas: 2 + 1 = 3. El total es 37 bolivianos." Jugamos en turnos y verificamos el resultado del compañero. Cambiamos de rol: vendedor y comprador. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Formalizamos el algoritmo de la adición vertical: escribimos los sumandos alineando decenas con decenas y unidades con unidades. Aprendemos a sumar primero las unidades, luego las decenas. Verificamos con la propiedad conmutativa: 34 + 25 = 25 + 34 (probamos en la pizarra). La maestra resuelve 3 ejemplos explicando el procedimiento paso a paso. Luego 5 estudiantes pasan a la pizarra y resuelven cada uno una adición explicando en voz alta qué hacen. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Resolvemos en el cuaderno la "Factura del mercado comunitario": 12 adiciones con números hasta 100 sin reagrupación, presentadas como situaciones problemáticas reales (compras de víveres, materiales escolares, productos agrícolas de la región). En parejas revisamos y corregimos. Elaboramos un "Cartel de problemas propios": cada pareja inventa una situación problemática de su comunidad y la escribe con datos reales, la resuelve y la expone. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la adición de dos cifras? ¿Por qué es importante sumar primero las unidades? ¿Cómo verifico si mi suma está bien? ¿En qué situaciones de la vida familiar o comunitaria uso la adición? ¿Qué error cometí más seguido y cómo lo corrijo? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Asume con honestidad los errores en el cálculo, corrigiéndolos sin frustración y colaborando con sus compañeros para verificar resultados.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el algoritmo de la adición vertical (primero unidades, luego decenas) y la propiedad conmutativa, aplicándolos en adiciones hasta 100 sin reagrupación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve adiciones de dos sumandos con resultados hasta 100 sin reagrupación usando el algoritmo vertical, verificando el resultado y aplicándolo en problemas del contexto comunitario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sumamos en el mercado de la comunidad',
    'Simulación del mercado comunitario con precios reales para practicar la adición de dos cifras sin reagrupación en contexto significativo.',
    'productiva', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · Contenido 3 · "¿Cuánto sobra? ¿Cuánto falta?"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=1 AND titulo='Sustracción de números naturales hasta 100 sin reagrupación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos tres situaciones concretas con materiales del aula: (1) Quitar: "Tenía 35 lápices de colores, presté 12. ¿Cuántos me quedaron?" (sacamos 12 de un grupo de 35 piedritas). (2) Comparar: "Ana tiene 47 semillas y Beto tiene 23. ¿Cuántas más tiene Ana?" (alineamos dos filas). (3) Completar: "Necesito 50 bolivianos para la cooperadora, tengo 28. ¿Cuánto me falta?" Registramos en la pizarra: 35 − 12 = ?, 47 − 23 = ?, 50 − 28 = ? y resolvemos con material concreto. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos los tres significados de la sustracción: quitar, comparar, completar. Formalizamos el algoritmo vertical: minuendo arriba, sustraendo abajo, resta abajo. Empezamos siempre por las unidades. Aprendemos los nombres: minuendo − sustraendo = diferencia. Verificamos con la prueba: diferencia + sustraendo = minuendo. La maestra resuelve 4 ejemplos explicando cada paso. La clase resuelve 5 sustracciones en la pizarra de forma participativa. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Resolvemos en el cuaderno 12 sustracciones sin reagrupación con números hasta 100, con prueba de verificación incluida. En grupos de 3, elaboramos el "Álbum de problemas de la comunidad": 4 situaciones reales de nuestra zona que requieren restar (gastos del hogar, comparación de cosechas, distancias). Los ilustramos y presentamos al aula. Finalmente aplicamos la relación inversa: dado un problema de suma, escribimos la resta equivalente. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la sustracción? ¿Cuál de los tres tipos de resta (quitar, comparar, completar) me resultó más difícil de reconocer en un problema? ¿Cómo verifico si mi resta está bien? ¿En qué situaciones de la vida cotidiana usamos la resta? ¿Qué haré la próxima vez que me trabe en un problema de resta? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Persevera ante la dificultad en la resolución de problemas y ayuda a sus compañeros cuando terminan antes, explicando el procedimiento con sus propias palabras.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende los tres significados de la sustracción (quitar, comparar, completar), identifica sus términos (minuendo, sustraendo, diferencia) y conoce la relación inversa con la adición.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve sustracciones sin reagrupación con números hasta 100 usando el algoritmo vertical, verifica el resultado con la prueba y las aplica en situaciones problemáticas del entorno comunitario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    '¿Cuánto sobra? ¿Cuánto falta?',
    'Exploración de los tres significados de la resta (quitar, comparar, completar) con situaciones reales de la comunidad y verificación con la prueba.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · Contenido 1 · "Detectives del agua"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=1 AND titulo='El agua: propiedades, estados y cuidado comunitario';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Nos convertimos en "Detectives del agua": exploramos con los sentidos 3 muestras en vasos (agua limpia, agua con tierra, agua con colorante): ¿De qué color es? ¿Tiene olor? ¿Tiene sabor? ¿Es transparente? Calentamos agua en el aula (o con el sol en una bolsita negra) y observamos el vapor. Congelamos agua en hielo la noche anterior: observamos el cambio de forma. Conversamos: ¿De dónde viene el agua que bebemos? ¿Qué pasaría si el agua de la comunidad se terminara? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las propiedades del agua: líquida en su estado natural, incolora, inodora, insípida, toma la forma del recipiente que la contiene. Conocemos los 3 estados: sólido (hielo, nieve, granizo), líquido (ríos, lluvia, mares), gaseoso (vapor, nubes). El ciclo del agua en lenguaje sencillo: el sol calienta el agua → sube como vapor (evaporación) → forma nubes (condensación) → cae como lluvia o nieve (precipitación) → vuelve a los ríos y comienza de nuevo. Identificamos las fuentes de agua de nuestra comunidad. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos, elaboramos el "Mural del ciclo del agua": en cartulina grande dibujamos el sol, las nubes, la lluvia, el río, la montaña nevada y las flechas del ciclo con sus nombres. Individualmente completamos en el cuaderno un cuadro de doble entrada: 3 columnas (Sólido / Líquido / Gaseoso) con ejemplos de cada estado del agua en el entorno boliviano. Elaboramos un "Compromiso de cuidado del agua": 3 acciones que practicaremos en casa (cerrar el caño, no botar basura al río, reusar agua de cocinar para regar). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el agua y sus estados? ¿Qué parte del ciclo del agua me sorprendió más? ¿Cómo llega el agua que tomo a mi casa o comunidad? ¿Qué haré diferente en mi hogar para cuidar el agua? ¿Qué le explicaría a un familiar sobre el ciclo del agua con mis propias palabras? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Adopta actitudes concretas de ahorro y cuidado del agua en la escuela y se compromete a promoverlas en la familia y la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Describe las propiedades del agua, sus tres estados (sólido, líquido, gaseoso) con ejemplos del entorno boliviano, y explica las fases del ciclo del agua con sus nombres.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Observa y registra las propiedades del agua con los sentidos, elabora el mural del ciclo del agua con sus fases etiquetadas y propone acciones concretas de cuidado del agua en la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Detectives del agua',
    'Exploración sensorial de las propiedades y estados del agua, construcción del ciclo hídrico y elaboración de compromisos de cuidado comunitario.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · Contenido 2 · "Mapa de seres vivos de mi comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=1 AND titulo='El ecosistema local: seres vivos, no vivos y sus relaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Salimos al patio o los alrededores de la escuela durante 15 minutos: cada estudiante anota en su libreta (con dibujos) 3 seres vivos que encuentra (plantas, animales, insectos) y 3 cosas no vivas (piedra, agua, suelo, aire, sol). Volvemos al aula y armamos en la pizarra una lista colectiva. Debatimos: "¿El río es vivo o no vivo? ¿El suelo? ¿El fuego?" Observamos que los seres vivos nacen, crecen, se reproducen y mueren; los no vivos no. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos qué es un ecosistema: "La comunidad de seres vivos de un lugar junto con el ambiente no vivo que los rodea." Identificamos los componentes: seres vivos (plantas/productores, animales/consumidores, descomponedores) y no vivos (agua, aire, suelo, temperatura, luz). Construimos una cadena alimentaria sencilla del entorno: hierba → vaca → persona; maíz → ratón → cóndor. Reconocemos ecosistemas de Bolivia: puna, valle interandino, llano, selva amazónica (según la región). Dialogamos sobre los efectos de la contaminación y el desequilibrio. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos construimos el "Mapa de seres vivos de mi comunidad": en papel grande dibujamos el paisaje local (cerro, río, chaco, comunidad) e identificamos los seres vivos y no vivos de cada espacio. Añadimos flechas de una cadena alimentaria. Individualmente completamos en el cuaderno un esquema: "En mi ecosistema local hay… (seres vivos) y … (cosas no vivas). La relación entre ellos es…". Presentamos el mapa al grupo. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ecosistemas? ¿Qué le pasaría a la cadena alimentaria si desapareciera un eslabón? ¿Qué ecosistema de mi comunidad está más amenazado y por qué? ¿Qué puedo hacer yo desde la escuela para protegerlo? ¿Qué sabían los ancianos de mi comunidad sobre el cuidado del entorno que yo no sabía? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la importancia del equilibrio ecológico y asume actitudes de respeto y cuidado hacia los seres vivos y el ambiente de su comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Distingue seres vivos de no vivos, define ecosistema, identifica sus componentes y construye una cadena alimentaria simple del entorno local.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora el mapa de seres vivos de su comunidad identificando componentes bióticos y abióticos, y representa una cadena alimentaria local con flechas y nombres.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mapa de seres vivos de mi comunidad',
    'Salida de observación al entorno escolar para identificar seres vivos y no vivos, y construcción de un mapa del ecosistema local con cadenas alimentarias.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · Contenido 3 · "El cuerpo por dentro: teatro de órganos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=1 AND titulo='Órganos internos del cuerpo humano y su cuidado';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Ponemos la mano en el pecho y sentimos los latidos del corazón. Corremos en el patio 1 minuto y volvemos: ¿Cómo cambió el latido? ¿Por qué? Respiramos profundo y contamos 3 respiraciones: ¿Qué entra y qué sale? Simulamos la digestión: masticamos un trozo de pan y describimos qué sentimos. Dibujamos en papel dónde creemos que están el corazón, los pulmones, el estómago y el cerebro. Comparamos con el diagrama real que muestra la maestra. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los cuatro órganos internos principales y sus funciones: CORAZÓN (late y bombea la sangre por todo el cuerpo, tamaño de un puño), PULMONES (inhalan oxígeno y exhalan dióxido de carbono, trabajan en pareja), ESTÓMAGO (recibe y mezcla la comida con jugos digestivos) y CEREBRO (controla el cuerpo, procesa los sentidos, permite pensar, sentir y aprender). Relacionamos su cuidado con la salud: ejercicio, alimentación, sueño, evitar el tabaco y el alcohol. Aprendemos 2 primeros auxilios básicos. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Realizamos el "Teatro de órganos": 4 grupos de estudiantes representan cada un órgano. El "Corazón" hace ¡bum bum! y agita brazos. Los "Pulmones" inflan y desinflan. El "Estómago" hace movimientos giratorios. El "Cerebro" da órdenes a los demás. En el cuaderno dibujamos la silueta del cuerpo y pegamos (o dibujamos) los 4 órganos en su posición correcta con su nombre y una oración sobre su función y cómo cuidarlo. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los órganos internos de mi cuerpo? ¿Cuál de los 4 órganos me parece más importante y por qué? ¿Qué hábito nuevo puedo adoptar para cuidar mi corazón, mis pulmones, mi estómago o mi cerebro? ¿Qué saben los sabios y curanderos de mi comunidad sobre el cuidado del cuerpo que los médicos no siempre conocen? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Adopta hábitos concretos de cuidado de la salud (ejercicio, alimentación, sueño) reconociendo la relación entre el bienestar personal y el bienestar comunitario.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Identifica los cuatro órganos internos principales (corazón, pulmones, estómago, cerebro), describe su función básica y menciona hábitos de cuidado asociados a cada uno.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Ubica los cuatro órganos internos en la silueta del cuerpo, los representa en el teatro de órganos explicando su función y propone acciones de cuidado de la salud.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Teatro de órganos internos',
    'Dramatización en que cada grupo representa un órgano interno para aprender sus funciones de forma vivencial y activa.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · Contenido 1 · "Asamblea comunal en el aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='La comunidad: organización, autoridades y participación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Invitamos a un representante comunal (o la maestra asume el rol) para una conversación breve: "¿Qué hace la autoridad de nuestra comunidad? ¿Cómo se elige? ¿Cómo decide la comunidad qué se hace?" Si no es posible, la maestra muestra fotos o noticias de asambleas comunales. Luego simulamos una "Asamblea del aula": elegimos un problema del aula (ej. mantener el patio limpio) y decidimos juntos la solución siguiendo el proceso: propuesta → debate → votación → acuerdo. Registramos el acuerdo en un papel y lo firmamos. (Práctica)',
   '45 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos cómo se organiza la comunidad: el consejo comunal, la junta de vecinos, el sindicato agrario (según región). Conocemos las autoridades según el contexto: corregidor, subalcalde, secretario general, curaca, mama t´alla. Sus funciones: resolver conflictos, organizar el trabajo colectivo, representar a la comunidad ante el municipio. Conocemos el ayni (ayuda mutua entre personas) y la minka (trabajo colectivo para beneficio común) como prácticas ancestrales de participación. Analizamos cómo estas prácticas fortalecen la comunidad. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos en grupos el "Organigrama de la comunidad": un árbol o diagrama con las autoridades de nuestra comunidad específica y sus responsabilidades (información recogida de familiares como tarea previa). Individualmente escribimos en el cuaderno: "Mi comunidad se llama… Sus autoridades son… Yo participo ayudando a…". Creamos el "Reglamento del aula" siguiendo la lógica de un acuerdo comunal: 5 normas elegidas por todos, firmadas y exhibidas en la pared. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre cómo se organiza mi comunidad? ¿Por qué es importante que existan autoridades y acuerdos en una comunidad? ¿Cómo participo yo en la vida de mi comunidad o de mi aula? ¿Qué es lo que más me sorprendió al aprender sobre el ayni y la minka? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Participa activamente en la asamblea del aula respetando el turno de palabra, los acuerdos tomados y el criterio de la mayoría como forma de convivencia democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Identifica la organización de su comunidad, nombra sus autoridades y sus funciones, y explica el significado del ayni y la minka como formas de participación comunitaria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el organigrama de la comunidad con sus autoridades y responsabilidades, y participa en la simulación de la asamblea del aula siguiendo el proceso de propuesta-debate-acuerdo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Asamblea comunal en el aula',
    'Simulación de una asamblea comunal para aprender la organización y autoridades de la comunidad desde la experiencia participativa.',
    'cultural', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · Contenido 2 · "Reporteros del municipio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='El municipio: organización, servicios básicos y presupuesto participativo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Nos convertimos en "Reporteros del municipio": cada grupo recibe una imagen de un servicio básico (agua potable, alumbrado, basura, registro civil, transporte público) y prepara 2 preguntas: "¿Para qué sirve este servicio?" y "¿Qué pasaría si no existiera?" Presentamos al aula. Luego hacemos un inventario: ¿Qué servicios básicos tiene nuestra comunidad? ¿Cuáles faltan? Anotamos en la pizarra en dos columnas: Tenemos / Necesitamos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos qué es un municipio: el territorio y la población gobernados por el gobierno municipal. Sus autoridades: alcalde (ejecutivo), concejales (legislativo), subalcaldes (por distritos). Servicios que presta: agua potable y alcantarillado, alumbrado, recolección de basura, mantenimiento de calles y plazas, registro civil, control de mercados. Conocemos el presupuesto participativo: proceso donde los vecinos proponen en asambleas en qué se invertirá el dinero del municipio. Diferenciamos comunidad (organización social) y municipio (entidad estatal). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos en grupos el "Periódico municipal del aula": cada grupo redacta una nota informativa sobre un servicio básico de la comunidad (historia, estado actual, problema, propuesta). Incluyen título, ilustración, autor. Compilamos el periódico y lo compartimos con otros cursos. Individualmente completamos un cuadro en el cuaderno: Servicio básico / ¿Lo tenemos? (sí/no) / ¿Cómo nos afecta? Escribimos una carta breve al alcalde solicitando un servicio que falta en la comunidad. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el municipio y los servicios básicos? ¿Cuál servicio básico considero más importante para mi comunidad y por qué? ¿Qué derecho se vulnera cuando una comunidad no tiene agua potable? ¿Cómo pueden los ciudadanos participar para mejorar los servicios del municipio? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora los servicios básicos como derechos ciudadanos y reconoce la responsabilidad del Estado y de la propia comunidad en garantizarlos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Identifica la organización del gobierno municipal (alcalde, concejales, subalcaldes), los servicios básicos que presta y el mecanismo del presupuesto participativo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga y reporta sobre los servicios básicos de su comunidad, elabora el periódico municipal del aula y redacta una carta ciudadana solicitando un servicio que falta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Reporteros del municipio',
    'Investigación periodística sobre los servicios básicos del municipio, con producción de un periódico del aula y carta ciudadana.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · Contenido 3 · "Saberes del abuelo: historia viva"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='Historia local: origen, tradiciones y fiestas de la comunidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Preparamos en casa (tarea previa) una pregunta para un familiar mayor: "¿Cómo era la comunidad cuando eras chico/a? ¿Qué fiestas había? ¿Cómo se llamaba antes?" En el aula compartimos lo que encontramos: cada estudiante cuenta en 1 minuto lo que le respondieron. Anotamos en la pizarra los datos: nombres del pasado, fiestas, trabajos, comidas tradicionales. Miramos fotos antiguas del lugar (si hay disponibles) y comparamos con el presente. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que la historia local se transmite de dos maneras: oral (relatos de los ancianos, canciones, leyendas) y escrita (documentos, registros). Conocemos el concepto de tradición: prácticas, costumbres, fiestas y saberes que pasan de generación en generación. Identificamos el calendario festivo de la comunidad: la fiesta patronal, el carnaval, la Anata, la Pujllay, el Tinku u otras según la región. Analizamos qué función tienen las fiestas: fortalecer la identidad, agradecer a la Madre Tierra, reunir a la comunidad. La identidad cultural: "Soy de aquí y esto me hace especial." (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos el "Libro de historia viva de nuestra comunidad": cada estudiante aporta una página con: dibujo del lugar antes y ahora, una historia oral recogida de un familiar, nombre de una fiesta o tradición y qué significa para la familia. Encuadernamos el libro y lo dejamos en el aula como patrimonio del grado. En grupos preparamos una breve presentación oral de 2 minutos sobre una tradición de la comunidad para compartir con el resto de la escuela. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerramos reflexionando: ¿Qué aprendí sobre la historia y las tradiciones de mi comunidad? ¿Qué me sorprendió del pasado de mi comunidad? ¿Por qué es importante no olvidar las tradiciones? ¿Qué tradición quiero yo mantener viva cuando sea grande? ¿Cómo puedo compartir lo que aprendí con mi familia? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora y respeta la historia, las tradiciones y la identidad cultural de su comunidad, reconociéndolas como fuente de orgullo y pertenencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Describe el origen y las tradiciones de su comunidad usando fuentes orales (relatos de ancianos) e identifica al menos 2 fiestas o costumbres del calendario festivo local y su significado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Recoge información oral sobre la historia local, elabora una página del libro de historia viva y presenta oralmente una tradición de la comunidad ante sus compañeros.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Saberes del abuelo: historia viva',
    'Proyecto de historia oral donde los estudiantes entrevistan a familiares mayores y construyen colectivamente el libro de historia de la comunidad.',
    'cultural', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ════════════════════════════════════════════════════════════════════
-- FIN ITERACIÓN 2b — Primaria · 2° Grado · Trimestre 1
-- Resumen:
--   8  objetivos de aprendizaje (2 variantes × 4 áreas)
--  12  contenidos (3 × 4 áreas)
--  12  secuencias didácticas completas
--  48  momentos formativos (4 por secuencia)
--  ~36 criterios de evaluación SER/SABER/HACER
--   1  recurso didáctico específico (ábaco de palillos)
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-2c-primaria-3grado-trim1.sql ───────────

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2c — Primaria · 3° Grado · Trimestre 1
-- 4 áreas: Comunicación y Lenguajes · Matemática ·
--          Ciencias Naturales · Ciencias Sociales
-- 3 contenidos × 3 secuencias por área = 36 secuencias total
-- ORIGEN: consolidado desde scripts/seed-*-primaria-3-trim1.sql
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Comunicación y Lenguajes · Primaria · 3° · Trimestre 1
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_cuentos uuid; v_rec_dicc uuid; v_rec_papelografo uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 1, 1,
     'Desarrolla capacidades de expresión oral y escrita mediante el análisis del cuento y la anécdota, aplicando los elementos de la comunicación y el uso del orden alfabético, para fortalecer el pensamiento crítico y la comprensión lectora en el aula y la comunidad.',
     1, ARRAY['Educación intracultural, intercultural y plurilingüe']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 1, 1,
     'Practica la comunicación oral, gestual y escrita en situaciones cotidianas, mediante la lectura comprensiva de textos narrativos y la producción creativa de palabras y oraciones, con el propósito de comunicarse de manera respetuosa y clara en la familia y la comunidad.',
     2, ARRAY['Educación comunitaria', 'Educación intracultural']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'SER',
     'Respeta el turno de palabra, escucha con atención e interés las producciones de sus compañeros y valora la diversidad lingüística y cultural de su entorno.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'SABER',
     'Reconoce los elementos de la comunicación (emisor, receptor, mensaje, canal, código), las características del cuento y la anécdota, y el orden alfabético en palabras del entorno.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'HACER',
     'Expresa ideas, sentimientos y experiencias mediante la lectura comprensiva, la escritura creativa de textos narrativos breves y la búsqueda de palabras en orden alfabético.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Texto de aprendizaje de Comunicación y Lenguajes - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos alineados al currículo SEP.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias con ejercicios prácticos.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Antología de cuentos bolivianos para niños',
     'Selección de cuentos breves de la tradición oral boliviana (el cóndor y el zorro, la lechuza y los pollitos, el tigre y el conejo, leyendas regionales) y cuentos universales adaptados.') RETURNING id INTO v_rec_cuentos;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Diccionario escolar ilustrado',
     'Diccionario adecuado al nivel de 3° de Primaria con palabras del castellano y, opcionalmente, equivalencias en lengua originaria de la región.') RETURNING id INTO v_rec_dicc;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'material',
     'Papelógrafos, marcadores y tarjetas de palabras',
     'Papelógrafos blancos tamaño pliego, marcadores de colores, tarjetas con palabras del entorno escritas con letra clara y legible para juegos de orden alfabético y composición de oraciones.') RETURNING id INTO v_rec_papelografo;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_cuentos, v_rec_dicc, v_rec_papelografo];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 1,
     'La comunicación: elementos y formas',
     'La comunicación verbal y no verbal. Elementos de la comunicación: emisor, receptor, mensaje, canal y código. Comunicación oral, gestual y escrita en distintas situaciones de la familia, la escuela y la comunidad.',
     1, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 1,
     'Lectura comprensiva del cuento y la anécdota',
     'Características del cuento: inicio, nudo y desenlace. Personajes principales y secundarios. La anécdota como relato breve de la experiencia personal. Estrategias de lectura: antes, durante y después.',
     2, 4, 'Educación comunitaria') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 1,
     'Escritura creativa y orden alfabético',
     'Producción de textos cortos: descripciones, cartas, recados. El orden alfabético. Series de palabras y búsqueda en el diccionario. Uso de mayúsculas y signos básicos de puntuación.',
     3, 4, 'Educación productiva') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: La comunicación: elementos y formas
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: El teléfono descompuesto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Nos organizamos en círculo y jugamos al "teléfono descompuesto" pasando un mensaje oído a oído hasta llegar al último participante. Comparamos al terminar la frase original con la que llegó al último. Conversamos: ¿Quién fue el emisor? ¿Cuál fue el canal? ¿Por qué cambió el mensaje? Repetimos el juego con frases más largas. Colocamos sobre una mesa objetos: una carta, un celular de juguete y un periódico, y los estudiantes explican cómo se usan para comunicarse. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Construimos en la pizarra los elementos de la comunicación con un esquema sencillo: EMISOR → MENSAJE → RECEPTOR (a través de un CANAL y usando un CÓDIGO). Conceptualizamos la comunicación verbal (palabras) y no verbal (gestos, miradas, postura). Leemos una noticia corta aplicando la estrategia: actividades antes, durante y después de la lectura. Mostramos imágenes de rostros con diferentes expresiones e identificamos la emoción sin que haya una sola palabra escrita. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Salimos al frente y emitimos un mensaje solo con gestos y postura del cuerpo, sin usar una sola palabra. Los demás adivinan qué quisimos comunicar. Después dibujamos en nuestros cuadernos una historieta de tres viñetas (inicio, desarrollo y final) donde se resuelve un conflicto escolar; señalamos con flechas quién es el emisor y el receptor en cada diálogo. Redactamos también una carta breve con un mensaje claro para un compañero o familiar. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos: ¿Por qué es importante escuchar antes de responder? ¿Qué pasa cuando no entendemos el mensaje? ¿Cómo me sentí cuando los demás adivinaron mi gesto? ¿Qué aprendí sobre los elementos de la comunicación? ¿Qué tipo de comunicación uso más en casa: hablada, gestual o escrita? (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El teléfono descompuesto',
          'Juegos clásicos de comunicación, historieta de tres viñetas y dramatización gestual. Sin material costoso.',
          'ludica', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CULTURAL: Mensajes de mi comunidad
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Conversamos en círculo: ¿Cómo se comunica la gente en tu pueblo o ciudad? ¿Qué lenguas se hablan en tu casa? ¿Cómo te avisan cuando hay una fiesta o reunión comunitaria? Cada estudiante comparte un saludo o frase en lengua originaria si la conoce. Recordamos formas tradicionales de comunicación: el wiphalas, los pututus, las campanas de la iglesia, los pregoneros del pueblo. La maestra muestra imágenes de carteles tradicionales y de las wiphalas. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos sobre la diversidad de formas de comunicación que existen en Bolivia: el castellano y las lenguas originarias (quechua, aymara, guaraní y otras), la lengua de señas para personas que no escuchan, los símbolos visuales (carteles, banderas, señales de tránsito), los sonidos (campanas, pututus, sirenas). Conocemos qué son los elementos de la comunicación dentro de cada forma: emisor, receptor, mensaje, canal y código. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Elaboramos en grupos un "Diccionario de saludos de Bolivia" en papelógrafo: incluimos saludos en castellano, en lenguas originarias que conocemos y en lengua de señas (con dibujos). También elaboramos un "Mural de la comunicación en mi comunidad" con dibujos de las formas tradicionales (pututus, wiphalas, pregoneros, mensajes en la radio rural) y modernas (celular, radio, periódico). Compartimos ambos productos con el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos: ¿Qué aprendí sobre las formas de comunicación de mi comunidad? ¿Qué saludo nuevo aprendí hoy? ¿Cómo se comunican mis abuelos? ¿Por qué es importante respetar todas las lenguas y formas de comunicación? ¿Cómo voy a usar lo aprendido cuando salude a alguien en mi pueblo? Nos despedimos saludándonos en distintas lenguas. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Mensajes de mi comunidad',
          'Diversidad lingüística de Bolivia: saludos, formas tradicionales (pututus, wiphalas) y modernas. Diccionario de saludos.',
          'cultural', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 INVESTIGATIVA: Detectives de la comunicación
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Nos transformamos en "Detectives de la comunicación" con libreta de campo. Salimos al patio, los pasillos y la dirección de la unidad educativa a observar todas las formas de comunicación que ocurren: ¿quién habla con quién? ¿quién hace gestos? ¿hay carteles? ¿hay sonidos como campanas o timbres? Anotamos en nuestras libretas con dibujos sencillos al menos 8 escenas de comunicación. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'De vuelta al aula, analizamos las escenas que descubrimos. Para cada una identificamos los 5 elementos de la comunicación: emisor (¿quién emite el mensaje?), receptor (¿a quién va dirigido?), mensaje (¿qué se dice?), canal (¿cómo viaja: voz, papel, gesto, sonido?), código (¿qué lenguaje: castellano, gestos, símbolos?). Hacemos un cuadro grande en la pizarra con cinco columnas y completamos varias filas con nuestras observaciones. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante elabora un "Informe del detective" de una sola página: elige una escena de comunicación que vio, la dibuja en grande y escribe debajo los 5 elementos identificados. Después los detectives "inventores" diseñan en grupos un nuevo canal de comunicación para el aula (cartelera de mensajes, buzón de sugerencias, periódico mural semanal). Presentamos los inventos. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos como detectives: ¿Qué descubrimos sobre la comunicación que no veíamos antes? ¿Qué elemento de la comunicación fue el más difícil de identificar? ¿Qué pregunta nueva tengo? ¿Cómo me sentí siendo un detective con libreta? Cada uno comparte el dato más curioso de su investigación. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Detectives de la comunicación',
          'Observación con libreta de campo de escenas reales de comunicación en la unidad educativa. Identificación de los 5 elementos.',
          'investigativa', 4, 'basicos', 'bs_0_10', true, 'Recorrido por el patio, pasillos, biblioteca y dirección de la unidad educativa.', 2,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Lectura comprensiva del cuento y la anécdota
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 LÚDICA: El cuentacuentos del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Comenzamos preguntando: ¿Cuál es tu cuento favorito? ¿Quién te lo contó por primera vez? Después la maestra lee con expresividad un cuento boliviano corto (puede ser el cóndor y el zorro, el tigre y el conejo, u otro de la tradición oral), haciendo pausas dramáticas y cambiando la voz para cada personaje. Los estudiantes escuchan con atención. Al terminar, conversamos sobre lo que más nos gustó. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos las partes de un cuento usando el ejemplo recién leído: INICIO (¿cómo empieza? ¿qué personajes aparecen? ¿dónde ocurre?), NUDO (¿qué problema o conflicto hay?), DESENLACE (¿cómo se resuelve?). Conocemos también a los personajes principales (los más importantes) y secundarios (los que ayudan). Diferenciamos un cuento (ficción inventada) de una anécdota (algo real que pasó a alguien). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante prepara una "anécdota propia" para compartir: una cosa graciosa, asombrosa o importante que le pasó. La cuentan en grupos pequeños identificando inicio, nudo y desenlace. Después elegimos uno o dos voluntarios para ser "los cuentacuentos del día" frente a todo el aula. Elaboramos también un "Libro colectivo de anécdotas del 3°" donde cada estudiante dibuja y escribe su anécdota. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos: ¿Qué aprendí sobre los cuentos? ¿Qué anécdota me sorprendió más? ¿Cómo me sentí contando mi anécdota? ¿Qué cuento quiero contar la próxima semana? ¿A quién le voy a contar mi anécdota en casa? (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El cuentacuentos del aula',
          'Lectura expresiva de cuentos bolivianos, identificación de inicio-nudo-desenlace y compartir anécdotas propias.',
          'ludica', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CREATIVA: Ilustradores de cuentos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Comenzamos observando cuentos ilustrados de la biblioteca: ¿Cómo son las ilustraciones? ¿Qué nos cuentan sin palabras? ¿Por qué algunas son grandes y otras pequeñas? Después la maestra lee un cuento corto en voz alta SIN mostrar las imágenes. Los estudiantes imaginan los personajes, los paisajes y los momentos clave en su mente y los dibujan rápido en una hoja de "primer borrador". Conversamos: ¿qué dibujaste tú? ¿qué dibujó tu compañero? (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos a identificar las escenas más importantes de un cuento: el momento del inicio que presenta a los personajes, el momento del nudo que muestra el problema, el momento del desenlace que muestra la solución. Conocemos cómo los ilustradores eligen colores, tamaños y expresiones para transmitir emociones: rojo para el enojo, azul para la calma, líneas onduladas para el movimiento. Vemos ejemplos en cuentos infantiles. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Elaboramos un "Cuento ilustrado del 3°" en grupos pequeños. Cada grupo recibe un cuento corto y lo divide en 3 escenas (inicio, nudo, desenlace). Pintamos cada escena con témperas o crayolas en hojas tamaño A3, agregando los diálogos con globos como en una historieta. Al final, montamos una "Exposición de cuentos ilustrados" en las paredes del aula. Cada grupo presenta su trabajo al resto. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos como ilustradores: ¿Qué disfrute más, leer el cuento o dibujarlo? ¿Qué escena fue la más difícil de ilustrar? ¿Qué color usé para representar las emociones? ¿Qué cuento de mis compañeros me llamó más la atención? ¿Quiero ilustrar más cuentos? (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Ilustradores de cuentos',
          'Imaginar cuentos sin imágenes y luego ilustrarlos. Combina lectura y arte plástico.',
          'creativa', 4, 'mixto', 'bs_10_30', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INTEGRADA: Cuento dramatizado
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Conversamos sobre el teatro: ¿Has visto alguna obra de teatro? ¿Qué hacen los actores? Después la maestra reparte un cuento corto a cada grupo de 4-5 estudiantes (puede ser una fábula boliviana o un cuento universal adaptado). Cada grupo lee su cuento en silencio primero y luego en voz alta por turnos. Conversamos en grupo: ¿quiénes son los personajes? ¿qué hacen? ¿qué dicen? (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos qué es la dramatización: convertir un cuento en una pequeña obra de teatro donde representamos a los personajes. Conocemos los elementos básicos del teatro: actores (los personajes), narrador (cuenta lo que pasa), diálogo (lo que dicen los personajes), escenario (dónde ocurre), vestuario (cómo se visten). Aprendemos a hablar fuerte y con expresión cuando actuamos. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada grupo prepara su pequeña dramatización del cuento que les tocó: deciden quién será el narrador, quién cada personaje. Hacen disfraces sencillos con materiales del aula (gorros de papel, capas de tela). Ensayan dos veces y después presentan su obra ante el resto del aula. Cada grupo recibe aplausos y comentarios positivos de los compañeros. Hacemos también un "Programa del día" con los nombres de las obras y los actores. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos después del teatro: ¿Cómo me sentí actuando? ¿Qué fue lo más difícil: hablar fuerte o moverme? ¿Cuál obra de mis compañeros me gustó más y por qué? ¿Qué nuevo aprendí sobre los cuentos al actuarlos? ¿Qué papel quisiera hacer la próxima vez? (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Cuento dramatizado',
          'Lectura, dramatización y representación teatral de cuentos en grupos. Mezcla lectura, oralidad y expresión corporal.',
          'integrada', 4, 'mixto', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Escritura creativa y orden alfabético
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 LÚDICA: El juego de las palabras
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Empezamos con un juego rápido: la maestra dice una letra y cada estudiante debe decir una palabra que empiece con esa letra. Después jugamos "Ensalada de palabras": ponemos tarjetas con palabras del entorno en una caja, cada estudiante saca una, la lee en voz alta y dice si va antes o después de otra en el alfabeto. Cantamos juntos la canción del abecedario para recordar el orden. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos qué es el orden alfabético: ordenar las palabras según las letras del abecedario. Practicamos primero con palabras que empiezan con letras diferentes (banana, mariposa, pelota → b, m, p). Después aprendemos qué hacer cuando dos palabras empiezan con la misma letra: comparar la segunda letra (casa, cielo, cuento → ca, ci, cu). Conocemos para qué sirve el orden alfabético: para buscar en el diccionario y en las guías telefónicas. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Elaboramos un "Abecedario del aula" en papelógrafo grande: cada estudiante recibe una letra y dibuja un objeto del aula que empiece con esa letra (A de aguayo, B de borrador, C de cuaderno...). Después practicamos a ordenar grupos de palabras alfabéticamente en el cuaderno: nombres de mascotas, frutas, partes del cuerpo. Hacemos también el juego de la "Guía telefónica imaginaria": ordenamos los nombres de los compañeros del aula alfabéticamente. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos: ¿Qué fue lo más fácil del juego de palabras? ¿Qué letras me cuestan más recordar dónde van? ¿Para qué me sirve saber el orden alfabético? ¿Cómo voy a usar el diccionario en casa? ¿Qué palabra nueva aprendí hoy? (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El juego de las palabras',
          'Juegos del abecedario, ensalada de palabras y abecedario del aula con dibujos de objetos cotidianos.',
          'ludica', 4, 'basicos', 'bs_0_10', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: Mi pequeño diccionario
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Observamos un diccionario escolar: ¿Cómo está organizado? ¿Cómo encontramos una palabra? La maestra explica las partes: las palabras están en orden alfabético, cada palabra tiene su definición y a veces un ejemplo. Practicamos buscar 5 palabras juntos: nombre de un animal, una fruta, una herramienta, un sentimiento. Conversamos sobre qué palabras nos llamaron la atención. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos qué es un diccionario y para qué sirve: es un libro que guarda las palabras y nos dice qué significan. Las palabras se llaman "entradas" y la explicación se llama "definición". Conocemos cómo se escribe una definición: corta, clara y con palabras que entendemos. Aprendemos también que las palabras pueden tener varios significados según el contexto. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante elabora "Mi pequeño diccionario" en un cuadernillo cosido a mano con hojas blancas: en cada hoja una letra del abecedario. En cada hoja escribe 2 o 3 palabras que conoce, con su definición sencilla y un dibujo. Las palabras pueden ser de su área favorita (animales, futbol, juegos, comida). Al final, mostramos nuestros diccionarios en una "Feria del diccionario" y exploramos los de los compañeros. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos como autores de diccionarios: ¿Qué palabra me costó más definir? ¿Cuál fue mi palabra favorita? ¿Cómo voy a seguir agregando palabras a mi diccionario? ¿Para qué me sirve tener mi propio diccionario? ¿Qué aprendí mientras lo hacía? (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Mi pequeño diccionario',
          'Elaboración de un diccionario personal cosido a mano con palabras del interés del estudiante. Trabajo productivo y duradero.',
          'productiva', 4, 'mixto', 'bs_0_10', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INVESTIGATIVA: Cazadores de palabras
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Nos transformamos en "Cazadores de palabras" con libreta de campo y lupa. Salimos a recorrer el aula, los pasillos y el patio en busca de palabras escritas: en carteles, en libros, en señales, en uniformes, en empaques de productos del kiosco. Anotamos en nuestra libreta todas las palabras nuevas o interesantes que encontramos. Volvemos al aula con nuestra "captura del día". (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Investigamos qué tipo de palabras encontramos: ¿hay nombres de personas? ¿hay verbos (acciones)? ¿hay adjetivos (cómo es algo)? Aprendemos a clasificar palabras en familias: animales, alimentos, colores, sentimientos, números. Conocemos qué son las "palabras nuevas": las que escuchamos por primera vez. Investigamos en el diccionario el significado de 5 palabras nuevas que cazamos. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Elaboramos en grupos un "Mural del cazador de palabras" en papelógrafo grande: dividimos el papel en columnas (animales, colores, acciones, sentimientos, números, otros) y pegamos o escribimos las palabras cazadas en su columna correspondiente, en orden alfabético dentro de cada columna. Después cada estudiante elige 3 palabras nuevas que cazó y las usa en una oración corta original. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Reflexionamos como cazadores: ¿Qué palabra nueva descubrí hoy? ¿Cuál me gustó más? ¿Dónde encontré las palabras más interesantes? ¿Qué quiero seguir investigando? ¿Cómo voy a seguir cazando palabras en mi casa? Cada uno comparte su palabra favorita del día. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Cazadores de palabras',
          'Recolección de palabras reales en la unidad educativa, clasificación por familias y uso en oraciones propias.',
          'investigativa', 4, 'basicos', 'bs_0_10', true, 'Recorrido por aula, pasillos, patio, kiosco y carteles de la unidad educativa.', 4,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;

-- Verificación
SELECT 'secuencias_total' AS tabla, count(*) AS n
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area = 'Comunicación y Lenguajes' AND c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 1;

-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Matemática · Primaria · 3° · Trimestre 1
-- 3 contenidos × 3 secuencias = 9 secuencias didácticas + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_mat uuid; v_rec_abaco uuid; v_rec_billete uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[];
  v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 1, 1,
     'Comprende la lectura, escritura y comparación de números naturales hasta cuatro cifras, aplicando el sistema de numeración decimal en situaciones cotidianas de la comunidad, para fortalecer el pensamiento lógico-matemático y la resolución de problemas en el aula.',
     1, ARRAY['Educación productiva territorial']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 1, 1,
     'Resuelve adiciones, sustracciones y multiplicaciones con números naturales hasta cuatro cifras, aplicando procedimientos ordenados en situaciones de compra-venta y producción de la familia y la comunidad, con el propósito de desarrollar el cálculo y la autonomía matemática.',
     2, ARRAY['Educación productiva territorial', 'Educación intracultural e intercultural']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SER',
     'Demuestra responsabilidad y compromiso al trabajar en grupos comunitarios durante las actividades matemáticas, respetando los aportes y ritmos de aprendizaje de sus compañeros.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SABER',
     'Identifica el valor posicional de cada cifra en números naturales hasta cuatro cifras, comprende los procedimientos de adición, sustracción y multiplicación, y los aplica correctamente.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'HACER',
     'Resuelve operaciones de adición, sustracción y multiplicación con números naturales hasta cuatro cifras, con y sin reagrupación, aplicando procedimientos ordenados en situaciones problemáticas del contexto familiar y comunitario.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Texto de aprendizaje de Matemática - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos alineados al currículo SEP.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias con ejercicios prácticos.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'recurso_natural',
     'Material concreto del entorno',
     'Semillas (maíz, frejol, habas), piedritas, tapas plásticas, vasos descartables, billetes y monedas didácticas, fideos secos. Usados como base 10 para representar valor posicional.') RETURNING id INTO v_rec_mat;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Ábaco escolar o ábaco casero',
     'Ábaco de madera tradicional o ábaco casero con palillos y bolitas de colores agrupadas en columnas (UM, C, D, U). Útil para representar valor posicional y operaciones.') RETURNING id INTO v_rec_abaco;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Billetes y monedas didácticas',
     'Réplicas de los billetes (10, 20, 50, 100, 200) y monedas (1, 2, 5 Bs) del Estado Plurinacional de Bolivia para simulaciones de mercado y operaciones aritméticas.') RETURNING id INTO v_rec_billete;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_mat, v_rec_abaco, v_rec_billete];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 1,
     'Números naturales hasta cuatro cifras',
     'Lectura y escritura de números naturales. Valor posicional en la unidad, decena, centena y unidad de mil. Comparación y orden de números: mayor que, menor que, igual a. Composición y descomposición numérica.',
     1, 4, 'Educación productiva territorial') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 1,
     'Adición y sustracción con números de hasta cuatro cifras',
     'Adición sin y con reagrupación. Sustracción sin y con desagrupación. Resolución de problemas con una y dos operaciones del contexto familiar y comunitario. Estimación y verificación de resultados.',
     2, 4, 'Educación productiva territorial') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 1,
     'Multiplicación como adición reiterada',
     'Concepto de multiplicación como suma repetida. Tablas de multiplicar del 2 al 5. Resolución de problemas multiplicativos sencillos del contexto. Doble, triple y cuádruple de cantidades.',
     3, 4, 'Educación productiva') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Números naturales hasta cuatro cifras
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: La tienda del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Recuperamos saberes previos preguntando a los estudiantes: ¿Cuántos años tiene tu hermana o hermano mayor? ¿Cuántos panes compra tu familia en un día? ¿Cuántos estudiantes hay en la unidad educativa? Observamos billetes y monedas reales (o réplicas) y los agrupamos en unidades, decenas, centenas y miles. Organizados en grupos, ordenamos tarjetas con números de cuatro cifras de menor a mayor en una recta numérica en el piso del aula. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Construimos colectivamente, en la pizarra, una tabla de valor posicional: UM | C | D | U. Explicamos que cada posición vale diez veces más que la siguiente a su derecha. Conceptualizamos las palabras unidad de mil, centena, decena y unidad con ejemplos del entorno: la cantidad de habitantes del distrito (millares), los días del año (centenas), las semanas del mes (decenas), los miembros de una familia (unidades). Diferenciamos los signos mayor, menor e igual con ejemplos contextualizados. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en grupos un "ábaco de papel" con vasos descartables y semillas (o piedritas, fideos secos, tapas de gaseosa) representando unidades, decenas, centenas y unidades de mil. Resolvemos en el cuaderno tres situaciones problemáticas: el costo de los útiles escolares de un grupo, la cantidad de litros de leche que produce la comunidad en una semana, y la suma de habitantes de dos comunidades vecinas. Compartimos nuestros procedimientos y resultados con la clase. (Producción)',
     '80 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos en círculo sobre el trabajo realizado y respondemos en nuestro cuaderno: ¿Qué aprendí sobre los números hasta cuatro cifras? ¿Cómo lo aprendí: trabajando solo, con mis compañeros o con material concreto? ¿En qué situaciones de mi vida diaria me servirá saber comparar y operar con números grandes? ¿Qué dificultades tuve al resolver los problemas? ¿Cómo puedo superar esas dificultades en la próxima clase? (Valoración)',
     '30 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La tienda del aula',
          'Ábaco de papel con semillas y resolución de problemas reales del entorno. Material básico y accesible.',
          'ludica', 4, 'naturales', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: El censo de mi curso
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Recorremos el aula y la escuela contando: cuántos estudiantes hay en cada curso, cuántas mesas, cuántas sillas, cuántos libros en la biblioteca. Anotamos los datos en una "ficha del censo" con dos columnas. Después, en parejas, comparamos qué cantidades son mayores y cuáles menores usando los signos >, < o =. Conversamos sobre la importancia de contar bien para tomar decisiones en la comunidad. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Estudiamos el sistema de numeración decimal: descubrimos que con solo 10 cifras (0 al 9) podemos escribir cualquier número. Aprendemos a leer y escribir números de cuatro cifras: tres mil quinientos doce = 3.512. Practicamos descomponer un número en sus partes: 3.512 = 3.000 + 500 + 10 + 2. Conocemos la regla del valor posicional: cada cifra vale según la columna donde está. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en grupos un "cartel del censo escolar" con los datos reales recolectados, escribiendo los números con cifras y con letras. Diseñamos también una "lotería de números" con tarjetas grandes que tengan números de cuatro cifras y la representación con bloques de base 10 dibujados. Cada grupo presenta su cartel y juega la lotería con el resto del aula. (Producción)',
     '80 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos sobre el censo y nuestras producciones: ¿Por qué es importante contar bien en nuestra comunidad? ¿Qué nuevo descubrí sobre los números grandes? ¿Cómo me sentí siendo parte del censo del aula? ¿En qué trabajo de mi familia se usan números de cuatro cifras? ¿Qué quiero mejorar la próxima semana? (Valoración)',
     '30 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El censo de mi curso',
          'Recorrido por la unidad educativa contando cantidades reales y elaborando carteles y loterías para practicar valor posicional.',
          'productiva', 4, 'basicos', 'bs_0_10', true, 'Recorrido por las aulas, biblioteca y patio de la unidad educativa para contar elementos reales.', 2,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 INVESTIGATIVA: Detectives de números grandes
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Nos convertimos en "Detectives de números grandes" con lupas de papel y libretas. Buscamos en periódicos, revistas, etiquetas de productos del aula y carteles de la unidad educativa números de cuatro cifras: precios, fechas, distancias, kilometrajes. Recortamos o copiamos los números encontrados en nuestra libreta de detective y conversamos sobre qué representa cada número. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las características de los números de cuatro cifras: tienen un dígito en la unidad de mil. Conocemos el "predecesor" y el "sucesor" de un número: el predecesor es el número anterior (3.511) y el sucesor es el número siguiente (3.513). Investigamos juntos: ¿Cuál es el número más pequeño de cuatro cifras? (1.000) ¿Cuál es el más grande? (9.999). Aprendemos a leer los números de derecha a izquierda y de izquierda a derecha. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos un "libro de los números grandes" donde cada equipo investiga 5 contextos donde aparezcan números de cuatro cifras (el km de una ruta entre ciudades, el costo aproximado de una bicicleta, la altura de una montaña, la cantidad de habitantes de un pueblo, la cantidad de semillas en un saco). Para cada uno, dibujamos el contexto y escribimos el número con cifras y con letras. Encuadernamos el libro y lo dejamos en la biblioteca del aula. (Producción)',
     '80 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como detectives: ¿Qué descubrimos sobre los números grandes en nuestra vida diaria? ¿Cuál fue el número más interesante que encontré? ¿Qué pregunta nueva tengo sobre los números? ¿Cómo me sentí buscando números como un detective? ¿Qué quiero seguir investigando? (Valoración)',
     '30 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Detectives de números grandes',
          'Investigación de números reales en periódicos, etiquetas y carteles. Elaboración de un libro colectivo del aula.',
          'investigativa', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Adición y sustracción con cuatro cifras
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 LÚDICA: La feria del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Recuperamos saberes de la semana anterior preguntando: ¿Qué números aprendimos? ¿Cómo se leen? Después transformamos el aula en una "feria boliviana": cada grupo monta un puesto con productos hechos en papel (frutas, panes, verduras, juguetes) y pone precios entre 100 y 999 Bs. Recibimos billetes y monedas didácticas y compramos productos en otros puestos, calculando vuelto en monedas. Anotamos cada transacción en nuestra "libreta del comerciante". (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos el algoritmo de la suma con reagrupación: cuando la suma de una columna supera 9, llevamos una unidad a la columna siguiente. Practicamos con ejemplos: 2.345 + 1.876. Aprendemos también la resta con desagrupación: cuando no podemos quitar, pedimos prestado a la siguiente columna. Practicamos con ejemplos: 5.000 - 2.347. Conocemos las propiedades de la suma: conmutativa (3+4 = 4+3) y asociativa. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Volvemos a la feria del aula y ahora vendemos en cantidades más grandes: calcular el ingreso total de un puesto, el cambio para un cliente que paga con un billete grande, comparar cuál puesto vendió más. Elaboramos un "registro del comerciante" en el cuaderno con la fecha, los productos vendidos, el precio y el total. Al final de la feria, cada grupo presenta su balance y verificamos juntos las cuentas. (Producción)',
     '80 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos en círculo: ¿Qué fue lo más útil que aprendí en la feria? ¿En qué momentos de mi vida diaria voy a usar las sumas y restas con cuatro cifras? ¿Qué error cometí y cómo lo corregí? ¿Me siento más seguro calculando ahora? ¿Qué quiero practicar más en casa? (Valoración)',
     '30 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La feria del aula',
          'Simulación de feria boliviana con billetes y monedas didácticas. Sumas, restas y cálculo de vuelto en situaciones reales.',
          'ludica', 4, 'mixto', 'bs_10_30', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CULTURAL: La chacra y el mercado del pueblo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos en círculo sobre el trabajo de nuestras familias: ¿Quién en tu casa vende algo? ¿Qué venden? ¿Cómo cuentan el dinero al final del día? Recordamos cómo nuestros abuelos y abuelas hacían cuentas antes sin calculadora, usando piedritas, semillas o un ábaco. Escuchamos un breve relato del maestro sobre cómo la gente de las comunidades resuelve problemas matemáticos en el día a día (peso de la cosecha, kilos de carne, precio de la madera). (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos el algoritmo de la suma y resta con cuatro cifras conectándolo con la sabiduría de la comunidad: descomponemos los números en grupos de mil, cien, diez y uno como nuestros abuelos contaban con piedritas. Practicamos en el cuaderno: si un agricultor vendió 3.250 Bs en el mercado del lunes y 2.480 Bs el martes, ¿cuánto vendió en total? Y si gastó 1.350 Bs en semillas, ¿cuánto le quedó? Conocemos también las palabras "suma", "diferencia", "resultado" en castellano. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en grupos pequeños un "Libro de cuentas de mi familia" donde cada estudiante inventa una historia matemática inspirada en el trabajo de su familia: un papá panadero que vende panes, una mamá que teje aguayos y los lleva al mercado, un abuelo que cría ovejas. Cada historia tiene 3 problemas: uno de suma, uno de resta y uno mixto. Compartimos las historias y resolvemos las de los compañeros. (Producción)',
     '80 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos sobre lo aprendido: ¿Qué descubrí sobre cómo mi familia y mi comunidad usan las matemáticas? ¿Cómo me ayudan las sumas y restas en mi vida? ¿Qué historia matemática me gustó más y por qué? ¿Cómo puedo ayudar a mi mamá o papá con las cuentas de la casa? Cantamos juntos una pequeña rima inventada sobre los números. (Valoración)',
     '30 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La chacra y el mercado del pueblo',
          'Sumas y restas con historias inspiradas en el trabajo de las familias bolivianas. Conexión con saberes comunitarios.',
          'cultural', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INTEGRADA: El gran torneo de problemas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Organizamos un "Gran torneo de problemas" en el aula. Formamos equipos de 4 estudiantes. Cada equipo recibe una hoja con 6 problemas reales con números de cuatro cifras: distancias entre ciudades, cantidades de semillas, ingresos de la semana, ahorros de la familia. Resolvemos los problemas en equipo aplicando estrategias diferentes (con ábaco de papel, con dibujos, con el algoritmo escrito). Cada equipo elige su "matemático del día" para presentar. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a identificar qué operación usar leyendo bien el problema: palabras como "en total", "juntos", "más", "agregar" indican suma. Palabras como "quedó", "diferencia", "menos", "perdió", "regaló" indican resta. Hacemos un cartel grande con estas pistas. Conocemos también la importancia de la estimación: antes de calcular exacto, podemos aproximar para saber si el resultado tiene sentido. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada equipo inventa 3 problemas nuevos para retar a otros equipos: uno fácil, uno mediano y uno difícil. Los problemas deben tener una historia que tenga sentido en nuestra comunidad. Intercambiamos los problemas entre equipos y los resolvemos. Al final, premiamos al equipo ganador con un aplauso del aula y todos colocamos los problemas en un "Mural de problemas matemáticos" del aula. (Producción)',
     '80 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como matemáticos: ¿Qué problemas me costaron más? ¿Qué estrategia funcionó mejor: el ábaco, los dibujos o el cálculo escrito? ¿Cómo trabajamos en equipo? ¿Qué le diría a un amigo que tiene miedo a las matemáticas? ¿Qué quiero aprender mejor? (Valoración)',
     '30 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El gran torneo de problemas',
          'Trabajo en equipo resolviendo e inventando problemas. Combina práctica, estrategias y comunidad.',
          'integrada', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Multiplicación como adición reiterada
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 LÚDICA: Los grupos del corral
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Recuperamos saberes con un juego: nos paramos en grupos de 2, después de 3, después de 5 y contamos cuántos somos en total. Después jugamos a "el corral del campesino": dibujamos en el patio o el aula corrales con tiza y ponemos en cada corral la misma cantidad de tarjetas-animalitos. ¿Cuántos animalitos hay en total? Sumamos repetidamente: 5+5+5+5 = 20. Descubrimos que podemos decir "4 veces 5" o "4 x 5". (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos qué es la multiplicación: es una forma rápida de sumar varias veces el mismo número. 3 x 4 significa "3 veces 4" o "4 + 4 + 4". Conocemos las palabras: factor (los números que multiplicamos) y producto (el resultado). Construimos juntos en una cartulina las tablas del 2, del 3, del 4 y del 5 usando dibujos de grupos. Aprendemos también el signo x y descubrimos que 3x4 da el mismo resultado que 4x3 (propiedad conmutativa). (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en parejas un "abanico de multiplicaciones" con cartulina recortada en forma de pájaro o flor: cada hoja tiene una multiplicación de las tablas del 2 al 5 con su resultado y un dibujo que la representa (ej: 3x4 = 12 con 3 grupos de 4 mariposas). Practicamos también con un "dominó multiplicador" donde cada ficha tiene una multiplicación de un lado y un resultado del otro. Jugamos al dominó en grupos. (Producción)',
     '80 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Qué descubrí sobre la multiplicación? ¿En qué situaciones del corral o de mi casa uso la multiplicación sin darme cuenta? ¿Qué tabla me cuesta más recordar? ¿Cómo me sentí jugando el dominó? ¿Qué quiero aprender la próxima semana? Cantamos juntos la canción de las tablas que sepamos. (Valoración)',
     '30 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los grupos del corral',
          'Juegos del corral, abanico de multiplicaciones y dominó multiplicador. Aprendizaje activo de las tablas del 2 al 5.',
          'ludica', 4, 'basicos', 'bs_0_10', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: El taller de costura del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos sobre talleres y producción en nuestra comunidad: ¿Quién hace ropa en tu familia? ¿Cuántos botones tiene una camisa? ¿Cuántas tazas hay en una caja? Después armamos en el aula un "taller de costura": cada estudiante recibe cartulinas con dibujos de camisas y debe pegar 4 botones a cada una. Si hace 5 camisas, ¿cuántos botones usa? Lo descubrimos sumando y multiplicando. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que la multiplicación es la operación perfecta para los talleres y la producción: nos permite calcular rápido cuánto necesitamos producir y cuánto material usar. Estudiamos el doble (multiplicar por 2), el triple (multiplicar por 3) y el cuádruple (multiplicar por 4) de cantidades. Aplicamos en problemas reales: si una panadera hace 250 panes por día, ¿cuántos hace en 3 días? El triple de 250 es 750. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada grupo elabora un "taller productivo" en miniatura: el taller de zapatos (cada zapatero hace 6 zapatos al día, calculamos cuántos en una semana), el taller de pan (cada hornero hace 200 panes por hora, calculamos para 4 horas), el taller de tejido (cada tejedora hace 3 chalinas en una semana, ¿cuántas en un mes?). Cada grupo presenta su taller con dibujos y operaciones. Hacemos también un "Cuadro de la producción semanal" en cartulina grande. (Producción)',
     '80 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como pequeños empresarios: ¿Qué descubrí sobre la producción y la multiplicación? ¿Por qué es útil saber multiplicar rápido en un taller? ¿Qué trabajo de mi comunidad usa la multiplicación todos los días? ¿Cómo me sentí trabajando en mi taller? ¿Qué tipo de trabajo me gustaría hacer cuando sea grande? (Valoración)',
     '30 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El taller de costura del aula',
          'Simulación de talleres productivos para calcular doble, triple y cuádruple. Vincula matemática con trabajo comunitario.',
          'productiva', 4, 'mixto', 'bs_0_10', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: El gran mural de las tablas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Comenzamos con una "rueda matemática": nos paramos en círculo, lanzamos un dado (o dos dados) y todos los del círculo multiplicamos los números que salen. El primero que dice el resultado correcto gana un punto. Después convertimos el aula en un "estudio de arte" cubriendo las mesas con periódicos y preparando témperas, marcadores y crayolas. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Estudiamos las tablas del 2, 3, 4 y 5 con un enfoque artístico: cada tabla tiene su propio "ritmo" y patrón. La tabla del 2 son números pares (2, 4, 6, 8, 10). La tabla del 5 termina siempre en 0 o 5. Descubrimos los patrones jugando con los números. Aprendemos también una canción o rima para cada tabla para memorizarlas con alegría. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en grupos un "Gran mural de las tablas" en papel craft grande pegado en la pared del aula. Cada grupo se encarga de una tabla (2, 3, 4 o 5) y la representa creativamente: con dibujos de animales, frutas, motivos andinos, flores, instrumentos musicales. La tabla del 4 puede tener 4 manos por número, la del 5 estrellas de 5 puntas, la del 3 triángulos. Al final, todos los murales juntos forman una galería matemática del aula. (Producción)',
     '80 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos frente al mural: ¿Qué tabla me gustó más representar y por qué? ¿Qué patrón descubrí en mi tabla? ¿Cómo me sentí mezclando arte y matemáticas? ¿Qué tabla recuerdo mejor ahora gracias al mural? ¿Qué consejo le daría a un compañero que tiene miedo a las multiplicaciones? Cantamos juntos una rima de tabla que hayamos aprendido. (Valoración)',
     '30 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El gran mural de las tablas',
          'Combina arte y matemática: cada grupo representa una tabla creativamente. Identificación de patrones y canciones para memorizar.',
          'creativa', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;

-- Verificación
SELECT enfoque, count(*) AS n
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area = 'Matemática' AND c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 1
 GROUP BY enfoque
 ORDER BY enfoque;

-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Naturales · Primaria · 3° · Trimestre 1
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_lupa uuid; v_rec_lamina uuid; v_rec_huerto uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1, 1,
     'Desarrollamos saberes y conocimientos sobre los seres vivos, el cuerpo humano y los elementos del entorno natural (agua, suelo y aire), mediante la observación, la experimentación y el diálogo con la comunidad, para fortalecer prácticas de cuidado de la salud y de la Madre Tierra.',
     1, ARRAY['Educación en convivencia con la Madre Tierra y salud comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1, 1,
     'Identificamos y valoramos los seres vivos del entorno, las funciones básicas del cuerpo humano y los elementos naturales esenciales para la vida, a través de actividades de investigación, producción y reflexión, en armonía con los saberes ancestrales y la convivencia con la naturaleza.',
     2, ARRAY['Educación en convivencia con la Madre Tierra', 'Educación intracultural']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SER',
     'Demuestra respeto y curiosidad por los seres vivos del entorno, cuida su cuerpo con hábitos de higiene y alimentación, y manifiesta actitudes de protección hacia la Madre Tierra.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SABER',
     'Identifica las características de los seres vivos, las partes y funciones básicas del cuerpo humano, y reconoce la importancia del agua, el suelo y el aire para la vida en la comunidad.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'HACER',
     'Observa, clasifica y registra seres vivos del entorno; practica hábitos de cuidado personal; y aplica acciones concretas de cuidado del agua, el suelo y el aire en la escuela y la familia.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Naturales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre seres vivos, cuerpo humano y elementos naturales.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Lupas, frascos transparentes y libreta de campo',
     'Lupas plásticas (al menos 6 por aula), frascos de vidrio transparentes con tapa para observación de pequeños seres vivos, libretas y lápices para registro de campo.') RETURNING id INTO v_rec_lupa;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Láminas del cuerpo humano y de seres vivos',
     'Láminas didácticas con dibujos del cuerpo humano (sistemas), animales y plantas comunes del entorno boliviano. Pueden ser impresas o dibujadas en papelógrafos.') RETURNING id INTO v_rec_lamina;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Materiales para huerto escolar y experimentos',
     'Semillas (rabanito, perejil, cebolla), tierra, macetas o cajones de madera, regadera, palitas pequeñas. Para experimentos: vasos transparentes, agua, sal, aceite, vinagre, papel filtro.') RETURNING id INTO v_rec_huerto;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_lupa, v_rec_lamina, v_rec_huerto];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1,
     'Los seres vivos: características y diversidad',
     'Características de los seres vivos: nacen, crecen, se alimentan, se reproducen y mueren. Diversidad de animales (mamíferos, aves, peces, reptiles, anfibios, insectos) y plantas (árboles, arbustos, hierbas) del entorno boliviano.',
     1, 4, 'Educación en convivencia con la Madre Tierra') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1,
     'El cuerpo humano: partes y cuidado básico',
     'Partes del cuerpo humano y sus funciones generales. Importancia de la alimentación saludable, la higiene personal y el descanso. Hábitos diarios de cuidado de la salud.',
     2, 4, 'Educación para la producción') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1,
     'El agua, el suelo y el aire: cuidemos la Madre Tierra',
     'Características y usos del agua, el suelo y el aire. Su importancia para los seres vivos. Acciones cotidianas de cuidado y conservación. Contaminación y formas de prevenirla en la escuela y la familia.',
     3, 4, 'Educación en convivencia con la Madre Tierra') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Los seres vivos
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: Cazadores de seres vivos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos en círculo: ¿Qué seres vivos has visto hoy? ¿Cuáles viven cerca de tu casa? Nos transformamos en "Cazadores de seres vivos" con lupa y libreta de campo. Salimos al patio, jardín o zona verde de la unidad educativa. Observamos durante 20 minutos buscando hormigas, mariposas, arañas, lombrices, hierbas, árboles, musgos. Anotamos en la libreta con dibujos lo que vemos: ¿dónde está? ¿cuántos hay? ¿qué hace? (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'De vuelta al aula, aprendemos las características de los seres vivos: NACEN, CRECEN, SE ALIMENTAN, SE REPRODUCEN y MUEREN. Conocemos los grupos: animales (mamíferos como el perro, aves como el gorrión, insectos como la hormiga) y plantas (árboles, arbustos, hierbas). Comparamos un ser vivo con un objeto no vivo (una piedra): ¿qué los diferencia? Hacemos un cuadro grande con dos columnas en la pizarra. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora una "Ficha del cazador" con los seres vivos que descubrió: dibuja a uno (animal o planta), escribe dónde lo encontró, qué grupo es y qué características de los seres vivos demuestra (¿cómo se alimenta? ¿dónde vive?). Reunimos todas las fichas en un "Catálogo de seres vivos del 3°" que pegamos en la pared. Lo presentamos al curso. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos como cazadores-investigadores: ¿Qué ser vivo me sorprendió más? ¿Qué aprendí sobre los seres vivos que no sabía antes? ¿Por qué es importante respetar a todos los seres vivos por más pequeños que sean? ¿Cómo voy a cuidarlos desde hoy? Nos despedimos con un compromiso personal de cuidado. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Cazadores de seres vivos',
          'Observación de campo con lupa y libreta, identificación de características y elaboración de un catálogo del aula.',
          'investigativa', 4, 'basicos', 'bs_10_30', true, 'Recorrido por patio, jardín o zona verde cercana. Lupas recomendadas pero no imprescindibles.', 2,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CULTURAL: Los seres vivos de mi comunidad
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos en círculo: ¿Qué animales hay en tu casa o cerca? ¿Qué plantas crece tu familia? ¿Para qué las usan? Cada estudiante comparte uno o dos seres vivos que conoce de su entorno familiar. La maestra anota en la pizarra y agrupa: animales de granja (gallina, oveja, vaca, cerdo, llama), animales silvestres (ratón, lagartija, pájaros), plantas de comida (papa, maíz, quinua, frutas) y plantas medicinales (manzanilla, coca, eucalipto, malva). (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre la relación entre los seres vivos y la comunidad: nuestros abuelos saben mucho sobre plantas medicinales y crianza de animales. Conocemos que en Bolivia tenemos seres vivos únicos: la llama, el alpaca, el cóndor, el oso jucumari, la quinua, la chirimoya, la cantuta. Aprendemos que cada ser vivo cumple un rol importante en la comunidad: nos da alimento, abrigo, medicina, compañía, alegría. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Como tarea breve, los estudiantes preguntan en casa a sus padres o abuelos: ¿qué planta o animal era importante para ellos cuando eran niños? Al día siguiente compartimos. Elaboramos juntos un "Álbum de los seres vivos de nuestra comunidad" en papelógrafos grandes con tres columnas: nombre del ser vivo, ¿para qué nos sirve?, y quién en mi familia sabe sobre él. Cada estudiante aporta al menos 2 entradas. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos: ¿Qué aprendí de los seres vivos de mi comunidad? ¿Por qué es importante que los abuelos compartan sus saberes? ¿Qué pasaría si un animal o planta de nuestra comunidad desapareciera? ¿Cómo voy a cuidar los seres vivos que conozco? Cada uno cuenta su saber favorito aprendido en casa. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los seres vivos de mi comunidad',
          'Diálogo con saberes familiares: animales de granja, plantas medicinales y especies bolivianas únicas. Álbum colectivo.',
          'cultural', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: El juego de los reinos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Empezamos con el juego "Soy un ser vivo": cada estudiante recibe una tarjeta con el nombre de un ser vivo (gato, mariposa, eucalipto, rosa, hormiga, llama, etc.) y debe imitar cómo se mueve, se alimenta o suena, sin decir su nombre. Los demás adivinan. Después, hacemos el juego "¿A qué grupo perteneces?": los estudiantes se agrupan según si su ser vivo es animal o planta, y dentro de animales si es mamífero, ave, pez, reptil o insecto. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos a clasificar los seres vivos en dos grandes grupos: ANIMALES y PLANTAS. Dentro de los animales conocemos los subgrupos: MAMÍFEROS (tienen pelo, dan leche), AVES (tienen plumas, ponen huevos), PECES (viven en agua, tienen escamas), REPTILES (piel con escamas, ponen huevos), INSECTOS (6 patas, antenas). Dentro de las plantas: ÁRBOLES (grandes, tronco leñoso), ARBUSTOS (medianos), HIERBAS (pequeñas, tallo blando). Hacemos un esquema en la pizarra. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora "Mi tarjeta de identidad de ser vivo": elige un ser vivo, lo dibuja, escribe su nombre y a qué grupo pertenece, qué come, dónde vive y qué característica especial tiene. Después jugamos al "memorice de seres vivos" intercambiando tarjetas con compañeros. Finalmente armamos un "Árbol gigante de la clasificación" en la pared con todas las tarjetas pegadas en sus ramas correspondientes. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos: ¿Qué fue lo más divertido del juego? ¿Qué grupo de seres vivos me cuesta más recordar? ¿Qué ser vivo me gustaría conocer en persona? ¿Aprendí algo nuevo sobre la diversidad de la vida? Compartimos un dato curioso sobre nuestro ser vivo favorito. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El juego de los reinos',
          'Juego corporal de imitar seres vivos, clasificación animal/planta y árbol gigante de la diversidad en el aula.',
          'ludica', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: El cuerpo humano
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 PRODUCTIVA: Mi lonchera saludable
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Comenzamos preguntando: ¿Qué desayunaste hoy? ¿Qué traes para el recreo? Compartimos lo que cada uno trae en su lonchera o mochila. Conversamos qué les hace sentirse fuertes y con energía. La maestra trae frutas, panes integrales, frutos secos o lo que esté disponible. Los estudiantes los observan, los huelen y los prueban. Hablamos sobre cómo nuestro cuerpo necesita alimentos para crecer fuerte y sano. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre las partes del cuerpo humano (cabeza, tronco, extremidades) y las funciones básicas: respirar (con los pulmones), comer (con la boca y digerir con el estómago), moverse (con músculos y huesos), pensar (con el cerebro). Conocemos los tres grupos de alimentos: ENERGÉTICOS (cereales, papa, pan, dan energía), CONSTRUCTORES (carne, huevo, leche, queso, forman músculos) y REGULADORES (frutas y verduras, dan vitaminas). Dibujamos el plato saludable en la pizarra. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante diseña en su cuaderno "Mi lonchera saludable de la semana": dibuja 5 loncheras (una por cada día de clase), incluyendo un alimento de cada grupo (un energético, un constructor y un regulador). En grupos, preparamos una "Lonchera modelo" usando alimentos reales o dibujados en cartulina, la presentamos y explicamos por qué es saludable. Llevamos a casa el dibujo del plato saludable para compartir con la familia. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos: ¿Qué alimento nuevo aprendí a valorar? ¿Cuál es mi grupo de alimentos favorito? ¿Qué voy a cambiar en mi alimentación desde mañana? ¿Cómo le voy a explicar a mi mamá o papá lo del plato saludable? Cada uno comparte su compromiso de salud personal. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Mi lonchera saludable',
          'Cuerpo humano, grupos de alimentos, plato saludable boliviano y diseño de loncheras semanales para casa.',
          'productiva', 4, 'mixto', 'bs_10_30', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CREATIVA: El gran mapa del cuerpo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'En el patio, los estudiantes se acuestan en parejas sobre papelógrafos grandes. Uno se acuesta y el otro dibuja su silueta del cuerpo con marcador grueso. Después intercambian. Cada quien recorta su propia silueta. De regreso al aula, observamos las siluetas y conversamos: ¿qué partes del cuerpo vemos por fuera? ¿qué hay por dentro que no se ve? Compartimos lo que sabemos del cuerpo. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes del cuerpo humano: CABEZA (cabello, cara con ojos, nariz, boca, orejas), CUELLO, TRONCO (pecho, espalda, abdomen), EXTREMIDADES SUPERIORES (hombros, brazos, manos), EXTREMIDADES INFERIORES (piernas, pies). Por dentro tenemos órganos importantes: el corazón que late, los pulmones que respiran, el estómago que digiere, el cerebro que piensa. Aprendemos los hábitos de higiene: bañarse, lavarse los dientes, lavar las manos antes de comer, dormir bien. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante decora "su mapa del cuerpo": pinta y rotula las partes externas (cabello, ojos, boca, brazos, etc.) con marcadores y crayolas. Después dibuja por dentro los órganos básicos: el corazón en el pecho, los pulmones al lado, el estómago en el abdomen, el cerebro en la cabeza. Agrega ícono de un cepillo de dientes en la boca, jabón en las manos, una cama al lado para representar los hábitos de cuidado. Montamos una "Galería del cuerpo humano" en las paredes del aula. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos frente a nuestra silueta decorada: ¿Qué cuido bien de mi cuerpo? ¿Qué necesito cuidar más? ¿Qué órgano me parece más asombroso? ¿Cómo me sentí dibujándome a tamaño real? Cada uno escribe en la silueta un hábito de cuidado que se compromete a hacer todos los días. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El gran mapa del cuerpo',
          'Siluetas a tamaño real en papelógrafo, rotulado de partes externas y órganos internos, hábitos de cuidado.',
          'creativa', 4, 'mixto', 'bs_10_30', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INTEGRADA: El doctor del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos en círculo: ¿Alguna vez te enfermaste? ¿Quién te cuidó? ¿Qué hizo para que te sientas mejor? Compartimos historias breves. Después la maestra presenta una "Consulta médica imaginaria": coloca un paciente de juguete (o un dibujo grande) y trae síntomas (dolor de panza, tos, herida en la rodilla, ojos rojos). Los estudiantes en grupos proponen qué le pasa al paciente y qué consejos darle. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes principales del cuerpo y sus funciones (boca-comer, pulmones-respirar, corazón-latir, piernas-caminar, manos-tomar). Conocemos las enfermedades comunes en niños y cómo prevenirlas: gripe (lavarse las manos, taparse al toser), diarrea (lavar bien los alimentos, hervir el agua), dolor de muelas (cepillarse 2 veces al día). Aprendemos los pasos básicos: lavar herida con agua y jabón, decirle a un adulto cuando algo duele, no automedicarse. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Montamos "El consultorio del 3°" en un rincón del aula con un escritorio, un papelógrafo de receta y un estetoscopio de juguete (puede ser de cartón). Por turnos, los estudiantes hacen el rol de "doctor del día" y "paciente del día". Atienden 4-5 casos: dolor de panza, herida, gripe, dolor de muelas, ojo rojo. El doctor pregunta al paciente, da consejos de cuidado y prevención (no recetas), y escribe la "receta" en el papelógrafo. Finalmente cada estudiante elabora su "Diario del cuidado": un cuadro con sus hábitos saludables del día. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos: ¿Cómo me sentí siendo doctor? ¿Cómo me sentí siendo paciente? ¿Qué consejo me llevo de hoy? ¿Por qué es importante prevenir antes de curar? ¿A quién le voy a contar lo que aprendí? Compartimos los hábitos que vamos a empezar a hacer en casa. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El doctor del aula',
          'Juego de rol con consultorio médico, casos comunes y diario de hábitos saludables. Integra cuerpo, salud y prevención.',
          'integrada', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: El agua, el suelo y el aire
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Mini-laboratorio del medio ambiente
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Convertimos el aula en un "mini-laboratorio del medio ambiente". La maestra trae 3 vasos transparentes y 3 muestras: agua de la pila, agua con tierra y agua con un poco de aceite. Los estudiantes observan, huelen y describen. Luego, recogemos 3 muestras de suelo de diferentes lugares (jardín, patio cerca de basura, suelo natural) y las observamos con lupa. Soplamos un globo y conversamos: ¿qué llenó el globo? ¿qué es el aire? (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre los tres elementos esenciales para la vida: AGUA (sin ella no podemos vivir; viene de ríos, lagos, lluvia; debe ser limpia para beber), SUELO (donde crecen las plantas, vive lombrices, gusanos; nos da el alimento) y AIRE (lo respiramos sin parar; sin él no vivimos ni un minuto). Conocemos qué pasa cuando se contaminan: agua con basura mata peces, suelo con químicos mata plantas, aire con humo nos enferma los pulmones. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Hacemos 3 experimentos cortos en grupos. EXPERIMENTO 1: Filtramos agua con tierra usando papel filtro o tela; observamos qué queda. EXPERIMENTO 2: Plantamos una semilla de rabanito o frijol en un vaso con tierra de jardín y otra en arena seca; las regamos diariamente para ver cuál crece mejor. EXPERIMENTO 3: Atrapamos aire en una bolsa transparente y la apretamos para sentir su presencia. Cada estudiante anota observaciones en su "Cuaderno del científico" con dibujos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos como mini-científicos: ¿Qué experimento me sorprendió más? ¿Qué descubrí del agua, el suelo o el aire? ¿Qué hago en casa que ayuda a cuidarlos? ¿Qué quiero cambiar? Nos comprometemos cada uno con una acción concreta: cerrar la pila al cepillarse, no botar basura al suelo, no quemar plásticos. Anotamos nuestro compromiso en el cuaderno. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Mini-laboratorio del medio ambiente',
          '3 experimentos científicos: filtrar agua, comparar suelos para sembrar, atrapar aire. Cuaderno del científico.',
          'investigativa', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 CULTURAL: Los cuidadores de la Pachamama
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos en círculo: ¿Has escuchado hablar de la Pachamama o Madre Tierra? ¿Qué te han contado en tu casa? Cada estudiante comparte lo que sabe. La maestra cuenta una historia breve sobre cómo nuestros abuelos siempre han pedido permiso a la Madre Tierra antes de sembrar, cómo han cuidado el agua de los ríos y han respetado a los animales. Conversamos: ¿qué hacemos hoy que cuida o daña la Madre Tierra? (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre el agua, el suelo y el aire desde la cosmovisión boliviana: en muchas culturas la Tierra es vista como nuestra madre que nos provee de alimento y agua. Conocemos prácticas tradicionales: la "ayni" o trabajo recíproco para cuidar fuentes de agua, la chacra rotativa para no agotar el suelo, las "challas" para agradecer. Aprendemos que el cuidado no es solo conocimiento, sino una forma de ser y relacionarse. Vinculamos con los 3 elementos: agua = vida, suelo = alimento, aire = respiración. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Elaboramos un "Decálogo de cuidadores de la Pachamama" en grupos: cada grupo escribe 3 compromisos para cuidar el agua, 3 para cuidar el suelo y 3 para cuidar el aire. Los presentamos en papelógrafos decorados con motivos andinos, amazónicos o de la región. Después, en una pequeña ceremonia en el patio, cada estudiante riega una planta o esparce un puñado de semillas como gesto simbólico de cuidado y agradecimiento. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos como cuidadores: ¿Qué aprendí de mis abuelos sobre el cuidado de la Tierra? ¿Por qué es importante el agradecimiento? ¿Qué compromiso me llevo a casa? ¿Qué le voy a contar a mi familia? Cada estudiante elige uno de los 9 compromisos del decálogo y lo lleva escrito en un papelito a casa para recordarlo. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los cuidadores de la Pachamama',
          'Cosmovisión boliviana del cuidado: ayni, challas, chacra rotativa. Decálogo de cuidadores y ceremonia simbólica en el patio.',
          'cultural', 4, 'basicos', 'bs_0_10', true, 'Pequeña ceremonia simbólica en el patio o jardín de la unidad educativa.', 4,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 LÚDICA: Detectives de la contaminación
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Nos transformamos en "Detectives de la contaminación" con libreta y lápiz. Recorremos el aula, los pasillos, el patio y los alrededores cercanos buscando situaciones que dañan al agua, suelo o aire: una pila abierta goteando, basura en el suelo, humo de un vehículo cerca, papeles sueltos. Cada uno anota o dibuja al menos 5 "pruebas". Volvemos al aula y compartimos lo que encontramos. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos los tipos de contaminación: del AGUA (jabones, aceites, basura en ríos), del SUELO (plásticos, pilas, químicos), y del AIRE (humo, polvo, gases). Conocemos sus consecuencias: peces que mueren, plantas que no crecen, niños con tos. Aprendemos las 3 acciones clave: REDUCIR (usar menos plástico), REUTILIZAR (dar segundo uso a las cosas) y RECICLAR (separar basura). Jugamos al "Bingo de la contaminación" con tarjetas. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora un "Cartel de detective ambiental": elige una situación de contaminación que vio y dibuja en grande "ANTES" y "DESPUÉS" mostrando la solución. Pegamos todos los carteles en una "Galería de soluciones" en los pasillos de la unidad educativa para que toda la escuela los vea. Después montamos un "Rincón de las 3 R" con cajas para separar plástico, papel y orgánico, decoradas por los estudiantes. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos como detectives: ¿Qué situación de contaminación me impresionó más? ¿Cuál fue la pista más oculta que descubrí? ¿Qué solución me parece más fácil de hacer? ¿A quién voy a invitar a ser detective conmigo? Compartimos un compromiso de detective ambiental para el siguiente trimestre. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Detectives de la contaminación',
          'Recorrido detectivesco buscando pistas de contaminación, las 3 Rs y Galería de soluciones de antes-después.',
          'ludica', 4, 'basicos', 'bs_0_10', true, 'Recorrido por aula, pasillos, patio y alrededores cercanos de la unidad educativa.', 4,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;

-- Verificación
SELECT 'secuencias_total' AS tabla, count(*) AS n
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area = 'Ciencias Naturales' AND c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 1;

-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Sociales · Primaria · 3° · Trimestre 1
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_mapa uuid; v_rec_simbolos uuid; v_rec_papeles uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1, 1,
     'Reconocemos y valoramos la organización de la familia, la comunidad, la escuela y nuestro país Bolivia, mediante el reconocimiento de sus integrantes, normas de convivencia, espacios y símbolos patrios, para fortalecer la identidad cultural y el ejercicio de la convivencia armónica con respeto a la diversidad plurinacional.',
     1, ARRAY['Educación para la convivencia con valores sociocomunitarios']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1, 1,
     'Identificamos las formas de organización de la familia, la comunidad, la escuela y el Estado Plurinacional de Bolivia a través del diálogo, la observación y la participación, en el marco del respeto a las diferencias culturales y la práctica de los valores comunitarios.',
     2, ARRAY['Educación intracultural, intercultural y plurilingüe']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SER',
     'Valora a su familia, a sus compañeros y a su país, respeta las diferencias culturales y demuestra actitudes de convivencia, solidaridad y responsabilidad en su comunidad escolar.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SABER',
     'Identifica los integrantes y roles de la familia, las normas de convivencia de su escuela y comunidad, los símbolos patrios de Bolivia y reconoce la diversidad de pueblos del Estado Plurinacional.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'HACER',
     'Representa gráficamente su árbol familiar y los espacios de su escuela/barrio, participa en actividades comunitarias del aula y reconoce los símbolos y regiones de Bolivia con sus características.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Sociales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre familia, comunidad, escuela y Estado Plurinacional.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Mapa del Estado Plurinacional de Bolivia',
     'Mapa físico-político de Bolivia con los 9 departamentos, capitales y principales ciudades. Versión impresa de pared y/o mapa imprimible tamaño A3 para cada estudiante.') RETURNING id INTO v_rec_mapa;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Símbolos patrios y wiphala',
     'Imágenes o réplicas en cartulina de la bandera tricolor, el escudo nacional, la wiphala, el patujú, el cantuta, la kantuta y el cóndor. Letra impresa del Himno Nacional de Bolivia.') RETURNING id INTO v_rec_simbolos;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Cartulinas, marcadores, fotos familiares y papelógrafos',
     'Cartulinas de colores tamaño carta, marcadores, lápices de colores, fotos familiares (los estudiantes traen de casa), papelógrafos blancos para murales colaborativos.') RETURNING id INTO v_rec_papeles;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_mapa, v_rec_simbolos, v_rec_papeles];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1,
     'Mi familia y mi comunidad',
     'Tipos de familias: nuclear, extendida, monoparental, ensamblada. Integrantes y roles. La comunidad como conjunto de familias: oficios, autoridades y servicios. Valores de convivencia familiar y comunitaria.',
     1, 4, 'Educación para la convivencia') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1,
     'Mi escuela y mi barrio',
     'Espacios de la escuela: aula, dirección, biblioteca, patio, baños. Personas que trabajan en la escuela. El barrio y sus servicios: plaza, posta, mercado, iglesia, parque. Normas básicas de convivencia y mapas sencillos.',
     2, 4, 'Educación para la convivencia') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1,
     'Bolivia, mi país: símbolos y diversidad',
     'Símbolos patrios: bandera tricolor, escudo nacional, himno, wiphala, patujú, cantuta y cóndor. División política: 9 departamentos. Diversidad de pueblos del Estado Plurinacional: pueblos indígena originario campesinos.',
     3, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Mi familia y mi comunidad
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 CULTURAL: El árbol de mi familia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos en círculo: ¿Quiénes viven contigo? ¿Tienes hermanos, abuelos, tíos cerca? ¿Cómo se ayudan en tu familia? Cada estudiante comparte brevemente cuántas personas viven en su casa y qué hace cada una. La maestra dibuja un árbol grande en la pizarra para hablar del "árbol genealógico". Pedimos que para el día siguiente cada estudiante traiga, si puede, una foto familiar o un dibujo de su familia. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que hay diferentes tipos de familias y todas son valiosas: familia NUCLEAR (papá, mamá e hijos), familia EXTENDIDA (incluye abuelos, tíos, primos), familia MONOPARENTAL (uno solo de los padres con sus hijos) y familia ENSAMBLADA (formada con personas de familias anteriores). Conocemos los roles dentro de la familia: cuidar, proveer, enseñar, acompañar. Aprendemos los valores de convivencia: respeto, amor, ayuda mutua, comunicación. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante elabora "El árbol de mi familia" en una cartulina: dibuja un árbol grande con ramas. En cada rama escribe el nombre y dibuja a un integrante de su familia (papá, mamá, hermanos, abuelos). Si tiene foto, la pega. Bajo el árbol escribe una frase: "Lo que más me gusta de mi familia es...". Compartimos los árboles en una "Galería de familias" pegándolos en las paredes del aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué descubrí de mi familia que no había pensado antes? ¿Qué familia de mis compañeros me llamó la atención? ¿Por qué todas las familias son valiosas aunque sean diferentes? ¿Qué quiero agradecer a mi familia hoy? Cada uno comparte su agradecimiento al cierre. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El árbol de mi familia',
          'Tipos de familia, árbol genealógico personal con fotos o dibujos, galería de familias diversas. Valores de convivencia.',
          'cultural', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: Los oficios de mi comunidad
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Qué trabajan tu papá, tu mamá, tus tíos? ¿Quiénes son las personas que más ves trabajar en tu barrio? Cada estudiante comparte 2 oficios que ve a diario (carpintero, comerciante, profesora, panadero, costurera, conductor de minibús, médico, policía, agricultor, sastre, peluquero, etc.). La maestra anota en la pizarra todos los oficios mencionados. Vemos cuántos hay. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que la COMUNIDAD es el conjunto de familias y personas que viven cerca y se necesitan mutuamente. Cada oficio aporta a la comunidad: el panadero nos da pan, el médico nos cura, el maestro nos enseña, el agricultor nos da alimentos. Sin estos oficios la comunidad no funciona. Aprendemos también que hay AUTORIDADES de la comunidad: junta vecinal, dirigentes indígenas, alcaldía, policía, todos al servicio del bien común. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante elabora "Mi tarjeta del oficio": elige un oficio de su barrio, lo dibuja en una cartulina mediana, escribe el nombre del oficio, qué hace esa persona y cómo ayuda a la comunidad. Después armamos un "Pueblo del 3°" en una pared grande: pegamos una calle dibujada y vamos colocando las tarjetas como casas o tiendas del pueblo. Caminamos por el "Pueblo" y cada estudiante presenta su oficio. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué oficio me parece más necesario en mi barrio? ¿Qué oficio me gustaría hacer cuando sea grande? ¿Cómo me siento ahora cuando veo trabajar a las personas de mi comunidad? ¿A quién voy a agradecer por su trabajo? Cada estudiante elige una persona trabajadora de su comunidad y le hace mentalmente o por escrito una breve nota de agradecimiento. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los oficios de mi comunidad',
          'Inventario de oficios del barrio, autoridades, "Pueblo del 3°" colaborativo en pared y notas de agradecimiento.',
          'productiva', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: Adivina mi rol
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Empezamos con un juego corto: la maestra hace mímica de una acción de un integrante familiar (mecer un bebé, cocinar, manejar, sembrar) y los estudiantes adivinan "¿Quién soy?". Después dividimos al curso en familias de 5-6 estudiantes. A cada familia se le da una situación: una mudanza, una fiesta, un familiar enfermo, un cumpleaños. Cada miembro inventa su rol (mamá, papá, abuelo, hermano mayor) y dramatizan la situación. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos los ROLES dentro de la familia: los adultos cuidan, proveen, deciden y enseñan; los niños aprenden, ayudan, juegan y obedecen; los abuelos comparten sabiduría y cariño; los hermanos se acompañan. Aprendemos también que los ROLES cambian: a veces los hermanos mayores cuidan a los pequeños, a veces los niños ayudan en casa con tareas pequeñas. Lo más importante es la AYUDA MUTUA. Compartimos cómo es esto en nuestras familias. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada familia del juego anterior elabora una "Mini-obra teatral" de su situación. Tienen 20 minutos para definir el rol de cada uno, los diálogos y los gestos. Después presentan la mini-obra al curso (3-5 minutos cada una). Los espectadores adivinan qué rol cumple cada actor y qué situación familiar están dramatizando. Finalmente, cada estudiante escribe en su cuaderno: "En mi familia yo ayudo con..." y "Lo que más necesito de mi familia es...". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos después de las obras: ¿Qué rol fue el más divertido de interpretar? ¿Qué situación familiar es la que más me costó imaginar? ¿Cómo me ayuda mi familia cada día? ¿Qué puedo hacer mejor para ayudar yo a mi familia? Cada uno comparte un compromiso de ayuda en casa. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Adivina mi rol',
          'Mímica, dramatización de situaciones familiares en grupos y mini-obras teatrales. Aprendizaje sobre roles y ayuda mutua.',
          'ludica', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Mi escuela y mi barrio
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 CREATIVA: El mapa de mi escuela y mi barrio
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Hacemos un recorrido por la unidad educativa: aula, pasillos, dirección, baños, patio, biblioteca, comedor, kiosco, sala de profesores. En cada espacio nos detenemos brevemente y conversamos qué se hace ahí y quién trabaja ahí. Vamos anotando o dibujando sencillo en una hoja. Después en el aula compartimos lo observado. La maestra dibuja en la pizarra un plano sencillo de la escuela y vamos completándolo entre todos. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué es un MAPA o PLANO: es un dibujo visto desde arriba que nos ayuda a ubicarnos en un espacio. Conocemos los símbolos sencillos: cuadrado para aulas, líneas para pasillos, círculo para árboles del patio, flecha para indicar la entrada. Aprendemos también las personas que trabajan en la escuela: director/a, maestros/as, portero, personal de limpieza, dirigente de padres, kiosquero. Cada quien tiene un rol importante para que la escuela funcione. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'En grupos de 4-5, elaboramos en un papelógrafo grande "El mapa de nuestra escuela" con sus espacios principales, usando los símbolos aprendidos y agregando nombres. Después cada estudiante dibuja individualmente en su cuaderno "El mapa de mi barrio" con los lugares que recorre cada día: su casa, la escuela, la tienda, la plaza, la iglesia, el mercado, la posta. Usa la flecha para indicar el camino casa-escuela. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos sobre nuestros mapas: ¿Qué lugar de mi escuela me gusta más y por qué? ¿Qué lugar de mi barrio es el más importante para mí? ¿A quién de la escuela quiero agradecer hoy por su trabajo? ¿Qué descubrí dibujando mi mapa? Cada uno comparte un lugar especial. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El mapa de mi escuela y mi barrio',
          'Recorrido escolar, mapa colaborativo en papelógrafo y mapa individual del barrio con casa-escuela.',
          'creativa', 4, 'basicos', 'bs_0_10', true, 'Recorrido por toda la unidad educativa: aulas, dirección, biblioteca, patio, baños, kiosco.', 3,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 INVESTIGATIVA: Exploradores del barrio
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Qué hay alrededor de tu casa? ¿Cómo se llama tu zona o barrio? ¿Hay plaza, mercado, posta? ¿Hay basurales o lugares peligrosos? La maestra propone el rol de "Exploradores del barrio" como tarea de campo (con ayuda de un adulto en casa). Cada estudiante recibe una hoja de investigación con preguntas: ¿cuántas calles hay cerca? ¿qué servicios tiene mi barrio? ¿qué se necesita mejorar? La completan en casa con su familia. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Al día siguiente compartimos lo que investigamos. Aprendemos qué son los SERVICIOS BÁSICOS de un barrio: agua, luz, recojo de basura, transporte público, salud (postas, hospitales), educación (escuelas), seguridad (policía), comercio (mercados, tiendas), recreación (plazas, parques). Conocemos que la mayoría son responsabilidad del MUNICIPIO o ALCALDÍA y que como ciudadanos podemos pedir lo que falta participando en juntas vecinales. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Elaboramos un "Informe del explorador" en grupo: comparamos los barrios investigados. Hacemos un cuadro grande en la pizarra con 3 columnas: servicios que SÍ tenemos, servicios que NO tenemos, problemas que se repiten en varios barrios. En grupos pequeños proponemos 3 ideas concretas para mejorar el barrio (más áreas verdes, mejor recojo de basura, una posta más cerca). Cada grupo presenta su propuesta al curso. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos como exploradores: ¿Qué descubrí de mi barrio que no sabía? ¿Qué barrio de mis compañeros me sorprendió? ¿Qué problema de mi barrio me preocupa más? ¿Qué podría hacer yo, aunque sea pequeño, para mejorar mi barrio? Cada uno comparte una acción posible para hacer en casa o con su familia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Exploradores del barrio',
          'Investigación de campo con familia, comparación de barrios y propuestas concretas de mejora ciudadana.',
          'investigativa', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INTEGRADA: La asamblea del 3°
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Hay reglas en tu casa? ¿Hay reglas en la escuela? ¿Para qué sirven? Cada estudiante comparte 1 o 2 reglas que conoce. Después la maestra presenta una situación problemática del aula: discusiones por el material, golpes accidentales en la fila, ruido durante las explicaciones, basura en el patio. Conversamos en grupos pequeños: ¿qué reglas necesitaríamos para convivir mejor en el 3°? Cada grupo escribe sus propuestas en una hoja. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué son las NORMAS DE CONVIVENCIA: son acuerdos que un grupo se da para vivir bien juntos. Conocemos la diferencia entre reglas autoritarias (impuestas) y reglas dialogadas (acordadas entre todos). Aprendemos sobre la ASAMBLEA: una forma democrática donde todos opinan, discuten y deciden juntos. Conocemos pasos sencillos: presentar el problema, escuchar opiniones, proponer soluciones, votar, escribir el acuerdo. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Realizamos "La asamblea del 3°" siguiendo los pasos aprendidos. Elegimos a 2 moderadores y 1 secretario que anote. Discutimos las 4-5 normas más importantes para el aula. Por cada propuesta se vota a mano alzada. Las normas más votadas se escriben en un papelógrafo grande titulado "Nuestras 5 reglas de oro". Todos firmamos al pie del papelógrafo en señal de compromiso. Pegamos el papelógrafo en un lugar visible del aula. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos después de la asamblea: ¿Cómo me sentí participando? ¿Mi opinión fue escuchada? ¿Hubo desacuerdos? ¿Cómo los resolvimos? ¿Qué regla me parece la más importante y por qué? ¿Cómo voy a recordar las normas durante el trimestre? Cada uno expresa un compromiso personal con una de las normas. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La asamblea del 3°',
          'Práctica democrática del aula: problemas, propuestas, votación y firma de "5 reglas de oro". Convivencia escolar.',
          'integrada', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Bolivia, mi país: símbolos y diversidad
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 CULTURAL: Los colores de Bolivia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Empezamos cantando todos juntos el Himno Nacional de Bolivia. Conversamos: ¿Qué colores tiene nuestra bandera? ¿Has visto la wiphala? ¿Qué representa? La maestra muestra la bandera tricolor, la wiphala, el escudo, el patujú, la cantuta, el cóndor. Por cada uno pregunta: ¿qué saben de él? ¿qué representa? Compartimos lo que sabemos y lo que nos enseñaron en casa o en otros años. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos los SÍMBOLOS PATRIOS de Bolivia: BANDERA TRICOLOR (rojo = sangre de héroes, amarillo = riqueza de la tierra, verde = esperanza y naturaleza). ESCUDO NACIONAL (cerro de Potosí, sol, alpaca, palmera, espigas de trigo). HIMNO NACIONAL (composición de José Ignacio de Sanjinés y Benedetto Vincenti). WIPHALA (símbolo de los pueblos indígenas, 7 colores en cuadros). PATUJÚ (flor de oriente). CANTUTA (flor de occidente). CÓNDOR (ave nacional). (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante elabora "Mi álbum de símbolos patrios" en un cuadernillo de 6 hojas. En cada hoja dibuja, pinta y rotula un símbolo: bandera, escudo, wiphala, patujú, cantuta, cóndor. Al lado de cada dibujo escribe en 2 líneas qué representa. Después en grupos preparamos una pequeña "Demostración patriótica": cada grupo presenta un símbolo, lo explica y propone cuándo se usa (fiestas patrias, escolares, oficiales). Cerramos cantando una estrofa del Himno. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué símbolo nuevo aprendí mejor? ¿Qué siento cuando veo la bandera o canto el Himno? ¿Por qué los símbolos son importantes para un país? ¿Cómo voy a respetarlos siempre? ¿Qué le voy a contar a mi familia sobre lo que aprendí? Cerramos con orgullo cantando otra vez el coro del Himno Nacional. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los colores de Bolivia',
          'Símbolos patrios: bandera, escudo, himno, wiphala, patujú, cantuta, cóndor. Álbum personal y demostración cívica.',
          'cultural', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El gran juego de Bolivia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'La maestra coloca un mapa grande de Bolivia en el suelo (puede ser dibujado con tiza en el patio o impreso en papelógrafos). Jugamos al "Atlas vivo": cada estudiante saca un papelito con el nombre de un departamento (La Paz, Cochabamba, Santa Cruz, Oruro, Potosí, Sucre/Chuquisaca, Tarija, Beni, Pando). Tienen que pararse en su departamento en el mapa y decir su nombre. Después decimos un dato curioso (la ciudad capital, qué se produce, qué fiestas tiene). (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos la DIVISIÓN POLÍTICA de Bolivia: 9 DEPARTAMENTOS con sus capitales. LA PAZ (La Paz), COCHABAMBA (Cochabamba), SANTA CRUZ (Santa Cruz de la Sierra), ORURO (Oruro), POTOSÍ (Potosí), CHUQUISACA (Sucre, ciudad capital del país), TARIJA (Tarija), BENI (Trinidad), PANDO (Cobija). Conocemos las 3 regiones geográficas: ALTIPLANO (oeste, frío), VALLES (centro, templado) y LLANOS (este, cálido). Cada región tiene comidas, vestimentas y bailes propios. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Jugamos al "Gran juego de Bolivia": en grupos de 4, los estudiantes diseñan un juego de mesa simple en una cartulina con casillas que representan los 9 departamentos. En cada casilla escriben una pregunta o un dato sobre ese departamento. Usan dados y fichas (pueden ser piedritas o tapitas). Después intercambian los juegos con otro grupo y juegan. Antes de terminar, cada estudiante completa en su cuaderno un mapa mudo de Bolivia rotulando los 9 departamentos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué departamento me sorprendió más? ¿En qué región vivo? ¿Qué departamento me gustaría conocer? ¿Qué dato curioso me llevo a casa? ¿Por qué es importante conocer todo nuestro país? Cada uno comparte su "departamento favorito de hoy" y un motivo. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El gran juego de Bolivia',
          'Mapa en el patio, juego de mesa por departamentos y mapa mudo individual. División política y regiones.',
          'ludica', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 PRODUCTIVA: La feria de los pueblos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Sabes que en Bolivia hay más de 30 pueblos indígenas? ¿Conoces algún pueblo originario? ¿De dónde viene tu familia? Cada estudiante comparte si conoce a alguien que hable una lengua originaria (quechua, aymara, guaraní, mojeño, etc.). La maestra muestra fotos o imágenes de vestimentas, instrumentos musicales, comidas y bailes típicos de diferentes pueblos: quechuas, aymaras, guaraníes, mojeños, chiquitanos, ayoreos, weenhayek, entre otros. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que Bolivia es un ESTADO PLURINACIONAL: significa que está formado por muchas NACIONES y pueblos indígena originario campesinos. En Bolivia se hablan más de 36 lenguas oficiales. Cada pueblo tiene su lengua, vestimenta, música, comida, fiestas y forma de vida propia. Esta diversidad es nuestra riqueza más grande. Aprendemos a respetar y valorar todas las culturas por igual: ninguna es mejor que otra, todas son hermanas. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Preparamos "La feria de los pueblos del 3°": dividimos al curso en 5-6 grupos. Cada grupo investiga (con ayuda de la maestra y materiales) y presenta un pueblo indígena originario boliviano: nombre, dónde vive, qué lengua habla, qué comida tiene, qué baile o fiesta hacen. Cada grupo arma un stand con cartulinas, dibujos y, si pueden, traen pequeños objetos (una cuchara de palo, un tejido, etc.). Recorremos la feria entre todos visitando cada stand. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos después de la feria: ¿Qué pueblo me llamó más la atención? ¿Qué dato nuevo aprendí de un pueblo que no conocía? ¿Cómo me siento siendo de un país tan diverso? ¿Cómo voy a respetar todas las culturas en mi vida diaria? ¿Mi propia familia tiene raíces en algún pueblo? Cada uno comparte un orgullo o un saludo en alguna lengua originaria si lo conoce. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La feria de los pueblos',
          'Pueblos indígena originario campesinos, lenguas oficiales, feria por grupos con stands de cada cultura.',
          'productiva', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;

-- Verificación
SELECT 'secuencias_total' AS tabla, count(*) AS n
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area = 'Ciencias Sociales' AND c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 1;


-- ─────────── iteracion-2d-primaria-4grado-trim1.sql ───────────

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2d — Primaria · 4° Grado · Trimestre 1 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 3°: textos narrativos/expositivos · números hasta
-- 10.000 · materia/energía/sistemas corporales · geografía boliviana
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
('Primaria','Comunicación y Lenguajes','4°',1,1,
 'Lee comprensivamente fábulas, leyendas y textos expositivos del entorno boliviano identificando ideas principales, secundarias y recursos narrativos, y produce textos escritos (resúmenes y cartas) con estructura adecuada, para fortalecer el pensamiento crítico y la comunicación escrita en la vida escolar y comunitaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en lectura crítica y producción estructurada. Verbo: Lee y produce.'),
('Primaria','Comunicación y Lenguajes','4°',1,1,
 'Comprende y analiza textos narrativos y expositivos de la tradición oral boliviana y de fuentes escritas, amplía su vocabulario a través de estrategias de inferencia y uso del diccionario, y se comunica por escrito con claridad, corrección y adecuación al propósito comunicativo.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis y comunicación escrita propositiva. Verbo: Comprende y se comunica.'),

-- MATEMÁTICA
('Primaria','Matemática','4°',1,1,
 'Lee, escribe, compara y opera con números naturales hasta 10.000 aplicando el valor posicional de unidades de millar, centenas, decenas y unidades, y resuelve problemas de adición, sustracción y multiplicación con reagrupación en situaciones de la economía familiar y comunitaria.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en sistema numérico ampliado y operaciones con reagrupación. Verbo: Lee y resuelve.'),
('Primaria','Matemática','4°',1,1,
 'Aplica el sistema de numeración decimal hasta 10.000, domina las tablas de multiplicar del 6 al 9 y usa el algoritmo de la multiplicación de 2 cifras × 1 cifra para resolver situaciones problemáticas de producción, comercio y vida cotidiana de la comunidad, desarrollando el cálculo mental y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en multiplicación y resolución de problemas productivos. Verbo: Aplica y usa.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','4°',1,1,
 'Identifica las propiedades y estados de la materia, reconoce las formas de energía y sus transformaciones en el entorno, y describe el funcionamiento de los sistemas digestivo, respiratorio y circulatorio del cuerpo humano, para promover hábitos de salud y relaciones responsables con la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en materia, energía y sistemas corporales. Verbo: Identifica.'),
('Primaria','Ciencias Naturales','4°',1,1,
 'Experimenta con las propiedades y cambios físicos de la materia, valora las energías renovables del entorno boliviano y explica el recorrido del alimento, el oxígeno y la sangre en el cuerpo humano, relacionando la ciencia con la salud comunitaria y el uso responsable de los recursos naturales.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: énfasis experimental y relación ciencia-salud-territorio. Verbo: Experimenta y explica.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','4°',1,1,
 'Reconoce y valora la diversidad geográfica de Bolivia (relieve, ríos, climas y regiones naturales), los sectores de la economía nacional y las culturas precolombinas (Tiwanaku, Tawantinsuyu, pueblos del Oriente) como fundamento de la identidad plurinacional, para asumir actitudes de respeto y orgullo por el territorio y los saberes ancestrales.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante A: énfasis en geografía, economía e historia precolonial. Verbo: Reconoce y valora.'),
('Primaria','Ciencias Sociales','4°',1,1,
 'Describe la diversidad geográfica y económica del Estado Plurinacional de Bolivia, investiga las culturas precolombinas que habitaron el territorio, y vincula el pasado ancestral con el presente plurinacional para construir una identidad crítica, solidaria y comprometida con su tierra.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación histórica y construcción identitaria. Verbo: Describe e investiga.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','4°',1,
 'Lectura comprensiva: fábulas y leyendas bolivianas',
 'La fábula: personajes animales, moraleja explícita o implícita, lenguaje figurado. La leyenda boliviana: relato oral de origen real o mitológico que explica fenómenos naturales o costumbres (leyenda del lago Titicaca, el cóndor, la cantuta). Niveles de comprensión lectora: literal (¿qué dice?), inferencial (¿qué quiere decir?) y crítico-valorativo (¿qué pienso?). Estrategias: subrayado, anotaciones al margen, relectura.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','4°',1,
 'El texto expositivo: párrafos, ideas principales e ideas secundarias',
 'Estructura del texto expositivo: introducción (tema y propósito), desarrollo (explicación con datos), conclusión (síntesis). El párrafo como unidad del texto: oración temática y oraciones de apoyo. Estrategias de identificación: la pregunta-guía (¿de qué habla este párrafo?). Esquemas y mapas conceptuales como herramienta de comprensión. Uso del subrayado diferenciado: una línea para idea principal, raya lateral para ideas secundarias.',
 2, 4, 'Educación productiva', ''),
('Primaria','Comunicación y Lenguajes','4°',1,
 'Producción de textos: el resumen y la carta',
 'El resumen: reducir un texto conservando lo esencial sin copiar literalmente. Pasos: leer todo → identificar ideas principales → redactar con propias palabras → revisar. La carta: formal (institución, empresa, autoridad) e informal (amigo, familiar). Partes de la carta: lugar y fecha, destinatario, saludo, cuerpo (exposición, petición), despedida y firma. Diferencia entre carta impresa y mensaje digital. Uso de mayúsculas y signos de puntuación en textos propios.',
 4, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','4°',1,
 'Números naturales hasta 10.000: valor posicional y operaciones de orden',
 'Lectura y escritura de números hasta 10.000 (diez mil). Tabla de valor posicional: UM | C | D | U. Descomposición: 7.348 = 7.000 + 300 + 40 + 8. Antecesor y sucesor. Comparación con los signos >, < e =. Ordenamiento ascendente y descendente. Uso en contextos reales: altitudes, distancias, precios, censos de población. Lectura de números en cifras y en palabras.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','4°',1,
 'Adición y sustracción hasta 10.000 con reagrupación',
 'Algoritmo vertical de la adición con reagrupación hasta 10.000. Algoritmo de la sustracción con desagrupación. Propiedades de la adición: conmutativa, asociativa. Estimación antes de calcular. Prueba de la sustracción. Resolución de problemas con dos operaciones del contexto de compra-venta, producción y economía familiar. Identificar palabras-clave: "en total/juntos" (suma), "sobra/diferencia/más que" (resta).',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','4°',1,
 'Multiplicación: tablas del 6 al 9 y algoritmo de 2 × 1 cifras',
 'Repaso de tablas del 2 al 5. Tablas de multiplicar del 6, 7, 8 y 9: patrones y estrategias nemotécnicas. Propiedad conmutativa y de la multiplicación por 0 y 1. Algoritmo de la multiplicación de dos cifras por una cifra (24 × 3): descomposición y reagrupación. Verificación. Resolución de situaciones problemáticas multiplicativas: igual número de grupos, precio por cantidad, producción diaria.',
 4, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','4°',1,
 'La materia: propiedades, estados y cambios físicos',
 'La materia y sus propiedades generales: masa, volumen, forma, color, textura, olor. Estados de la materia: sólido (forma y volumen fijos), líquido (volumen fijo, forma variable), gaseoso (forma y volumen variables). Cambios de estado: fusión (sólido → líquido), solidificación (líquido → sólido), evaporación (líquido → gaseoso), condensación (gaseoso → líquido). Mezclas: homogéneas (sal en agua) y heterogéneas (agua con tierra). Métodos de separación: filtrado, decantación, evaporación.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','4°',1,
 'La energía: formas, transformaciones y recursos de Bolivia',
 'Definición de energía: capacidad para producir cambios. Formas de energía: solar, eólica, hídrica, calorífica, mecánica, eléctrica, química. Transformaciones: el molino convierte eólica → mecánica; el panel solar convierte solar → eléctrica. Energías renovables (solar, eólica, hídrica, geotérmica) y no renovables (petróleo, carbón, gas natural). Bolivia y sus recursos energéticos: gas natural del sur (Tarija), potencial solar del Altiplano, potencial hídrico del norte. Uso responsable de la energía.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','4°',1,
 'Sistemas del cuerpo humano: digestivo, respiratorio y circulatorio',
 'Sistema digestivo: boca (masticación + saliva) → esófago (conducción) → estómago (digestión química) → intestino delgado (absorción) → intestino grueso (agua) → ano. Sistema respiratorio: nariz → faringe → tráquea → bronquios → pulmones → alvéolos (intercambio gaseoso O₂/CO₂). Sistema circulatorio: corazón (bomba) → arterias (llevan sangre con O₂) → capilares (intercambio) → venas (regresan sangre con CO₂). Relaciones entre los tres sistemas. Hábitos de salud: alimentación, ejercicio, no fumar.',
 4, 4, 'Educación inclusiva', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','4°',1,
 'Geografía de Bolivia: relieve, ríos, climas y regiones naturales',
 'Regiones naturales: Altiplano/Puna (3.500-4.000 msnm, frío, lago Titicaca), Valles (1.000-3.500 msnm, templado, cultivos), Yungas (húmedos y cálidos, vertiente este), Llanos orientales/Trópico (caluroso, ríos grandes, ganadería). Ríos principales: Beni, Mamoré, Pilcomayo, Pilcomaya, Grande. Lagos: Titicaca, Poopó (seco desde 2015), Uru-Uru. Climas: variabilidad según altitud. La cordillera: Occidental (volcanes) y Oriental (nevados: Illimani, Huayna Potosí). Recursos naturales según región.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','4°',1,
 'La economía boliviana: sectores productivos y recursos naturales',
 'Sectores económicos: PRIMARIO (extracción: gas natural, minerales, agricultura, ganadería, madera, pesca); SECUNDARIO (industria/manufactura: alimentos procesados, textiles, cementos); TERCIARIO (servicios: comercio, turismo, transporte, educación, salud). Principales recursos: gas natural (Tarija/Chuquisaca), litio (Uyuni/Potosí), plata/zinc/estaño (Potosí/Oruro), quinua y soya (Altiplano/Santa Cruz), madera y biodiversidad (Amazonía). Exportaciones e importaciones básicas. Relación economía-territorio.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','4°',1,
 'Culturas precolombinas de Bolivia: Tiwanaku, Tawantinsuyu y pueblos originarios',
 'Tiwanaku (600-1.100 d.C.): ubicación (orillas del Titicaca), arquitectura (Puerta del Sol, Akapana, Kalasasaya), tecnología agrícola (camellones/sukakollos), escritura mnemónica (kipus). Tawantinsuyu (Incas, 1.400-1.532 d.C.): organización (4 suyos), el camino inca (Qhapaq Ñan), el quipu, mita y ayni. Pueblos del Oriente y Chaco: guaraníes, ayoreos, mojeños, chiquitanos — organización, territorio y resistencia. Legado: lenguas, agricultura, cosmovisión que perviven hoy.',
 4, 4, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El mural de la fábula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='Lectura comprensiva: fábulas y leyendas bolivianas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra narra oralmente "El cóndor y el zorro" (u otra fábula boliviana de la tradición oral) con expresividad y cambios de voz. Al terminar, los estudiantes responden en parejas: ¿Qué pasó en la historia? ¿Qué personajes hay? ¿Qué lección nos deja? Anotamos las respuestas en la pizarra. Después leemos una segunda fábula de forma independiente (texto impreso o en pizarra) y marcamos las palabras desconocidas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos las características de la fábula: protagonistas son animales con comportamientos humanos; hay un conflicto breve; termina con una MORALEJA (lección de vida). La diferenciamos de la leyenda: la leyenda mezcla lo real y lo mítico, nació en una comunidad real y explica un fenómeno o costumbre (¿por qué el cóndor vive en las alturas? ¿por qué el Titicaca es sagrado?). Practicamos los 3 niveles de comprensión: LITERAL (subrayamos), INFERENCIAL (¿qué quiso decir el autor?) y CRÍTICO (¿estás de acuerdo con la moraleja?). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En grupos de 4 elaboramos el "Mural de la fábula": dividimos un papelógrafo en 4 secciones: (1) Título y personajes con dibujos, (2) Inicio del conflicto (3-4 oraciones), (3) Desenlace (3-4 oraciones), (4) Moraleja con ilustración. Luego cada estudiante responde individualmente en el cuaderno las preguntas de los 3 niveles de comprensión de la leyenda leída en clase. Presentamos el mural al aula explicando los elementos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué diferencia hay entre una fábula y una leyenda? ¿Cuál de los 3 niveles de comprensión me resultó más difícil y por qué? ¿Qué moraleja de una fábula se aplica a mi vida hoy? ¿Qué leyenda de mi comunidad o región conozco? ¿Qué quiero leer la próxima semana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la tradición oral boliviana como patrimonio cultural vivo y muestra curiosidad por las fábulas y leyendas de diferentes regiones del país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Diferencia fábula y leyenda por sus características, identifica la moraleja en una fábula y aplica los tres niveles de comprensión lectora (literal, inferencial, crítico).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Lee fábulas y leyendas bolivianas aplicando los tres niveles de comprensión, elabora el mural de la fábula con los elementos estructurales identificados y responde preguntas de los tres niveles por escrito.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mural de la fábula',
    'Narración oral, lectura en dos niveles y elaboración del mural de la fábula boliviana con los elementos estructurales y la moraleja.',
    'cultural', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Radiografía del párrafo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='El texto expositivo: párrafos, ideas principales e ideas secundarias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra un texto expositivo breve (3 párrafos) sobre un tema del entorno: "El Altiplano boliviano" o "El gas natural en Bolivia". Lo leemos juntos en voz alta. Luego cada estudiante intenta subrayar lo que cree más importante con lápiz. Comparamos en grupos: ¿subrayaron lo mismo o cosas diferentes? Conversamos sobre qué hace difícil elegir lo más importante. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura del texto expositivo: INTRODUCCIÓN (¿de qué habla y para qué?) → DESARROLLO (explicación con datos y ejemplos, organizado en párrafos) → CONCLUSIÓN (síntesis). Dentro de cada párrafo hay una IDEA PRINCIPAL (la más importante, responde "¿de qué trata el párrafo?") e IDEAS SECUNDARIAS (datos, ejemplos, detalles que la apoyan). Estrategia: la pregunta-guía por párrafo. El subrayado diferenciado: línea simple = idea principal, línea al margen = ideas secundarias. Aplicamos con el texto trabajado. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Hacemos la "Radiografía del párrafo": cada grupo recibe un párrafo distinto del mismo texto. En una hoja grande dibujan una "caja de rayos X" con dos columnas: IDEA PRINCIPAL (1 oración) e IDEAS SECUNDARIAS (lista). Presentamos la radiografía al aula ensamblando el texto completo. Luego cada estudiante elabora individualmente un mapa conceptual del texto completo con: título → 3 ideas principales → 2 ideas secundarias por cada una. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos expositivos? ¿Qué estrategia me ayuda más a encontrar la idea principal: la pregunta-guía o el subrayado? ¿Cuándo en la vida real necesito entender un texto expositivo (instrucciones, libros de texto, noticias)? ¿Qué haré diferente la próxima vez que lea un texto difícil? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Muestra perseverancia ante textos más complejos, compartiendo sus dificultades con el grupo y reconociendo las estrategias de los demás como aprendizaje colectivo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce la estructura del texto expositivo (introducción, desarrollo, conclusión), diferencia idea principal de ideas secundarias en un párrafo y conoce las estrategias del subrayado diferenciado y la pregunta-guía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Identifica la idea principal e ideas secundarias de cada párrafo de un texto expositivo usando el subrayado diferenciado y elabora un mapa conceptual del texto completo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Radiografía del párrafo',
    'Análisis colaborativo del texto expositivo: subrayado diferenciado, pregunta-guía por párrafo y mapa conceptual individual.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "La carta que cambia algo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='Producción de textos: el resumen y la carta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra dos cartas: una informal (de una niña a su abuela) y una formal (de una estudiante al director pidiendo materiales para la biblioteca). Las leemos juntos. Conversamos: ¿En qué se parecen? ¿En qué son diferentes? ¿Cuál usa "estimado señor" y cuál "hola abuelita"? ¿Por qué? Listamos en la pizarra las diferencias de tono, vocabulario y estructura. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos las PARTES DE LA CARTA: lugar y fecha (arriba a la derecha), destinatario (nombre + cargo o relación), saludo ("Estimado/a" para formal, "Querido/a" para informal), CUERPO (exposición del asunto y petición o mensaje), despedida ("Atentamente" / "Con cariño"), firma. Diferenciamos FORMAL (para institución/autoridad: tono serio, vocabulario preciso, estructura exacta) e INFORMAL (para amigos/familia: tono cálido, vocabulario personal). Aprendemos también a hacer un RESUMEN en 3 pasos: leer → destacar ideas principales → redactar en propias palabras. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante elige UNA de dos opciones: (A) Escribir una carta formal al alcalde, director o subalcalde de su comunidad solicitando algo concreto (arreglo de la calle, árboles para el patio, libros para la biblioteca); o (B) Escribir una carta informal a un familiar que vive lejos contando algo importante que aprendió este trimestre. Aplicamos la estructura aprendida. En parejas revisamos: ¿tiene todas las partes? ¿el tono es adecuado? Pasamos en limpio en una hoja especial (puede ser decorada). También escribimos el resumen de un texto corto leído en clase aplicando los 3 pasos. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la carta y el resumen? ¿Cuál fue la parte más difícil de escribir mi carta? ¿Para qué sirve saber escribir cartas formales en la vida adulta? ¿Qué diferencia hay entre copiar un texto y hacer un resumen? ¿Cuándo usaré estas habilidades fuera del aula? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Asume la escritura como herramienta de participación ciudadana, valorando la carta como medio de comunicación y petición responsable ante las autoridades e instituciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce las partes de la carta (fecha, destinatario, saludo, cuerpo, despedida, firma), diferencia carta formal e informal, y comprende los tres pasos del resumen.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe una carta (formal o informal) con las partes completas, tono adecuado y propósito claro; y elabora el resumen de un texto breve en sus propias palabras.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La carta que cambia algo',
    'Producción de carta formal o informal con propósito real (petición a autoridad o mensaje familiar) y resumen de texto breve.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Ciudad de números: UM, C, D, U"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='Números naturales hasta 10.000: valor posicional y operaciones de orden';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos datos reales en la pizarra: altitud de La Paz (3.640 m), altitud del lago Titicaca (3.810 m), distancia Cochabamba-Santa Cruz (494 km), precio aproximado de un televisor (2.500 Bs), habitantes de un barrio (8.300 personas). Leemos cada número en voz alta. Los estudiantes acomodan tarjetas-cifras para formar los números y dicen cuántas unidades de millar, centenas, decenas y unidades tienen. Jugamos a "¿Quién es mayor?": la maestra escribe dos números en la pizarra y los estudiantes deciden cuál es mayor y por qué. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Construimos la tabla de valor posicional extendida: UM | C | D | U. Aprendemos que al pasar a la columna de la izquierda el valor se multiplica por 10. Descomponemos: 7.348 = 7.000 + 300 + 40 + 8 = 7 UM + 3 C + 4 D + 8 U. Leemos en palabras: siete mil trescientos cuarenta y ocho. Conocemos el antecesor (número anterior) y sucesor (número siguiente). Aprendemos la regla de comparación: si la cifra de UM es diferente, la de UM decide; si es igual, pasamos a la C, etc. Ordenamos series de números en forma ascendente y descendente. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos la "Ciudad de números": en grupos, construimos en papel una ciudad con edificios que tienen alturas representadas por números de 4 cifras (un edificio de 1.250 m, una montaña de 6.430 m, un río de 3.000 km, etc.). Rotulamos cada elemento con el número en cifras, en palabras y en forma descompuesta. Organizamos un "ranking de los 10 números más grandes de Bolivia" con datos reales (altitudes, distancias, poblaciones). Individualmente resolvemos en el cuaderno 15 ejercicios de lectura, escritura, descomposición y ordenamiento de números hasta 10.000. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números hasta 10.000? ¿En qué situaciones de la vida cotidiana aparecen números de 4 cifras? ¿Cuál es el truco para comparar dos números grandes? ¿Qué número de la ciudad me resultó más difícil de leer y por qué? ¿Cómo explicaría el valor posicional a alguien que no lo sabe? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra interés por los datos numéricos del entorno boliviano (altitudes, distancias, precios) y trabaja con precisión al manipular y registrar números de cuatro cifras.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el valor posicional de UM, C, D y U en números hasta 10.000, descompone números, los lee y escribe en cifras y en palabras, y aplica la regla de comparación entre números de igual cantidad de cifras.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Lee, escribe, descompone y ordena números naturales hasta 10.000 en contextos reales de Bolivia, y ubica correctamente las cifras en la tabla de valor posicional UM|C|D|U.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','material',
   'Tarjetas-cifra para valor posicional',
   'Juego de tarjetas de cartulina con las cifras del 0 al 9, en 4 tamaños que corresponden a UM (más grandes), C, D y U (más pequeñas), para armar números y visualizar el valor posicional de forma concreta.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudad de números: UM, C, D, U',
    'Uso de datos reales de Bolivia para leer, escribir, descomponer y ordenar números hasta 10.000; construcción de una ciudad numérica colaborativa.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "El gran libro de cuentas de la comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='Adición y sustracción hasta 10.000 con reagrupación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos una situación real: el presupuesto de la directiva de padres de la unidad educativa. La maestra escribe en la pizarra: "Ingresó por cuota escolar: 3.750 Bs. Gastaron en pinturas: 1.895 Bs. Recibieron donación de alcaldía: 2.340 Bs. ¿Cuánto tienen ahora?" En grupos resolvemos con ábaco de cartón o palillos agrupados. Verbalizamos cada paso: "En las unidades 0 + 5 = 5. En las decenas 5 + 9 = 14, escribo 4 llevo 1…" Verificamos con la estimación previa. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Formalizamos el algoritmo de la adición con reagrupación hasta 10.000: comenzamos por las unidades y cuando la suma supera 9 llevamos a la columna siguiente. Lo mismo para la sustracción con desagrupación: cuando no podemos restar en una columna, pedimos prestado a la columna inmediata superior. Practicamos la estimación: antes de calcular, redondeamos los números para tener una idea del resultado y detectar errores. Aprendemos a identificar qué operación usar con palabras-clave en el enunciado. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos en grupos "El libro de cuentas de la comunidad": un cuadernillo con 10 problemas reales inventados sobre situaciones de la vida comunitaria (ganancias de la feria, costos de reparación del salón comunal, donaciones recibidas, costos del festival del aula). Cada problema tiene: datos, operación(es), procedimiento y respuesta. Intercambiamos los libros con otro grupo para resolver y verificar. Individualmente completamos 12 operaciones de adición y sustracción con reagrupación con su estimación y prueba. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la suma y la resta con reagrupación hasta 10.000? ¿Cuándo es útil estimar antes de calcular exacto? ¿Qué error cometí más y cómo lo corrijo? ¿Cómo usamos la suma y la resta en la economía familiar o de la comunidad? ¿Qué consejo le daría a alguien que confunde la reagrupación? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con responsabilidad y exactitud en la resolución de problemas económicos de la comunidad, reconociendo la importancia de la precisión matemática para la toma de decisiones colectivas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende los algoritmos de adición con reagrupación y sustracción con desagrupación hasta 10.000, conoce la técnica de estimación previa y las palabras-clave para identificar la operación en un problema.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve adiciones y sustracciones con reagrupación hasta 10.000 aplicando los algoritmos verticales, estima el resultado antes de calcular y verifica con la prueba en situaciones problemáticas de la economía comunitaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El libro de cuentas de la comunidad',
    'Presupuesto real de la directiva escolar para aprender suma y resta con reagrupación hasta 10.000, y producción de un libro de problemas comunitarios.',
    'productiva', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El taller de multiplicación del 6 al 9"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='Multiplicación: tablas del 6 al 9 y algoritmo de 2 × 1 cifras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Empezamos con el juego "El reloj de las tablas": colocamos los números del 1 al 12 como un reloj en la pizarra. La maestra dice un factor (p. ej. 7) y señala un número del reloj (p. ej. 8). El primero que dice el producto correcto (56) gana un punto. Practicamos 5 minutos las tablas del 2 al 5 (repaso) y luego presentamos las del 6 y 7 mediante el juego. Identificamos patrones: la tabla del 6 son múltiplos pares, la del 9 los dígitos siempre suman 9. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las tablas del 6, 7, 8 y 9 con estrategias: tabla del 9 (el dígito de las decenas sube de 0 a 9 y el de las unidades baja de 9 a 0; la suma de dígitos siempre da 9). Tabla del 8 (se puede calcular como 2 × tabla del 4). Tabla del 6 (todos los productos de número par × 6 son pares). El algoritmo de multiplicación 2×1: (24 × 3 = 12 en unidades → 2 llevo 1 → 2×3=6 más 1 = 7 → resultado: 72). Practicamos 6 ejemplos en la pizarra con pasos verbalizados. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos el "Taller de multiplicación": cada grupo produce un "Memorice de tablas" (fichas con la multiplicación en un lado y el resultado en el otro) para las tablas del 6 al 9. Jugamos el memorice inter-grupos. Individualmente resolvemos en el cuaderno: (a) completar las 4 tablas del 6 al 9 con los patrones descubiertos; (b) 10 multiplicaciones de 2 cifras × 1 cifra con el algoritmo; (c) 5 situaciones problemáticas de producción (si una señora hace 37 empanadas por día, ¿cuántas hace en 6 días?). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué tabla del 6 al 9 me cuesta más? ¿Cuál estrategia me ayudó más a recordarla? ¿Para qué me sirve el algoritmo de multiplicar en la vida real? ¿Qué patrón descubrí en las tablas que no conocía antes? ¿Cómo seguiré practicando las tablas en casa? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Persevera en la memorización de las tablas del 6 al 9 reconociendo los patrones como herramientas y compartiendo las estrategias con los compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Conoce las tablas de multiplicar del 6 al 9 con sus patrones (suma de dígitos en tabla del 9, paridad en tabla del 6), y comprende el algoritmo de multiplicación de 2 cifras por 1 cifra con reagrupación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Calcula con fluidez las tablas del 6 al 9 usando patrones, resuelve multiplicaciones de 2 cifras × 1 cifra con el algoritmo vertical y las aplica en situaciones problemáticas de producción y comercio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de multiplicación del 6 al 9',
    'Juego del reloj de tablas, patrones descubiertos, memorice producido por los estudiantes y algoritmo de 2×1 con situaciones productivas.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Laboratorio de la materia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=1 AND titulo='La materia: propiedades, estados y cambios físicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Preparamos el "laboratorio de la materia" con materiales del aula: piedra, agua, globo con aire, sal, aceite, vinagre. Exploramos cada uno: ¿tiene forma propia o toma la del recipiente? ¿ocupa un espacio fijo? ¿se puede comprimir? Anotamos observaciones en una tabla de 4 columnas: objeto | estado | forma | volumen. Observamos también el vapor sobre un recipiente con agua caliente (si es posible) y el hielo si hay disponible. Planteamos: ¿cuándo el agua es sólida, líquida o gaseosa? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la MATERIA es todo lo que ocupa un lugar en el espacio y tiene masa. Sus propiedades: color, olor, textura, dureza, solubilidad. ESTADOS: SÓLIDO (forma y volumen propios, moléculas ordenadas), LÍQUIDO (volumen fijo, forma variable, fluye), GASEOSO (sin forma ni volumen propios, se expande). CAMBIOS DE ESTADO: fusión (hielo → agua al calentarse), solidificación (agua → hielo al enfriarse), evaporación (agua → vapor), condensación (vapor → agua al enfriarse). MEZCLAS: homogénea (sal en agua, parecen una sola cosa) y heterogénea (arena en agua, se ven las dos partes). (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Realizamos 3 experimentos documentados en el "Cuaderno del científico": (1) Mezcla y separación: mezclamos sal con agua → la separamos por evaporación (al sol) y anotamos. (2) Mezcla heterogénea: mezclamos aceite con agua → observamos que no se mezclan → los separamos por decantación. (3) Cambio de estado: observamos mantequilla derritiéndose (o chocolate si hay) → sólido → líquido → anotamos. Para cada experimento: hipótesis inicial, observación, resultado, conclusión. Compartimos resultados en el plenario. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos como científicos: ¿Qué aprendí sobre la materia y sus estados? ¿Qué experimento me sorprendió más? ¿Por qué la sal desaparece en el agua pero no se pierde? ¿Qué ejemplos de cambios de estado veo en la cocina de mi casa? ¿Cómo aplicaré el método científico en mi vida para resolver preguntas? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Desarrolla actitudes científicas: observa con cuidado, registra con honestidad sus resultados, aunque difieran de sus hipótesis, y trabaja en equipo respetando los procedimientos acordados.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Define materia y sus propiedades, describe los tres estados y sus características, explica los cambios de estado (fusión, solidificación, evaporación, condensación) y diferencia mezcla homogénea de heterogénea.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Experimenta los cambios de estado y la separación de mezclas, documenta en el cuaderno científico con hipótesis, observación y conclusión, y clasifica materiales según su estado y tipo de mezcla.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Naturales','Primaria','material',
   'Materiales para experimentos de materia y mezclas',
   'Vasos transparentes, platos, sal de cocina, azúcar, aceite vegetal, vinagre, arena fina, tela o papel filtro, recipiente resistente al calor, palitos o cucharas de madera. Materiales de bajo costo para laboratorio casero.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Laboratorio de la materia',
    'Tres experimentos documentados: separación de mezcla homogénea por evaporación, mezcla heterogénea por decantación, y cambio de estado sólido-líquido.',
    'investigativa', 6, 'basicos', 'bs_10_30', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "La energía que mueve Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=1 AND titulo='La energía: formas, transformaciones y recursos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Preguntamos: ¿Cómo llegó la luz a tu casa esta mañana? ¿Tu familia usa gas, leña o carbón para cocinar? ¿Has visto molinillos de viento? ¿Hay ríos grandes cerca de tu comunidad? Compartimos las respuestas y anotamos en la pizarra. Hacemos el experimento "molino de papel": doblamos papel en forma de hélice y lo ponemos bajo una lamparita encendida (o al sol). Observamos que el aire caliente lo hace girar. Preguntamos: ¿qué convierte la energía calorífica en movimiento? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la ENERGÍA es la capacidad de producir un cambio. Formas: SOLAR (del sol), EÓLICA (del viento), HÍDRICA (del agua en movimiento), CALORÍFICA (del calor), ELÉCTRICA (de los cables), MECÁNICA (del movimiento), QUÍMICA (del combustible). TRANSFORMACIONES: un ventilador convierte eléctrica → mecánica; un panel solar convierte solar → eléctrica; una central hidroeléctrica convierte hídrica → eléctrica. RENOVABLES (se reponen: sol, viento, agua) vs. NO RENOVABLES (se agotan: petróleo, carbón, gas). Bolivia: gas del sur, potencial solar del altiplano, hidroeléctricas del norte. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos elaboramos el "Mapa energético de Bolivia": un mapa de silueta de Bolivia donde marcamos las fuentes de energía de cada región: sol (altiplano), gas (sur), hidroeléctricas (norte/este), viento (altiplano y valles). Añadimos flechas de transformaciones: solar → eléctrica en paneles. Individualmente completamos en el cuaderno una tabla: Forma de energía | Fuente | Renovable (S/N) | Ejemplo en Bolivia | Acción de cuidado. Elaboramos un "Afiche de ahorro energético" para el aula con 5 compromisos concretos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la energía y sus formas? ¿Cuál forma de energía usa más mi familia y es renovable o no? ¿Por qué Bolivia tiene tanto potencial energético? ¿Qué acción concreta haré para ahorrar energía esta semana? ¿Qué le recomendaría a mi familia sobre el uso de la energía? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Adopta compromisos concretos de ahorro energético y valora los recursos energéticos de Bolivia como patrimonio común a cuidar para las generaciones futuras.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Identifica las formas de energía (solar, eólica, hídrica, calorífica, eléctrica, mecánica, química), explica las transformaciones energéticas con ejemplos y diferencia energías renovables de no renovables relacionándolas con recursos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora el mapa energético de Bolivia ubicando fuentes de energía por región, completa la tabla de formas de energía y propone acciones de ahorro energético en la familia y la escuela.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía que mueve Bolivia',
    'Mapa energético de Bolivia por regiones y formas de transformación; afiche de compromisos de ahorro energético para el aula.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "El viaje de un bocado de comida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=1 AND titulo='Sistemas del cuerpo humano: digestivo, respiratorio y circulatorio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Hacemos 3 observaciones en silencio: (1) Masticamos lentamente un trozo de pan y describimos qué sentimos: dureza, sabor cambiante, salivación. ¿A dónde va al tragar? (2) Ponemos la mano en el pecho y contamos latidos en 30 segundos, luego salimos a correr al patio 1 minuto y volvemos a contar: ¿qué cambió y por qué? (3) Respiramos profundo 3 veces: ¿qué entra, qué sale? ¿cómo se mueve el pecho? Anotamos en el cuaderno las 3 observaciones. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los 3 sistemas como un equipo coordinado. DIGESTIVO: boca (masticación + saliva) → esófago (conducción) → estómago (jugos gástricos) → intestino delgado (absorción de nutrientes al torrente sanguíneo) → intestino grueso (absorción de agua) → ano (expulsión). RESPIRATORIO: nariz (filtra y calienta) → faringe → tráquea → bronquios → pulmones → alvéolos (intercambio: O₂ entra a la sangre, CO₂ sale). CIRCULATORIO: corazón (bomba de 4 cámaras) → arterias (sangre con O₂) → capilares → venas (sangre con CO₂) → pulmones de nuevo. Los 3 trabajan juntos: los nutrientes del digestivo y el O₂ del respiratorio viajan por el circulatorio a todas las células. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos en grupos "El viaje de un bocado de comida": una tira de papel larga (2 m) doblada que simula el aparato digestivo. Dibujamos y rotulamos cada órgano en su sección correspondiente (boca, esófago, estómago, intestinos). Luego dibujamos en el cuaderno los 3 sistemas del cuerpo en siluetas separadas con todos los órganos, flechas y nombres. Para el sistema circulatorio usamos rojo para arterias y azul para venas. Individualmente escribimos "El informe médico del cuerpo": qué ocurre en cada sistema cuando hacemos ejercicio. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre cómo trabajan juntos el digestivo, el respiratorio y el circulatorio? ¿Qué le pasa a mi cuerpo cuando no como bien o no hago ejercicio? ¿Qué hábito me comprometo a mejorar para cuidar estos 3 sistemas? ¿Cómo le explicaría a un familiar menor lo que aprendí hoy usando el "viaje del bocado"? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Adopta hábitos concretos de alimentación, ejercicio e higiene para cuidar sus sistemas corporales, reconociendo que la salud personal impacta en la salud comunitaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Describe el recorrido del alimento por el sistema digestivo, el intercambio gaseoso en el sistema respiratorio y el circuito de la sangre en el sistema circulatorio, explicando cómo los tres sistemas trabajan en coordinación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora la tira del sistema digestivo, dibuja los 3 sistemas con órganos rotulados y flechas de circulación, y redacta el informe médico de qué ocurre en cada sistema durante el ejercicio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El viaje de un bocado de comida',
    'Tira de papel de 2 m simulando el sistema digestivo; dibujo de los 3 sistemas corporales con flechas e informe médico sobre el ejercicio.',
    'ludica', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "Exploradores del territorio boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='Geografía de Bolivia: relieve, ríos, climas y regiones naturales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Cada estudiante cierra los ojos y recuerda: ¿Cómo es el paisaje de mi comunidad? ¿Hay cerros, ríos, pampa, selva? ¿Hace frío o calor? ¿Qué plantas y animales hay? Compartimos brevemente. La maestra extiende el mapa de Bolivia en el suelo (o en la pared). Los estudiantes buscan y señalan: su departamento, el lago Titicaca, la capital del país (Sucre), el punto más alto (nevado Sajama), un río grande. Cada uno señala en el mapa dónde cree que está su comunidad. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos las 4 grandes regiones naturales: ALTIPLANO/PUNA (oeste, 3.500-4.000 msnm, frío, lago Titicaca, cultivos de papa y quinua, llamas/alpacas, pocos árboles). VALLES INTERANDINOS (centro, 1.000-3.500 msnm, clima templado, maíz, frutas, trigo). YUNGAS (este de los Andes, húmedos, cálidos, cítricos, coca, biodiversidad). LLANOS/ORIENTE (este, menos de 500 msnm, caluroso y húmedo, ganadería, soya, ríos Beni, Mamoré). RÍOS: Beni, Mamoré, Pilcomayo, Grande. LAGOS: Titicaca (el más alto del mundo navegable), Uru-Uru. CORDILLERAS: Occidental (volcanes) y Oriental (nevados como Illimani, Huayna Potosí). (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos en grupos el "Perfil geográfico de Bolivia": un corte transversal de oeste a este (cordillera → altiplano → valles → yungas → llanos) dibujado en papel largo, con altitudes aproximadas, nombres de regiones, climas, productos y animales de cada zona. Individualmente completamos un mapa mudo de Bolivia marcando: las 4 regiones con colores, 5 ríos, 2 lagos, los nevados Illimani y Sajama y el departamento al que pertenece la comunidad del estudiante. Escribimos 3 características de la región donde vivimos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía de Bolivia? ¿A qué región pertenece mi comunidad y cuáles son sus ventajas y desafíos geográficos? ¿Por qué Bolivia tiene tanta diversidad de paisajes? ¿Qué región que no conozco me gustaría visitar y por qué? ¿Cómo cuido el territorio de mi región? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la diversidad geográfica de Bolivia como riqueza compartida y siente orgullo por la región donde vive, asumiendo compromisos de cuidado del territorio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Describe las 4 regiones naturales de Bolivia (Altiplano, Valles, Yungas, Llanos) con sus características de relieve, clima y producción, e identifica los principales ríos, lagos y cordilleras del territorio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el perfil geográfico transversal de Bolivia y completa el mapa mudo con las 4 regiones, 5 ríos, 2 lagos y los principales nevados, ubicando su departamento y describiendo su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Sociales','Primaria','material',
   'Mapa de Bolivia imprimible y perfil geográfico transversal',
   'Mapa político-físico de Bolivia en tamaño A3 (imprimible) y papel kraft o craft grande para elaborar el perfil geográfico transversal de oeste a este. Incluye referencia de altitudes y regiones naturales.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploradores del territorio boliviano',
    'Perfil geográfico transversal de Bolivia (de los Andes a los llanos) y mapa mudo individual con regiones, ríos y nevados.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "La economía de mi Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='La economía boliviana: sectores productivos y recursos naturales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Traemos al aula 10 objetos o imágenes de objetos: una papa, un lingote de sal (imagen), un carnet de identidad, un tejido de lana, un celular, un litro de aceite, una botella de gas (imagen), un libro, un boleto de bus, una barra de chocolate boliviano. Preguntamos de cada uno: ¿viene de la naturaleza directamente (sector primario), fue fabricado (secundario) o es un servicio (terciario)? Clasificamos entre todos. Conversamos: ¿qué trabajos hacen en la familia para obtener dinero? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los SECTORES ECONÓMICOS. PRIMARIO (extracción de la naturaleza): agricultura (papa, quinua, soya, maíz), minería (plata, zinc, estaño, litio), gas natural, ganadería, pesca, forestería. SECUNDARIO (transformación/industria): cementos, textiles, alimentos procesados, refinerías de gas. TERCIARIO (servicios): comercio, turismo, transporte, banca, educación, salud. RECURSOS NATURALES de Bolivia: gas (sur), litio (Uyuni, el mayor depósito del mundo), minerales (Potosí, Oruro), biodiversidad (norte amazónico), agua (muchos ríos). Debatimos: ¿estos recursos son infinitos o hay que cuidarlos? (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos elaboramos el "Periódico económico de Bolivia": cada grupo cubre un tema: (a) el gas natural en el sur, (b) el litio de Uyuni, (c) la agricultura del Altiplano y los valles, (d) el turismo (salar, Tiwanaku, carnaval), (e) el comercio en las ferias locales. Cada artículo tiene: título, 5 oraciones de información, un dato sorprendente y un dibujo. Ensamblamos el periódico y lo leemos en voz alta. Individualmente completamos en el cuaderno el "Árbol económico de Bolivia" con ramas por sector y hojas con ejemplos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía de Bolivia? ¿En qué sector económico trabaja mi familia? ¿Cuál recurso natural de Bolivia me parece más importante y por qué? ¿Qué pasaría si agotamos nuestros recursos? ¿Qué puede hacer Bolivia para desarrollarse sin destruir la Madre Tierra? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora el trabajo de las personas en todos los sectores económicos y reconoce la responsabilidad colectiva de usar los recursos naturales con criterio de sostenibilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Diferencia los tres sectores económicos (primario, secundario, terciario) con ejemplos bolivianos, e identifica los principales recursos naturales del país y las regiones donde se encuentran.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Clasifica actividades económicas en los tres sectores, redacta un artículo periodístico sobre un recurso natural boliviano y elabora el árbol económico de Bolivia con ejemplos por sector.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía de mi Bolivia',
    'Periódico económico por grupos (gas, litio, agricultura, turismo, comercio) y árbol económico de Bolivia con los tres sectores.',
    'productiva', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Viajeros en el tiempo: Tiwanaku y el Tawantinsuyu"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='Culturas precolombinas de Bolivia: Tiwanaku, Tawantinsuyu y pueblos originarios';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes: la Puerta del Sol de Tiwanaku, la ciudadela de Machu Picchu (Perú, del Tawantinsuyu), el camino inca (Qhapaq Ñan), una comunidad guaraní, un tejido aymara. Preguntamos: ¿Qué ven? ¿Qué les llama la atención? ¿Cuándo creen que fue construido? ¿Quiénes lo construyeron? Anotamos las hipótesis del grupo. La maestra muestra en el mapa dónde estaban estas civilizaciones en lo que hoy es Bolivia. Conversamos: ¿Qué sabemos de nuestros antepasados? ¿Nos parecemos en algo a ellos? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre las 3 grandes culturas precolombinas del territorio boliviano. TIWANAKU (600-1.100 d.C.): junto al lago Titicaca, desarrollaron la arquitectura megalítica (Puerta del Sol, pirámide Akapana, Kalasasaya), los camellones o sukakollos (caminos agrícolas en zonas inundadas), el sistema de kipus (cuerdas con nudos para contar). TAWANTINSUYU/INCAS (siglo XIV-1532): organización en 4 suyos, el Qhapaq Ñan (red de caminos de 30.000 km, declarado Patrimonio de la Humanidad), el quipu, la mita (trabajo rotativo), el ayni (reciprocidad). PUEBLOS DEL ORIENTE Y CHACO (guaraníes, ayoreos, mojeños, chiquitanos): organización en comunidades autónomas, economía de caza, pesca, recolección y agricultura rotativa. Su legado vive hoy. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos el "Libro de los ancestros" en grupos: cada grupo recibe una cultura (Tiwanaku, Incas, Guaraníes/Pueblos del Oriente). Crean 3 páginas: (1) ¿Dónde y cuándo vivieron? (mapa pequeño + línea de tiempo), (2) ¿Cómo se organizaban? (dibujo + 5 oraciones), (3) ¿Qué legado dejaron que usamos hoy? (lista de al menos 4 ejemplos). Compilamos los tres libros en una "Exposición de los ancestros de Bolivia". Individualmente completamos una línea de tiempo con las 3 culturas, sus fechas y sus principales aportes. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las culturas que vivieron en Bolivia antes de la colonia? ¿Qué me sorprendió más de Tiwanaku, de los Incas o de los pueblos del oriente? ¿Qué legados de estas culturas veo en mi comunidad hoy (lengua, alimentos, prácticas)? ¿Por qué es importante conocer y valorar nuestra historia ancestral? ¿Me siento heredero de estas culturas? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reconoce y valora el legado de las culturas precolombinas bolivianas como parte de su identidad plurinacional, asumiendo actitudes de respeto y orgullo por el pasado ancestral.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Describe las características principales de Tiwanaku (Puerta del Sol, sukakollos), el Tawantinsuyu (Qhapaq Ñan, quipu, mita) y los pueblos del oriente y chaco, situándolos en el tiempo y el espacio del territorio boliviano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el libro de los ancestros con mapa, línea de tiempo y análisis del legado, y completa una línea de tiempo con las tres culturas, sus fechas y sus principales aportes a la civilización boliviana.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Viajeros en el tiempo: Tiwanaku y el Tawantinsuyu',
    'Libro de los ancestros por grupos (Tiwanaku, Incas, pueblos del oriente) y línea de tiempo individual con legados que perviven hoy.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ════════════════════════════════════════════════════════════════════
-- FIN ITERACIÓN 2d — Primaria · 4° Grado · Trimestre 1
-- Resumen:
--   8  objetivos de aprendizaje (2 variantes × 4 áreas)
--  12  contenidos (3 × 4 áreas)
--  12  secuencias didácticas completas
--  48  momentos formativos (4 por secuencia)
--  ~36 criterios de evaluación SER/SABER/HACER
--   3  recursos didácticos específicos
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-2e-primaria-5grado-trim1.sql ───────────

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2e — Primaria · 5° Grado · Trimestre 1 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 4°: texto argumentativo/periodístico · números
-- hasta 1.000.000/fracciones/división · la célula/sistemas locomotor
-- y nervioso/ecosistemas bolivianos · Colonia/Independencia/Estado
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
('Primaria','Comunicación y Lenguajes','5°',1,1,
 'Lee, analiza y produce textos argumentativos, crónicas y reportajes del entorno boliviano identificando la intención comunicativa, las ideas del autor y los recursos del lenguaje periodístico, para desarrollar el pensamiento crítico, la expresión fundamentada y la participación ciudadana informada.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en análisis crítico y producción periodística. Verbo: Lee, analiza y produce.'),
('Primaria','Comunicación y Lenguajes','5°',1,1,
 'Comprende la estructura y los recursos del texto argumentativo y del texto periodístico boliviano, construye argumentos fundados en evidencia y produce textos expositivo-argumentativos breves con coherencia, cohesión y corrección ortográfica, ejercitando la ciudadanía comunicativa activa.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en argumentación con evidencia y escritura cohesionada. Verbo: Comprende y construye.'),

-- MATEMÁTICA
('Primaria','Matemática','5°',1,1,
 'Lee, escribe, ordena y opera números naturales hasta 1.000.000 y números decimales en contextos reales, aplica los algoritmos de multiplicación de 2×2 cifras y de la división exacta e inexacta, e introduce el concepto de fracción y sus operaciones básicas para resolver situaciones problemáticas de la economía, la ciencia y la vida cotidiana boliviana.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en sistema numérico ampliado, algoritmos y fracciones. Verbo: Lee y opera.'),
('Primaria','Matemática','5°',1,1,
 'Aplica el valor posicional extendido hasta el millón y los números decimales, domina los algoritmos de multiplicación y división con reagrupación, y utiliza el concepto de fracción como parte de un todo y como cociente para resolver situaciones de reparto, producción y medición en contextos de la comunidad boliviana, fortaleciendo el razonamiento proporcional.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en fracciones y razonamiento proporcional. Verbo: Aplica y utiliza.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',1,1,
 'Describe la célula como unidad fundamental de la vida diferenciando la célula animal de la vegetal, explica el funcionamiento del sistema locomotor y nervioso del cuerpo humano, y analiza las relaciones tróficas y el equilibrio de los ecosistemas bolivianos para promover actitudes de cuidado de la salud y del medio ambiente.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en célula, sistemas corporales y ecosistemas. Verbo: Describe y analiza.'),
('Primaria','Ciencias Naturales','5°',1,1,
 'Investiga la célula como unidad de vida comparando tipos y organelos, relaciona el cuidado del sistema locomotor y nervioso con hábitos saludables concretos, y construye cadenas y redes tróficas de ecosistemas bolivianos reconociendo el impacto humano en el equilibrio ecológico de la Madre Tierra.',
 2, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en investigación y relación salud-ecosistema. Verbo: Investiga y construye.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',1,1,
 'Comprende y valora críticamente el proceso histórico de Bolivia desde la Colonia hasta el Estado Plurinacional (Constitución 2009), reconociendo la resistencia indígena, los actores de la Independencia y la organización del Estado boliviano actual para construir una identidad ciudadana crítica, plural y comprometida.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en proceso histórico y ciudadanía. Verbo: Comprende y valora.'),
('Primaria','Ciencias Sociales','5°',1,1,
 'Investiga los procesos históricos coloniales, independentistas y republicanos de Bolivia identificando las causas, los actores y las consecuencias de cada período, y describe la organización del Estado Plurinacional (CPE 2009, tres órganos, autonomías) para ejercer sus derechos ciudadanos con conciencia histórica y sentido de pertenencia.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación histórica y derechos ciudadanos. Verbo: Investiga y describe.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','5°',1,
 'El texto argumentativo: opinión, argumentos y contraargumentos',
 'Definición de texto argumentativo: texto que defiende una postura con razones. Estructura: TESIS (postura clara), ARGUMENTOS (razones con ejemplos, datos o citas), CONTRAARGUMENTOS (reconocer la postura contraria y refutarla), CONCLUSIÓN (reafirmar la tesis). Conectores argumentativos: porque, por lo tanto, sin embargo, aunque, en conclusión. Diferencia entre hecho (verificable) y opinión (subjetiva). El debate oral como forma de argumentación colectiva. Recursos retóricos básicos: pregunta retórica, ejemplo, cita de autoridad.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','5°',1,
 'La crónica y el reportaje: textos periodísticos informativos',
 'El texto periodístico como registro de la realidad social. La NOTICIA: estructura de la pirámide invertida (lo más importante primero): titular, lead (qué, quién, cuándo, dónde, por qué), cuerpo con datos, fuentes. La CRÓNICA: relato periodístico de un evento en orden cronológico con descripción vívida. El REPORTAJE: investigación más profunda con contexto, testimonios y análisis. Tipos de fuentes: primarias (testigos, documentos originales) y secundarias (libros, noticias previas). Verificación de la información: distinción entre fuente confiable y rumor.',
 2, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','5°',1,
 'Producción de textos argumentativos y expositivo-argumentativos',
 'El párrafo argumentativo: oración temática (tesis mini) + 2-3 argumentos con conectores + oración de cierre. La producción del ensayo corto (3-4 párrafos): introducción con tesis → desarrollo argumentativo (2 párrafos) → conclusión. Proceso de escritura: planificación (mapa argumental) → borrador → revisión (coherencia, conectores, ortografía) → versión final. Revisión entre pares con rúbrica sencilla. Uso de diccionario de sinónimos para evitar repeticiones. Corrección ortográfica: uso del punto y seguido, punto y aparte, dos puntos y comillas.',
 4, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','5°',1,
 'Números naturales hasta 1.000.000 y números decimales',
 'Lectura, escritura y valor posicional hasta el millón: C.M. | D.M. | U.M. | C | D | U. Descomposición: 543.217 = 500.000 + 40.000 + 3.000 + 200 + 10 + 7. Números decimales: décimas, centésimas, milésimas. Representación en la recta numérica. Lectura: "tres coma catorce" (3,14). Comparación de decimales. Contextos reales: población de ciudades bolivianas, precios de mercado, medidas (1,5 m, 2,35 kg). Redondeo al entero, décima o centésima más cercana.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','5°',1,
 'Multiplicación y división de números naturales',
 'Algoritmo de multiplicación de 2 cifras × 2 cifras (23 × 45) con reagrupación. Productos parciales. Propiedades: distributiva en el algoritmo. División exacta (12 ÷ 3 = 4) e inexacta (13 ÷ 3 = 4 resto 1). Algoritmo de la división: dividendo, divisor, cociente, resto. División por una cifra y por dos cifras (simplificado). Prueba de la división: (cociente × divisor) + resto = dividendo. Resolución de problemas de múltiples pasos con las cuatro operaciones. Relación multiplicación-división (operaciones inversas).',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','5°',1,
 'Fracciones: concepto, tipos, equivalencia y operaciones básicas',
 'Fracción como parte de un todo: numerador/denominador. Representación gráfica con figuras partidas. Tipos: propias (numerador < denominador), impropias (numerador ≥ denominador), mixtas (entero + fracción). Fracciones equivalentes: 1/2 = 2/4 = 3/6. Simplificación: dividir numerador y denominador por el MCD. Comparación de fracciones con igual denominador y con denominadores distintos. Suma y resta de fracciones con igual denominador. Fracción como cociente: 3/4 = 3 ÷ 4. Contextos: recetas, distancias, reparto de tierras, producción.',
 4, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',1,
 'La célula: unidad fundamental de la vida',
 'La célula como unidad básica de todos los seres vivos (Teoría celular de Schleiden y Schwann, 1839). Tipos de células: PROCARIOTAS (sin núcleo definido: bacterias) y EUCARIOTAS (con núcleo: animales, plantas, hongos). Célula animal vs. vegetal: semejanzas (membrana, citoplasma, núcleo, mitocondrias, ribosomas) y diferencias (pared celular, cloroplastos y vacuola grande solo en vegetal). Funciones básicas: membrana (selecciona qué entra y sale), núcleo (ADN, información hereditaria), mitocondria (energía), ribosoma (proteínas). Niveles de organización: célula → tejido → órgano → sistema → organismo.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','5°',1,
 'Sistemas locomotor y nervioso del cuerpo humano',
 'SISTEMA ÓSEO: 206 huesos en el adulto, clasificación (largos, cortos, planos, irregulares), articulaciones (fijas, semimóviles, móviles). SISTEMA MUSCULAR: músculos voluntarios (esqueléticos) e involuntarios (lisos, cardíaco). Trabajo conjunto: tendón une músculo a hueso; contracción y relajación. Higiene postural y prevención de lesiones. SISTEMA NERVIOSO: central (encéfalo: cerebro, cerebelo, bulbo + médula espinal) y periférico (nervios). La neurona: dendritas → cuerpo → axón → terminales. El arco reflejo: estímulo → receptor → nervio sensitivo → médula → nervio motor → efector → respuesta. Hábitos: descanso, alimentación, lectura, no drogas.',
 2, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','5°',1,
 'Ecosistemas bolivianos: cadenas tróficas y equilibrio ecológico',
 'Ecosistema: conjunto de seres vivos (biocenosis) + factores físicos (biotopo) en interacción. Componentes: PRODUCTORES (plantas: fotosíntesis), CONSUMIDORES primarios (herbívoros), secundarios (carnívoros), terciarios (superdepredadores), DESCOMPONEDORES (bacterias, hongos). Cadena trófica: pasto → llama → puma → descomponedores (Altiplano). Red trófica: múltiples cadenas interconectadas. Ecosistemas de Bolivia: bosque amazónico (biodiversidad), Altiplano (puna, fauna endémica: vicuña, suri, flamenco), Chaco (sequía y adaptaciones), yungas (transición). Amenazas: deforestación, minería, quema, caza furtiva. Equilibrio ecológico: si se extingue un eslabón, colapsa la cadena.',
 4, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',1,
 'La Colonia en Bolivia: conquista, mita y resistencia indígena',
 'Llegada de los españoles al Tawantinsuyu (1532): conquista violenta, Pizarro y Atahualpa. Fundación de ciudades coloniales: La Plata (Sucre, 1538), La Paz (1548), Potosí (1545). La mita minera de Potosí: trabajo forzado de indígenas en el Cerro Rico; millones de muertos. La encomienda y el tributo. La Iglesia y la evangelización: sincretismo religioso. Resistencias indígenas: Gran Rebelión Katarista 1781 (Tupac Katari y Bartolina Sisa, La Paz), Santos Marka Tola. El Cerro Rico y la economía colonial: "La ciudad que valía más que Europa". Legado colonial: idiomas, arquitectura, mestizaje.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','5°',1,
 'La Independencia de Bolivia: causas, proceso y fundación',
 'Causas de la Independencia: ideas ilustradas (Rousseau, Locke), crisis del Imperio Español (invasión napoleónica 1808), desigualdad colonial, criollos que quieren el poder. El Primer Grito Libertario: 25 de mayo de 1809 en Chuquisaca (La Paz fue el 16 de julio). Las guerras de independencia (1809-1825): guerrilleros y montoneras, Juana Azurduy de Padilla. Bolívar y Sucre: la Batalla de Ayacucho (1824) y la liberación del Alto Perú. 6 de agosto de 1825: Acta de la Independencia en Sucre. Fundadores: Simón Bolívar (nombre), Antonio José de Sucre (primer presidente). La primera Constitución (1826).',
 2, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','5°',1,
 'El Estado Plurinacional de Bolivia: Constitución 2009 y organización',
 'Bolivia como Estado Plurinacional: reconocimiento de 36 naciones y pueblos indígena originario campesinos (CPE 2009, Art. 1). La Nueva Constitución Política del Estado (2009): proceso constituyente, Asamblea Constituyente, referéndum. Los CUATRO ÓRGANOS del Estado: Ejecutivo (presidente + ministros), Legislativo (Asamblea: Cámara de Senadores y Cámara de Diputados), Judicial (Tribunal Supremo, Agroambiental, Constitucional Plurinacional), Electoral (TSE). Las AUTONOMÍAS: departamental, regional, municipal e indígena origina campesina. Derechos fundamentales en la CPE: a la vida, educación, salud, tierra, idioma propio. La democracia intercultural: representativa, directa y comunitaria.',
 4, 4, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El gran debate del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='El texto argumentativo: opinión, argumentos y contraargumentos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Presentamos un tema polémico del entorno escolar: "¿Debería haber recreo más largo en la escuela?" o "¿Los celulares deberían permitirse en clase?" Cada estudiante escribe en una tarjeta SU POSTURA (a favor / en contra) con UNA razón. Leemos las tarjetas en voz alta sin juzgar. Separamos el aula en dos lados: a favor y en contra. Cada lado tiene 3 minutos para conversar sus razones. Un vocero de cada lado las comparte. La maestra anota en la pizarra las razones de ambos lados. ¿Podemos convencer al otro lado? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura del texto argumentativo: TESIS (postura clara en 1-2 oraciones), ARGUMENTOS (razones + ejemplos o datos que la apoyan; mínimo 2-3), CONTRAARGUMENTO (reconocer la postura contraria: "Si bien es cierto que...") + REFUTACIÓN ("sin embargo, ..."), CONCLUSIÓN (reafirmar la tesis con una frase memorable). Conectores clave: PARA ARGUMENTAR (porque, ya que, por lo tanto, esto demuestra que), PARA CONTRAARGUMENTAR (aunque, si bien, a pesar de), PARA CONCLUIR (en conclusión, en definitiva, por todo lo anterior). La diferencia entre HECHO (comprobable: "Bolivia tiene 36 naciones") y OPINIÓN ("Bolivia es el mejor país"). (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Realizamos "El gran debate del aula" sobre un tema boliviano: "¿Debería Bolivia producir más litio o proteger el salar?" o "¿Es importante aprender una lengua originaria en la escuela?". Paso 1: individualmente escribimos el esquema argumental: tesis + 3 argumentos + 1 contraargumento + conclusión (10 minutos). Paso 2: debate oral por equipos de 4 (2 a favor, 2 en contra): 2 min para argumentar, 1 min para refutar, 1 min para concluir. Paso 3: individualmente redactamos el texto argumentativo completo (12-15 oraciones) aplicando la estructura y los conectores aprendidos. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto argumentativo? ¿Cuál fue el argumento más difícil de construir y por qué? ¿Cambié de opinión durante el debate? ¿Qué diferencia hay entre argumentar y discutir? ¿Para qué me sirve saber argumentar en la vida cotidiana, en la familia y en la comunidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Escucha activamente las posturas contrarias, respeta las opiniones ajenas durante el debate y reconoce que el desacuerdo fundamentado es una forma de aprendizaje colectivo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce la estructura del texto argumentativo (tesis, argumentos, contraargumento, conclusión), diferencia hecho de opinión y conoce los conectores argumentativos, contrastivos y conclusivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Elabora el esquema argumental de un tema boliviano, participa en el debate oral con argumentos y refutaciones, y redacta el texto argumentativo completo aplicando la estructura y los conectores adecuados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El gran debate del aula',
    'Debate oral estructurado sobre tema boliviano (litio o salar, lenguas originarias) y producción del texto argumentativo completo con esquema previo.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "El periódico de la escuela"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='La crónica y el reportaje: textos periodísticos informativos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra trae 2 noticias bolivianas recortadas o escritas (sin fuente visible): una noticia verificable (actividad oficial, dato oficial) y una noticia falsa o exagerada. Las leemos en voz alta. Los estudiantes votan cuál es verdadera y cuál falsa, explicando por qué. Analizamos: ¿qué señales usaron para decidir? ¿Hay titular sensacionalista? ¿Hay fuentes citadas? ¿Hay fecha y lugar? ¿Podemos verificar el dato? Conversamos sobre la responsabilidad del periodismo y los riesgos de la desinformación. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los géneros periodísticos. La NOTICIA: responde 6 preguntas (qué, quién, cuándo, dónde, cómo, por qué), estructura de pirámide invertida (lo más importante primero). La CRÓNICA: relato en orden cronológico de un evento con descripción vívida (feria, partido, acto cívico). El REPORTAJE: investigación amplia con contexto histórico, testimonios de fuentes y análisis; puede tener entrevistas. FUENTES: primaria (testigo directo, documento original, comunicado oficial) vs. secundaria (libro, noticia anterior, enciclopedia). Verificar = confirmar con al menos 2 fuentes distintas. El titular: breve, preciso, no engañoso. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Producimos "El periódico de la escuela": grupos de 3-4 eligen un evento real de la escuela o comunidad (un acto cívico, un problema del barrio, el inicio del año escolar, una actividad cultural). Cada grupo produce: (a) UNA NOTICIA con titular + lead (las 6 W) + 3 párrafos del cuerpo; (b) UNA CRÓNICA del mismo evento en orden cronológico con detalles vívidos (descripción de ambiente, diálogos, sensaciones). Maquetamos en una hoja grande como periódico mural. Exponemos el periódico al resto del curso; los lectores identifican qué género es cada texto y dicen si convencen. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos periodísticos? ¿Cuál fue lo más difícil de redactar: el titular, el lead o el cuerpo? ¿Cómo voy a leer las noticias de ahora en adelante? ¿Por qué es peligrosa la información falsa en la comunidad? ¿Qué tipo de periodista me gustaría ser si eligiera esa carrera? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Desarrolla sentido crítico ante la información mediática, valora la verificación de fuentes como responsabilidad ciudadana y respeta la privacidad de las personas al informar sobre eventos reales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Diferencia los géneros periodísticos (noticia, crónica, reportaje) por su estructura y propósito, conoce la pirámide invertida, las 6 preguntas de la noticia y la distinción entre fuentes primarias y secundarias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Redacta una noticia con titular, lead (las 6 W) y cuerpo en 3 párrafos, y una crónica del mismo evento en orden cronológico con detalles descriptivos, presentando ambos en formato de periódico mural.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El periódico de la escuela',
    'Producción de noticia + crónica de un evento real escolar o comunitario, maquetado como periódico mural y expuesto al curso.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Mi primer ensayo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='Producción de textos argumentativos y expositivo-argumentativos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Leemos juntos un ensayo corto escrito por un estudiante de 6° grado sobre "por qué debería haber más árboles en nuestra escuela". Identificamos en el texto: ¿cuál es la tesis? ¿cuántos argumentos hay? ¿usa conectores? ¿hay contraargumento? ¿cómo termina? Luego cada uno elige UN tema que le interese de la vida escolar o comunitaria boliviana y escribe en 3 minutos el mayor número de ideas a favor que se le ocurran. Compartimos en parejas y elegimos el argumento más fuerte de cada uno. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos el proceso de escritura del ensayo corto (3-4 párrafos). PLANIFICACIÓN: el mapa argumental (tesis central + 2-3 razones + 1 contra + 1 conclusión). BORRADOR: escribir sin borrar, concentrándose en las ideas. REVISIÓN con la lista de control: ¿la tesis es clara? ¿cada párrafo tiene oración temática? ¿uso conectores variados? ¿hay ortografía incorrecta? ¿las palabras se repiten mucho? CORRECCIÓN: usar el diccionario de sinónimos para la variedad léxica. El PÁRRAFO ARGUMENTATIVO: oración temática → 2-3 razones con ejemplos → oración de cierre. Correctores de ortografía: puntuación, uso de b/v, h, ll/y, mayúsculas al inicio de oración y en nombres propios. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Escribimos "Mi primer ensayo" sobre un tema boliviano elegido: sugerencias: la importancia del idioma aymara/quechua en la escuela, por qué Bolivia debe proteger la Amazonía, la importancia del deporte en la educación, por qué debería haber más libros en la biblioteca. Proceso completo: (1) Mapa argumental en 10 min; (2) Borrador en 20 min; (3) Revisión con lista de control en 10 min; (4) Revisión en parejas (cada uno lee el ensayo del compañero y señala 2 puntos fuertes y 1 para mejorar); (5) Versión final en limpio. El ensayo debe tener: mínimo 12 oraciones, 3 conectores argumentativos distintos, un contraargumento y corrección ortográfica. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la escritura de ensayos? ¿Cuál fue el paso más difícil: planificar, escribir o revisar? ¿Cambié algo de mi borrador al releerlo? ¿Por qué es importante revisar lo que escribimos? ¿Sobre qué otro tema boliviano me gustaría escribir un ensayo? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Asume la escritura como proceso que implica planificar, revisar y mejorar, valorando la retroalimentación del compañero como herramienta de crecimiento y no como crítica personal.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce el proceso de escritura (planificación, borrador, revisión, versión final), la estructura del ensayo corto y del párrafo argumentativo, y las normas ortográficas de puntuación, b/v, h y mayúsculas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe un ensayo corto sobre tema boliviano completando las 4 etapas del proceso (mapa argumental, borrador, revisión con lista de control, versión final), con tesis clara, conectores variados, contraargumento y corrección ortográfica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi primer ensayo',
    'Proceso completo de escritura del ensayo corto sobre tema boliviano: mapa argumental → borrador → revisión en parejas → versión final.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Un millón de bolivianos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='Números naturales hasta 1.000.000 y números decimales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos datos reales de Bolivia en la pizarra: población de Santa Cruz (2.312.000 hab.), extensión de Bolivia (1.098.581 km²), precio del litio por tonelada ($18.000 USD), altitud del vuelo de avión (10.600 m), distancia La Paz–Buenos Aires (1.934 km), goles en el campeonato mundial de 1930 (70 goles). Cada estudiante elige un dato y lo representa en la tabla de valor posicional ampliada. También presentamos precios de mercado con decimales: 1 kg de papa = Bs. 2,50. Leemos en voz alta los decimales: "dos coma cincuenta". (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Ampliamos la tabla de valor posicional: C.M. | D.M. | U.M. | C | D | U (centenas de millar, decenas de millar, unidades de millar, centenas, decenas, unidades). 1.000.000 = 10 centenas de millar. Descomponemos: 743.256 = 700.000 + 40.000 + 3.000 + 200 + 50 + 6. Para decimales: la coma separa los enteros de los decimales. Primera decimal = décimas (1/10), segunda = centésimas (1/100), tercera = milésimas (1/1000). 2,75 = 2 + 7/10 + 5/100. Comparación de decimales: 2,5 > 2,49 porque la décima es mayor. Redondeo: 3,67 → décima más cercana = 3,7; al entero = 4. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos "El libro de los números grandes de Bolivia": cada grupo recibe 3 fichas con datos reales de Bolivia (población, extensión, producción, precios). Para cada dato: escribe el número en cifras y en palabras, descompone, ubica en la tabla de valor posicional y redondea al millar o centena más cercana. Individualmente en el cuaderno: (a) completar 10 ejercicios de lectura, escritura y descomposición hasta 1.000.000; (b) ordenar 8 números decimales de menor a mayor; (c) resolver 5 problemas contextualizados con decimales (precios de mercado, medidas). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números hasta el millón y los decimales? ¿Qué me resulta más difícil: los números grandes o los decimales? ¿En qué situaciones de la vida real usamos números hasta el millón? ¿Cuándo usamos los decimales en el mercado, en recetas, en el deporte? ¿Qué truco uso para no confundirme con los decimales? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra curiosidad por los datos numéricos de Bolivia y trabaja con exactitud al representar, descomponer y comparar números grandes y decimales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el valor posicional hasta 1.000.000 con las columnas C.M., D.M., U.M., C, D, U; conoce la notación decimal (décimas, centésimas, milésimas) y el procedimiento de redondeo al entero, décima o centésima.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Lee, escribe, descompone y ordena números naturales hasta 1.000.000 y números decimales con hasta tres cifras decimales en contextos reales de Bolivia, y los redondea al orden indicado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','material',
   'Tabla de valor posicional ampliada hasta el millón',
   'Cartel o ficha imprimible con las columnas C.M. | D.M. | U.M. | C | D | U y la extensión decimal (décimas, centésimas, milésimas), con fichas de colores para insertar cifras y visualizar la posición.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Un millón de bolivianos',
    'Datos reales de Bolivia (población, extensión, precios) para leer, escribir, descomponer y comparar números hasta 1.000.000 y decimales.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "La fábrica del aula: multiplicar y dividir"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='Multiplicación y división de números naturales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos la situación: "Una cooperativa textil de Cochabamba produce 34 chompas por día. ¿Cuántas produce en 28 días? Si esas chompas se envían en cajas de 6, ¿cuántas cajas completas hay y cuántas chompas sobran?" Los estudiantes intentan resolver con los algoritmos que conocen. Cada grupo propone su método (suma repetida, estimación, algoritmo vertical). Debatimos qué método es más eficiente para números grandes. Estimamos el resultado antes de calcular. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Formalizamos el ALGORITMO DE MULTIPLICACIÓN 2×2 cifras. Ejemplo: 34 × 28. Método por productos parciales: 34 × 8 = 272 (primer parcial); 34 × 20 = 680 (segundo parcial); 272 + 680 = 952. Método vertical con reagrupación: se organiza igual pero sin separar. Verificación con estimación (30 × 30 = 900, cercano a 952 ✓). Para la DIVISIÓN: términos (dividendo ÷ divisor = cociente, resto). Algoritmo de la división (galera): dividir → multiplicar → restar → bajar. División exacta: resto = 0. División inexacta: queda resto ≠ 0. Prueba: cociente × divisor + resto = dividendo. Relación inversa: si 34 × 28 = 952, entonces 952 ÷ 28 = 34. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Simulamos "La fábrica del aula": grupos de 4 reciben una tarjeta de producción con datos de una empresa boliviana inventada (productores de quinua, tejedoras, panadería, ganadería). Deben resolver 4 problemas usando multiplicación y división: ¿cuánto producen en N días? ¿cuántas cajas de M se llenan? ¿cuánto gana cada trabajador si se divide el total en partes iguales? ¿cuánto sobra? Presentamos los resultados con la verificación de cada operación. Individualmente: 8 multiplicaciones de 2×2 cifras y 6 divisiones con prueba en el cuaderno. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre multiplicar y dividir números grandes? ¿Cuál de los dos algoritmos me resultó más difícil de aprender? ¿Por qué es importante verificar el resultado? ¿Cómo usan la multiplicación y la división los productores, los comerciantes y las familias en la vida real? ¿Qué error cometí más seguido y cómo lo evitaré? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con precisión y perseverancia en los cálculos, verifica sus resultados y valora la exactitud matemática como herramienta de la vida productiva y económica de la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el algoritmo de multiplicación de 2×2 cifras por productos parciales y el algoritmo de la división (dividir, multiplicar, restar, bajar), diferencia división exacta de inexacta y conoce la relación inversa entre multiplicación y división.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve multiplicaciones de 2 cifras × 2 cifras y divisiones con su verificación (prueba) en situaciones de producción y economía boliviana, estimando el resultado antes de calcular.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fábrica del aula: multiplicar y dividir',
    'Simulación de empresa boliviana con problemas de multiplicación 2×2 y división con prueba; verificación de cada operación en contexto productivo.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El mercado de las fracciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='Fracciones: concepto, tipos, equivalencia y operaciones básicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos al aula una naranja, una hoja de papel y una barra de chocolate (o dibujos en papel). Dividimos la naranja en 4 partes iguales. Preguntamos: si me como 3 partes, ¿qué fracción comí? ¿Qué fracción sobra? Dividimos la hoja en 8 partes, sombreamos 3. ¿Es la misma cantidad que 3/4 de la naranja? Comparamos. Luego presentamos el escenario: "En la feria, una señora tiene 12 litros de aceite. Vendió 3/4 de su aceite. ¿Cuántos litros vendió?" Discutimos cómo resolver. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos qué es una FRACCIÓN: parte de un todo, representada como a/b (numerador/denominador). El denominador dice en cuántas partes iguales se divide el todo; el numerador dice cuántas partes tomamos. TIPOS: PROPIA (3/4: numerador < denominador, menor que 1), IMPROPIA (5/4: numerador ≥ denominador, igual o mayor que 1), MIXTA (1¼: entero + fracción propia). EQUIVALENCIA: 1/2 = 2/4 = 3/6 (multiplicamos o dividimos numerador y denominador por el mismo número). SIMPLIFICACIÓN: dividir por el MCD. COMPARACIÓN con igual denominador: 3/7 > 2/7. SUMA Y RESTA con igual denominador: 3/7 + 2/7 = 5/7 (solo se suman los numeradores). FRACCIÓN COMO COCIENTE: 3/4 = 3 ÷ 4 = 0,75. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Simulamos "El mercado de las fracciones": 5 puestos con situaciones de reparto boliviano. Cada grupo rota por los puestos (5 min c/u): (1) Puesto de quinua: representar fracciones con dibujos y clasificar propias/impropias; (2) Puesto de leche: encontrar fracciones equivalentes; (3) Puesto de charque: comparar fracciones con igual denominador; (4) Puesto de pan: sumar y restar fracciones con igual denominador; (5) Puesto de mote: convertir fracción en decimal y en mixta. Al final, cada estudiante elabora individualmente "Mi receta con fracciones" usando al menos 5 fracciones con nombres de ingredientes bolivianos. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fracciones? ¿Qué tipo de fracción me confunde más: propia, impropia o mixta? ¿Para qué usan las fracciones los cocineros, los constructores o los médicos? ¿Cómo saber si dos fracciones son equivalentes sin calcular? ¿Qué conexión hay entre las fracciones y los números decimales que aprendí antes? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora las fracciones como herramienta de reparto justo y colabora con equidad en los puestos del mercado, asumiendo con responsabilidad los roles de cada actividad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el concepto de fracción (parte de un todo y como cociente), diferencia los tipos (propia, impropia, mixta), explica la equivalencia y simplificación, y conoce la operación de suma y resta con igual denominador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Representa, clasifica, compara y opera fracciones (suma y resta con igual denominador) en situaciones de reparto y mercado boliviano, y convierte fracciones a su equivalente decimal y mixto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mercado de las fracciones',
    'Cinco puestos rotatorios de mercado boliviano para clasificar, comparar, operar y convertir fracciones; receta con ingredientes en fracciones.',
    'ludica', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Somos células"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=1 AND titulo='La célula: unidad fundamental de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Si hay microscopio disponible en la escuela o comunidad, observamos una muestra de cebolla o de la mucosa bucal (raspado del interior de la mejilla con hisopo). Si no hay microscopio, usamos imágenes ampliadas en carteles o proyectadas. Hacemos la pregunta: ¿qué es lo más pequeño que vemos en un ser vivo? ¿De qué están hechos los seres vivos? Exploramos objetos vivos e inertes: ¿una piedra tiene células? ¿una hoja? ¿una bacteria? ¿un hueso seco? Registramos hipótesis en el cuaderno. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos la TEORÍA CELULAR: todos los seres vivos están compuestos de células (Schleiden y Schwann, 1839); la célula es la unidad básica de la vida; toda célula proviene de otra célula. TIPOS: PROCARIOTA (sin núcleo definido, sin membrana nuclear: bacterias) y EUCARIOTA (con núcleo definido: animales, plantas, hongos). CÉLULA ANIMAL vs. VEGETAL: ambas tienen membrana plasmática, citoplasma, núcleo (con ADN), mitocondrias, ribosomas. SOLO LA VEGETAL tiene: pared celular (rigidez), cloroplastos (fotosíntesis, dan color verde) y vacuola central grande. FUNCIÓN de cada parte: membrana (controla entradas y salidas), núcleo (información genética), mitocondria (produce energía ATP), ribosoma (fabrica proteínas), cloroplasto (fabrica glucosa con luz solar). NIVELES: célula → tejido → órgano → sistema → organismo. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos el "Modelo celular 3D": con materiales reciclados (bolsas plásticas, canicas, pelotas, plastilina, cajas, etc.) construimos en grupos una célula animal Y una célula vegetal en tamaño grande. Cada organelo tiene una etiqueta con su nombre y función. Presentamos el modelo al aula explicando las diferencias. Individualmente dibujamos en el cuaderno las dos células con rótulos y completamos la tabla comparativa: organelo | está en animal | está en vegetal | función. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la célula? ¿Qué me sorprendió más al conocer los organelos? ¿Por qué la célula vegetal tiene cloroplastos y la animal no? ¿Qué pasaría si las mitocondrias dejaran de funcionar? ¿Cómo se relaciona lo que aprendí sobre las células con cuidar mi alimentación y mi salud? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Desarrolla asombro científico ante la complejidad del mundo microscópico y valora la vida en sus formas más pequeñas, relacionando la salud celular con los hábitos cotidianos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Enuncia los principios de la Teoría Celular, diferencia célula procariota de eucariota, compara la célula animal y la vegetal por sus organelos exclusivos (pared, cloroplasto, vacuola) y describe la función de membrana, núcleo, mitocondria, ribosoma y cloroplasto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye un modelo 3D de célula animal y vegetal con organelos rotulados, dibuja ambas células con rótulos y completa la tabla comparativa de organelos y funciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Naturales','Primaria','material',
   'Materiales reciclados para modelo celular 3D',
   'Bolsas zip transparentes (membrana), canicas de distintos tamaños (organelos), plastilina de colores, cajas pequeñas, papel celofán verde (cloroplasto), pelotas de ping-pong (núcleo). Sin costo significativo si se usan materiales de casa.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos células',
    'Modelo 3D con materiales reciclados de célula animal y vegetal con organelos rotulados; tabla comparativa y observación (con o sin microscopio).',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Mi cuerpo en movimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=1 AND titulo='Sistemas locomotor y nervioso del cuerpo humano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Hacemos 4 actividades corporales registrando qué ocurre. (1) Levantamos el brazo lentamente mientras palamos el bíceps: ¿qué sentimos? (2) Golpeamos suavemente la rodilla con el canto de la mano (reflejo rotuliano): ¿qué pasa con la pierna? ¿lo controlamos o fue automático? (3) Cerramos los ojos y la maestra toca el hombro de un estudiante: ¿cómo reaccionó? (4) Mantenemos el equilibrio en un pie 30 segundos: ¿qué parte del cuerpo trabaja para no caer? Anotamos las observaciones y formulamos preguntas: ¿qué sistemas permiten todo esto? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los tres sistemas en equipo. SISTEMA ÓSEO: esqueleto = armazón del cuerpo (206 huesos en adulto). Huesos largos (fémur, húmero), cortos (muñeca), planos (cráneo, costillas), irregulares (vértebras). Articulaciones: fijas (cráneo), semimóviles (vértebras), móviles (rodilla, codo, hombro). SISTEMA MUSCULAR: 600 músculos aproximadamente. Voluntarios (esqueléticos, los movemos a voluntad) e involuntarios (lisos: intestinos; cardíaco: corazón). Tendón: une músculo a hueso. Contracción + relajación. Higiene postural: sentarse bien, cargar mochilas con las dos correas. SISTEMA NERVIOSO: Central (cerebro: pensamiento/memoria; cerebelo: equilibrio/coordinación; bulbo: funciones vitales/respiración+latido; médula espinal: impulsos) y Periférico (nervios). La neurona: dendritas → cuerpo → axón. El arco reflejo: estímulo → receptor → neurona sensitiva → médula → neurona motora → músculo. (Teoría)',
   '45 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos en grupos "El atlas del movimiento": un papelógrafo con silueta humana grande donde marcamos los 3 sistemas superpuestos: huesos (gris/azul) en una capa, músculos principales (rojo) en otra capa, sistema nervioso central y periférico (amarillo) en la tercera. Cada grupo documenta: 5 huesos con nombre y tipo, 5 músculos con movimiento, el recorrido del arco reflejo con flechas. Individualmente escribimos "El diario de mis sistemas": qué le pasó a mi sistema locomotor y nervioso hoy (al correr en el recreo, al escribir, al dormir). Incluimos 3 hábitos de cuidado para cada sistema. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas locomotor y nervioso? ¿Qué sistema usa más mi cuerpo cuando estudio, cuando hago deporte y cuando duermo? ¿Por qué el reflejo rotuliano fue automático? ¿Qué hábito concreto adoptaré para cuidar mis huesos, mis músculos o mi cerebro esta semana? ¿Qué me falta conocer sobre el cuerpo humano? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Adopta hábitos concretos de higiene postural, ejercicio y descanso para cuidar el sistema locomotor, y evita el consumo de sustancias que dañan el sistema nervioso reconociendo la integridad del cuerpo como bien propio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Describe los componentes del sistema óseo (tipos de huesos y articulaciones), muscular (voluntarios e involuntarios, tendón) y nervioso (SNC/SNP, neurona, arco reflejo), y explica cómo trabajan coordinadamente en el movimiento y la respuesta a estímulos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora el atlas del movimiento con los 3 sistemas superpuestos en la silueta humana, identifica 5 huesos y 5 músculos con nombre y función, y diagrama el arco reflejo con flechas desde estímulo hasta respuesta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi cuerpo en movimiento',
    'Atlas del movimiento: silueta humana con los 3 sistemas superpuestos (óseo, muscular, nervioso); arco reflejo diagramado; diario corporal con hábitos de cuidado.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "La red de la vida en Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=1 AND titulo='Ecosistemas bolivianos: cadenas tróficas y equilibrio ecológico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Presentamos el juego "¿Quién se come a quién?": cada estudiante recibe una tarjeta con el nombre de un ser vivo boliviano (pasto del altiplano, vicuña, puma, cóndor, bacteria del suelo, totora, pato del Titicaca, trucha, etc.). Sin ayuda, los estudiantes se organizan físicamente formando una cadena: "yo me como a..." Descubrimos que algunos seres son comidos por varios y que hay eslabones que conectan a muchos: ¡una red! ¿Qué pasa si sacamos un eslabón? Simulamos: si el puma desaparece, ¿qué le pasa a las vicuñas? ¿y al pasto? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los conceptos del ecosistema. ECOSISTEMA = biocenosis (seres vivos) + biotopo (factores físicos: luz, suelo, agua, temperatura). COMPONENTES tróficos: PRODUCTORES (plantas y algas: fabrican su alimento por fotosíntesis), CONSUMIDORES PRIMARIOS (herbívoros: come plantas), SECUNDARIOS (carnívoro que come herbívoro), TERCIARIOS o superdepredadores (come carnívoros), DESCOMPONEDORES (hongos y bacterias: degradan materia orgánica y devuelven nutrientes al suelo). CADENA TRÓFICA: relación lineal (pasto → vicuña → puma → descomponedor). RED TRÓFICA: múltiples cadenas interconectadas. ECOSISTEMAS DE BOLIVIA: bosque amazónico (biodiversidad mundial), altiplano-puna (vicuña, suri, flamenco, puma), Chaco seco (pecarí, armadillo, quebracho), yungas (tucán, mono, helechos). EQUILIBRIO: la extinción de un eslabón afecta toda la red (efecto cascada). Amenazas: deforestación, quemas, minería, caza furtiva. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos la "Red de la vida" de un ecosistema boliviano elegido por grupos (altiplano, Amazonia, Chaco, yungas). En un papelógrafo grande: (1) Dibujan los seres vivos del ecosistema con nombre y imagen; (2) Conectan con flechas de quién come a quién; (3) Identifican con colores los productores (verde), consumidores primarios (amarillo), secundarios (naranja), terciarios (rojo) y descomponedores (café); (4) Identifican una amenaza real y su efecto en cascada con flechas punteadas. Presentamos la red al aula y respondemos: ¿dónde habita este ecosistema en Bolivia? ¿cuál es el superdepredador? ¿qué pasa si desaparece el productor? (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ecosistemas de Bolivia? ¿Por qué se dice que la biodiversidad es una riqueza? ¿Qué pasaría si desaparecieran los descomponedores? ¿Qué acción cotidiana mía afecta o protege algún ecosistema boliviano? ¿Qué compromiso concreto asumo con la Madre Tierra esta semana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Asume compromisos concretos de protección de los ecosistemas bolivianos reconociendo que el equilibrio ecológico es responsabilidad colectiva y que afectar un eslabón daña la red de vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Define ecosistema y sus componentes (biotopo y biocenosis), diferencia productores, consumidores y descomponedores, explica la diferencia entre cadena y red trófica, y describe las amenazas y el efecto cascada en los ecosistemas bolivianos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye la red trófica de un ecosistema boliviano con seres vivos dibujados y rotulados, flechas de relaciones alimentarias, identificación de niveles por color y diagrama del efecto cascada ante una amenaza real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La red de la vida en Bolivia',
    'Juego corporal "¿quién se come a quién?" y elaboración de la red trófica de un ecosistema boliviano elegido con niveles por color y efecto cascada ante amenaza real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "El Cerro Rico no brilla para todos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='La Colonia en Bolivia: conquista, mita y resistencia indígena';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos una imagen del Cerro Rico de Potosí y preguntamos: ¿qué ven? ¿Qué saben sobre este cerro? ¿Por qué se llama "Rico"? La maestra muestra dos perspectivas: (a) "En el siglo XVI, la plata del Cerro Rico pagó las guerras de Europa durante 200 años" y (b) "Se estima que entre 4 y 8 millones de personas murieron trabajando en las minas de Potosí". ¿Qué sienten al escuchar eso? ¿A quién benefició más la plata: a los indígenas que la extrajeron o a los que se la llevaron? Conversamos con respeto sobre lo que conocen de sus propias familias y comunidades. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos el período colonial. LA CONQUISTA (1532): Francisco Pizarro captura y ejecuta al Inca Atahualpa en Cajamarca. Los españoles aprovechan las divisiones internas del Tawantinsuyu. Fundación de ciudades: La Plata (1538), Potosí (1545, al descubrirse el Cerro Rico), La Paz (1548). LA MITA MINERA: sistema de trabajo forzado obligatorio para los pueblos originarios. Cada comunidad debía enviar un séptimo de sus hombres a las minas. Condiciones terribles: frío, polvo, mercurio. La ENCOMIENDA: los españoles recibían indígenas como trabajadores forzados a cambio de "evangelizarlos". La EVANGELIZACIÓN: imposición del catolicismo; sincretismo (mezcla de creencias). RESISTENCIAS INDÍGENAS: Tupac Katari y Bartolina Sisa (La Paz, 1781): cercaron La Paz durante 6 meses con 40.000 guerreros; fueron capturados y ejecutados. Frase de Katari: "A mí solo me matarán, pero mañana volveré y seré millones". (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos el "Tribunal de la historia": grupos de 4 simulan un juicio histórico sobre la mita de Potosí. Roles: (a) Fiscal (acusa al sistema colonial por injusticia), (b) Defensor (argumenta desde la visión española/colonial de la época), (c) Testigo 1: mitayo indígena que vivió la mita, (d) Testigo 2: Bartolina Sisa. Cada rol prepara 3 argumentos. El juicio dura 10 min por grupo. El aula decide el veredicto. Individualmente redactamos en el cuaderno "La carta de Bartolina Sisa" (qué le diría ella a los estudiantes de hoy sobre justicia, resistencia e identidad). (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Colonia en Bolivia? ¿Qué sentí al conocer lo de la mita de Potosí? ¿Cómo respondieron los pueblos indígenas ante la injusticia? ¿Por qué es importante conocer esta historia? ¿Qué cosas de la época colonial todavía existen en nuestra sociedad y cuáles hemos superado? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reconoce la injusticia del sistema colonial con empatía histórica, valora la resistencia indígena (Katari, Bartolina Sisa) como antecedente de la dignidad plurinacional y reflexiona críticamente sobre las consecuencias históricas que persisten.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Describe el proceso de conquista, los sistemas de explotación colonial (mita, encomienda), la función de Potosí en la economía colonial y las principales resistencias indígenas del siglo XVIII (Katari y Bartolina Sisa).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Participa en el tribunal histórico asumiendo un rol con argumentos preparados, y redacta la carta de Bartolina Sisa a los estudiantes de hoy relacionando la historia colonial con los valores de justicia e identidad del presente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Cerro Rico no brilla para todos',
    'Tribunal histórico sobre la mita de Potosí (fiscal, defensor, testigos Katari y Bartolina) y carta de Bartolina Sisa a los estudiantes de hoy.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "El 6 de agosto que cambió todo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='La Independencia de Bolivia: causas, proceso y fundación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos el escudo de Bolivia con el año "1825" y preguntamos: ¿qué significa? ¿Qué pasó ese año? ¿Qué nombre tenía Bolivia antes? (Alto Perú). ¿Por qué se llama Bolivia? (por Simón Bolívar). Luego planteamos: "Imagina que eres un criollo en 1809 en Chuquisaca. Tus padres son españoles pero tú naciste en América. Los impuestos que pagas van a España. Los cargos importantes los tienen solo los españoles peninsulares. ¿Qué pensarías?" Discutimos qué injusticias empujarían a alguien a querer la independencia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos el proceso de independencia. CAUSAS: ideas ilustradas europeas (libertad, igualdad, soberanía popular), ejemplo de la independencia norteamericana (1776) y de la Revolución Francesa (1789), desigualdad colonial (criollos vs. peninsulares), debilitamiento español por invasión napoleónica (1808). PRIMEROS GRITOS: 25 de mayo de 1809 en Chuquisaca (primera manifestación independentista de América del Sur); 16 de julio de 1809 en La Paz (Pedro Domingo Murillo). LAS GUERRILLAS: resistencia popular durante 16 años. JUANA AZURDUY DE PADILLA: guerrillera mestiza que lideró ejércitos en los valles de Chuquisaca y Potosí; alcanzó el rango de teniente coronela del ejército patriota. BOLÍVAR Y SUCRE: Batalla de Ayacucho (9 dic. 1824, Perú) sella la independencia del continente; Sucre libera el Alto Perú. 6 DE AGOSTO DE 1825: Acta de Independencia firmada en Sucre. BOLIVIA: nombre en honor a Simón Bolívar. ANTONIO JOSÉ DE SUCRE: primer presidente. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos "La línea del tiempo de la Independencia" (de 1789 a 1825): en un papel largo marcamos: 1789 (Revolución Francesa), 1809 (Gritos de Chuquisaca y La Paz), 1815 (guerrillas de Juana Azurduy), 1824 (Ayacucho), 1825 (Independencia). Cada evento tiene: fecha, nombre, breve descripción (2-3 oraciones) y dibujo. En grupos elaboramos una "Galería de héroes y heroínas": cartel sobre un personaje (Juana Azurduy, Bartolina Sisa, Murillo, Sucre, Bolívar) con imagen, datos biográficos, frases y legado. Individualmente: responde en el cuaderno por qué el 6 de agosto es feriado nacional y qué significa para ti. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Independencia de Bolivia? ¿Cuál de los personajes me parece más importante y por qué? ¿Por qué tardaron 16 años entre el primer grito y la independencia? ¿Fue solo cosa de criollos o también de indígenas y mestizos? ¿Qué habría pasado si no hubiera habido independencia? ¿Cómo celebra mi familia o comunidad el 6 de agosto? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la diversidad de actores (criollos, mestizos, indígenas, mujeres) que participaron en la independencia boliviana y siente orgullo por la historia de lucha que dio origen a la nación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Identifica las causas de la independencia boliviana, describe los hechos clave (1809-1825) y los actores principales (Murillo, Juana Azurduy, Bolívar, Sucre), y explica el significado del 6 de agosto de 1825.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora la línea del tiempo de la independencia (1789-1825) con eventos ilustrados, y produce la galería de héroes y heroínas con datos biográficos, legado y frases de un personaje del proceso independentista.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El 6 de agosto que cambió todo',
    'Línea del tiempo 1789-1825 con eventos ilustrados y galería de héroes/heroínas de la independencia (Azurduy, Katari, Sucre, Bolívar).',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Somos el Estado Plurinacional"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='El Estado Plurinacional de Bolivia: Constitución 2009 y organización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Llevamos al aula (o dibujamos en la pizarra) la portada de la Constitución Política del Estado de Bolivia (2009). Preguntamos: ¿alguien ha escuchado hablar de la Constitución? ¿Para qué sirve? ¿Qué diferencia hay entre Bolivia antes de 2009 y después? Leemos juntos el Artículo 1: "Bolivia se constituye en un Estado Unitario Social de Derecho Plurinacional Comunitario, libre, independiente, soberano, democrático, intercultural, descentralizado y con autonomías." ¿Cuántas palabras importantes hay? Identificamos cada una y preguntamos qué significa. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos el Estado Plurinacional. ¿QUÉ ES?: Estado que reconoce la existencia de múltiples naciones y pueblos dentro de su territorio. Bolivia reconoce 36 naciones y pueblos indígena originario campesinos (CPE Art. 30). LA CONSTITUCIÓN 2009: proceso constituyente 2006-2007 con participación popular; Asamblea Constituyente electa; aprobada en referéndum enero 2009. LOS CUATRO ÓRGANOS DEL ESTADO: (1) EJECUTIVO: Presidente, Vicepresidente y Ministros — ejecutan las leyes; (2) LEGISLATIVO: Asamblea Legislativa Plurinacional (Senadores y Diputados) — crean las leyes; (3) JUDICIAL: Tribunal Supremo, Tribunal Agroambiental, Tribunal Constitucional — interpretan y aplican las leyes; (4) ELECTORAL: TSE — organiza y garantiza los procesos electorales. LAS AUTONOMÍAS: departamental (gobernación), regional, municipal (alcaldía) e indígena originario campesina. DEMOCRACIA INTERCULTURAL: representativa (votar), directa y participativa (referéndum, iniciativa popular) y comunitaria (usos y costumbres). (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos "La Constitución del aula": adaptamos los elementos del Estado Plurinacional a nuestra aula. Paso 1 (grupal): cada grupo diseña una "sección" de la Constitución del aula: (a) Quiénes somos (diversidad), (b) Nuestros derechos (como estudiantes), (c) Nuestros deberes, (d) Nuestra organización (los 4 órganos: Directiva de curso = Legislativo, Maestro = Ejecutivo, Consejo de Mediación = Judicial, Comité Electoral = Electoral). Paso 2 (individual): elaboramos el "Organigrama del Estado boliviano" con los 4 órganos, sus nombres y funciones en dibujo. Firmamos simbólicamente nuestra Constitución del aula. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Estado Plurinacional y la Constitución de 2009? ¿Por qué Bolivia se llama "Plurinacional"? ¿Cuál de los cuatro órganos me parece más importante y por qué? ¿Cómo puedo participar en la democracia ahora que soy estudiante? ¿Qué derecho de la CPE quiero conocer mejor? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reconoce el Estado Plurinacional como conquista histórica de los pueblos bolivianos, valora la diversidad cultural como riqueza y asume deberes y derechos ciudadanos con responsabilidad desde la escuela.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Explica el concepto de Estado Plurinacional, describe los cuatro órganos del Estado boliviano (Ejecutivo, Legislativo, Judicial, Electoral) con sus funciones, y distingue los tipos de autonomía (departamental, municipal, indígena) y de democracia (representativa, directa, comunitaria).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora la Constitución del aula aplicando la estructura del Estado Plurinacional, produce el organigrama de los 4 órganos del Estado con nombres y funciones, y relaciona la organización estatal con la organización de la vida escolar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos el Estado Plurinacional',
    'Constitución del aula con los 4 órganos del Estado adaptados a la vida escolar; organigrama del Estado Plurinacional con funciones.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ════════════════════════════════════════════════════════════════════
-- FIN ITERACIÓN 2e — Primaria · 5° Grado · Trimestre 1
-- Resumen:
--   8  objetivos de aprendizaje (2 variantes × 4 áreas)
--  12  contenidos (3 × 4 áreas)
--  12  secuencias didácticas completas
--  48  momentos formativos (4 por secuencia)
--  ~36 criterios de evaluación SER/SABER/HACER
--   3  recursos didácticos específicos
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-2f-primaria-6grado-trim1.sql ───────────

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2f — Primaria · 6° Grado · Trimestre 1 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 5°: texto literario/informe/exposición oral ·
-- fracciones ampliadas/porcentaje/geometría · reproducción/mezclas
-- y reacciones/cambio climático · Bolivia en Sudamérica/DDHH/democracia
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
('Primaria','Comunicación y Lenguajes','6°',1,1,
 'Lee, analiza y disfruta textos literarios bolivianos (cuentos, poemas, fragmentos de novela) identificando recursos estilísticos y voces narrativas, produce informes y monografías escolares con estructura académica básica, y se expresa oralmente en presentaciones formales con claridad, dicción y seguridad, fortaleciendo la identidad cultural y la comunicación académica como herramientas de participación ciudadana.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en lectura literaria, escritura académica y exposición oral. Verbo: Lee, produce y se expresa.'),
('Primaria','Comunicación y Lenguajes','6°',1,1,
 'Comprende y valora la literatura boliviana como expresión del pensamiento y la identidad pluricultural, aplica las convenciones del texto académico (informe, cita, parafraseo, referencias) y expone sus ideas con argumentos organizados ante un público, desarrollando la autonomía comunicativa necesaria para el nivel secundario.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en valoración literaria, producción académica y autonomía comunicativa. Verbo: Comprende y aplica.'),

-- MATEMÁTICA
('Primaria','Matemática','6°',1,1,
 'Opera con fracciones y números decimales en las cuatro operaciones, calcula porcentajes y resuelve problemas de proporcionalidad directa e inversa, y aplica los conceptos de geometría plana (ángulos, polígonos, perímetro y área) en situaciones reales de construcción, diseño y economía del entorno boliviano, desarrollando el razonamiento geométrico y proporcional.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en fracciones avanzadas, porcentaje y geometría. Verbo: Opera, calcula y aplica.'),
('Primaria','Matemática','6°',1,1,
 'Aplica las cuatro operaciones con fracciones y decimales, usa el porcentaje y la regla de tres como herramientas de análisis económico y social en Bolivia, y resuelve problemas de geometría plana calculando perímetros y áreas de figuras compuestas del entorno cotidiano, fortaleciendo el pensamiento espacial y cuantitativo.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en proporcionalidad, análisis económico y pensamiento espacial. Verbo: Aplica y usa.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',1,1,
 'Comprende los mecanismos de reproducción sexual y asexual de los seres vivos relacionándolos con la continuidad de la vida, distingue los cambios físicos de los químicos en la materia, y analiza el impacto del cambio climático en los ecosistemas bolivianos para desarrollar una conciencia científica y ambiental comprometida con el cuidado de la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en reproducción, transformaciones de la materia y cambio climático. Verbo: Comprende, distingue y analiza.'),
('Primaria','Ciencias Naturales','6°',1,1,
 'Investiga la reproducción de los seres vivos valorando la diversidad de estrategias de perpetuación de la vida, experimenta con mezclas y reacciones químicas del entorno cotidiano, y propone acciones concretas de mitigación del cambio climático en su comunidad a partir del conocimiento científico y los saberes ancestrales bolivianos.',
 2, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en diversidad reproductiva, experimentación y propuesta de acción climática. Verbo: Investiga y propone.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',1,1,
 'Sitúa a Bolivia en el contexto sudamericano reconociendo sus fronteras, relaciones regionales e integración latinoamericana, comprende y ejerce los Derechos Humanos y los derechos de la niñez en la vida cotidiana, y participa en la vida democrática escolar y comunitaria con responsabilidad, solidaridad y conciencia ciudadana.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en integración regional, DDHH y ciudadanía activa. Verbo: Sitúa, comprende y participa.'),
('Primaria','Ciencias Sociales','6°',1,1,
 'Analiza la posición geopolítica de Bolivia en América del Sur y sus vínculos de integración, investiga los Derechos Humanos y los mecanismos de protección de la niñez desde la CPE y la Convención Internacional, y ejerce la ciudadanía democrática participando activamente en las decisiones de la escuela y la comunidad.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en geopolítica, investigación de derechos y ciudadanía participativa. Verbo: Analiza, investiga y ejerce.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','6°',1,
 'El texto literario: cuento, poema y recursos estilísticos',
 'El cuento literario: diferencia con el cuento popular. Elementos narrativos: narrador (1ª/3ª persona, omnisciente, testigo), personajes (protagonista, antagonista, secundarios), espacio (físico, psicológico), tiempo (cronológico, analepsis/prolepsis), trama (nudo-conflicto). Recursos estilísticos: metáfora (A es B), comparación o símil (A es como B), hipérbole (exageración), personificación (dar cualidades humanas a objetos), aliteración (repetición de sonidos). La poesía boliviana: verso, estrofa, rima (consonante/asonante), ritmo, poemas de Yolanda Bedregal, Oscar Alfaro, Pedro Shimose (referentes). Lectura comprensiva de textos literarios bolivianos con análisis de recursos.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','6°',1,
 'El informe escolar: estructura, fuentes y referencias básicas',
 'El informe como texto académico: presentar resultados de una investigación o actividad. Estructura: PORTADA (título, autor, fecha, institución), INTRODUCCIÓN (tema, objetivos, metodología), DESARROLLO (hallazgos organizados por subtemas con datos y evidencias), CONCLUSIONES (síntesis y respuesta a objetivos), REFERENCIAS (lista de fuentes consultadas). Fuentes de información: libros (autor, título, año, editorial), páginas web (URL, fecha de consulta). El PARAFRASEO: explicar con palabras propias sin copiar. La CITA TEXTUAL (entre comillas, indicando autor). Diferencia entre copia y plagio vs. uso ético de fuentes. Organización del cuaderno de investigación.',
 2, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','6°',1,
 'La exposición oral: organización, dicción y recursos visuales',
 'La exposición oral formal: diferencia con la conversación cotidiana. Estructura: INTRODUCCIÓN (tema + gancho: pregunta, dato sorprendente, anécdota), DESARROLLO (3-5 puntos organizados con conectores), CONCLUSIÓN (síntesis + llamada a la acción o reflexión). La dicción: pronunciación clara, velocidad adecuada, volumen, pausas. El lenguaje no verbal: postura, contacto visual, gestos. Recursos visuales de apoyo: papelógrafo, ficha-guía, póster, esquema en la pizarra. Manejo de la ansiedad ante el público: respiración, práctica previa. La escucha activa del público: preguntas y respuestas. Evaluación entre pares con rúbrica oral sencilla.',
 4, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','6°',1,
 'Operaciones con fracciones y decimales: las cuatro operaciones',
 'FRACCIONES: suma y resta con distinto denominador (MCM para igualar). Multiplicación de fracciones: numerador × numerador / denominador × denominador. División de fracciones: multiplicar por el recíproco (invertir y multiplicar). Simplificación previa. Problemas con fracciones en contextos de reparto, recetas y producción. DECIMALES: suma, resta, multiplicación (contar decimales en el resultado) y división de decimales (desplazar la coma). Conversión: fracción → decimal (dividir), decimal → fracción (posición del último decimal). Operaciones mixtas: fracción + decimal (convertir primero). Resolución de problemas de múltiples pasos con fracciones y decimales.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',1,
 'El porcentaje y la proporcionalidad directa e inversa',
 'El porcentaje como "tantos por ciento": a% = a/100. Calcular el % de una cantidad: 25% de 80 = (25/100)×80 = 20. Calcular qué % representa una parte: (parte/total)×100. Calcular el total si se conoce el %: total = parte ÷ (a/100). Aplicaciones: descuentos, IVA, notas escolares, estadísticas. PROPORCIONALIDAD DIRECTA: si A sube, B sube en la misma razón (velocidad-tiempo a distancia fija). Tabla de proporcionalidad y regla de tres directa: A₁/B₁ = A₂/B₂. PROPORCIONALIDAD INVERSA: si A sube, B baja (más obreros, menos tiempo). Regla de tres inversa. Contextos bolivianos: precios de mercado, producción agrícola, estadísticas de salud y educación.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',1,
 'Geometría plana: ángulos, polígonos, perímetro y área',
 'ÁNGULOS: clasificación (agudo <90°, recto =90°, obtuso 90°-180°, llano =180°, completo =360°). Ángulos complementarios (suman 90°) y suplementarios (suman 180°). TRIÁNGULOS: clasificación por ángulos (acutángulo, rectángulo, obtusángulo) y por lados (equilátero, isósceles, escaleno). La suma de ángulos interiores = 180°. CUADRILÁTEROS: cuadrado, rectángulo, paralelogramo, trapecio, rombo. PERÍMETRO: suma de todos los lados. Fórmulas: cuadrado = 4l; rectángulo = 2(l+a). ÁREA: cuadrado = l²; rectángulo = l×a; triángulo = (b×h)/2. Aplicaciones reales: calcular el área del aula, el patio, una parcela agrícola. Figuras compuestas (dividir en figuras simples).',
 4, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',1,
 'Reproducción de los seres vivos: sexual, asexual y ciclos de vida',
 'REPRODUCCIÓN ASEXUAL (un solo progenitor, sin gametos): gemación (levaduras, hidra), fragmentación (planarias, estrellas de mar), esporulación (hongos, helechos), propagación vegetativa (esquejes, estolones, tubérculos, bulbos). REPRODUCCIÓN SEXUAL (dos progenitores, unión de gametos): externa (peces, anfibios: huevos fertilizados fuera) e interna (reptiles, aves, mamíferos: fertilización dentro). OVÍPAROS (desarrollo en huevo externo), VIVÍPAROS (desarrollo dentro de la madre), OVOVIVÍPAROS (huevo dentro de la madre). En las plantas con flor: polinización (viento, insectos) → fecundación → formación del fruto y semilla → germinación. PUBERTAD Y ADOLESCENCIA: cambios físicos, emocionales y sociales; el cuerpo como proceso de vida digno de cuidado y respeto.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','6°',1,
 'Transformaciones de la materia: mezclas, soluciones y reacciones químicas',
 'Repaso CAMBIOS FÍSICOS: sin cambio en la composición (fundir, romper, disolver). CAMBIOS QUÍMICOS o REACCIONES QUÍMICAS: se forman nuevas sustancias con propiedades diferentes. Indicadores de reacción: cambio de color, producción de gas, precipitado, calor o luz, olor nuevo. REACCIONES COTIDIANAS: combustión (madera + O₂ → CO₂ + H₂O + calor), oxidación (hierro + O₂ → óxido de hierro), fermentación (azúcar → alcohol + CO₂ por acción de levaduras), neutralización (ácido + base → sal + agua). ÁCIDOS Y BASES: indicadores naturales (jugo de remolacha: rojo en ácido, verde en base). MEZCLAS: homogéneas (soluciones: sal en agua) y heterogéneas (arena en agua). Métodos de separación ampliados: destilación, cristalización, cromatografía (tiza y agua). SUSTANCIAS PURAS: elementos (O, H, Fe) y compuestos (H₂O, CO₂, NaCl).',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','6°',1,
 'Bolivia y el cambio climático: evidencias, impactos y acción local',
 'EL CAMBIO CLIMÁTICO: calentamiento global por acumulación de gases de efecto invernadero (CO₂, CH₄, N₂O, vapor de agua) en la atmósfera. El efecto invernadero natural vs. efecto invernadero potenciado. CAUSAS humanas: quema de combustibles fósiles, deforestación, ganadería industrial, industria. EVIDENCIAS EN BOLIVIA: retroceso de glaciares del Illimani y Chearoco (30-40% desde 1980), desecación del lago Poopó (2015), sequías más largas en el Chaco, inundaciones en el oriente, pérdida de biodiversidad. IMPACTOS: seguridad alimentaria, agua potable, salud, desplazamiento de comunidades. DESARROLLO SOSTENIBLE (Brundtland, 1987): satisfacer las necesidades presentes sin comprometer las futuras. LOS 17 ODS (Agenda 2030). Acciones locales: reforestación, eficiencia energética, reciclaje, VIVIR BIEN (Suma Qamaña) como alternativa filosófica andina al desarrollo extractivista.',
 4, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',1,
 'Bolivia en América del Sur: fronteras, vecinos e integración regional',
 'GEOGRAFÍA POLÍTICA DE BOLIVIA: país sin litoral, corazón de Sudamérica. Fronteras: 6 países limítrofes (Perú al NO, Chile al SO, Argentina al S, Paraguay al SE, Brasil al E y N, con el Beni). Extensión: 1.098.581 km², 11° país más grande del mundo. DEMANDA MARÍTIMA: Bolivia perdió su litoral en la Guerra del Pacífico (1879-1884) con Chile. Frase de Simón Bolívar: "El día que Bolivia tenga mar...". Negociaciones históricas y fallo CIJ 2018. ORGANISMOS DE INTEGRACIÓN: CELAC (Comunidad de Estados Latinoamericanos y Caribeños), UNASUR (Unión de Naciones Suramericanas), CAN (Comunidad Andina: Bolivia, Colombia, Ecuador, Perú), MERCOSUR (Bolivia es Estado asociado), ALBA (Alianza Bolivariana). Ventajas de la integración: comercio, turismo, solidaridad, seguridad. FRONTERAS VIVAS: comunidades indígenas transfronterizas que comparten idioma, cultura y cosmovisión.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','6°',1,
 'Los Derechos Humanos y los derechos de la niñez',
 'LOS DERECHOS HUMANOS: declarados en 1948 (DUDH). Características: universales (para todos), inalienables (no se pueden quitar), indivisibles (todos son igualmente importantes), interdependientes. Generaciones: 1ª (civiles y políticos: vida, libertad, expresión), 2ª (económicos, sociales y culturales: educación, salud, trabajo), 3ª (colectivos y de solidaridad: medio ambiente, paz, desarrollo). LA CONVENCIÓN SOBRE LOS DERECHOS DEL NIÑO (CDN, ONU 1989): Bolivia la ratificó. Derechos fundamentales de la niñez: a la vida y a un nombre, a la identidad (registro de nacimiento), a la educación, a la salud, a la familia, a no ser discriminado, a la participación, a la protección contra el trabajo infantil y la violencia. En la CPE 2009: Arts. 58-61 sobre derechos de la niñez. Instituciones de protección: SEDEGES, Defensorías de la Niñez y Adolescencia, UNICEF.',
 2, 4, 'Educación comunitaria', ''),
('Primaria','Ciencias Sociales','6°',1,
 'Ciudadanía y participación democrática en Bolivia',
 'LA DEMOCRACIA: sistema de gobierno en el que el poder reside en el pueblo. Tipos según la CPE boliviana: REPRESENTATIVA (ciudadanos eligen a sus representantes: presidente, asamblea, concejales), DIRECTA Y PARTICIPATIVA (referéndum, iniciativa legislativa ciudadana, revocatoria de mandato, asamblea, cabildo), COMUNITARIA (autoridades elegidas según usos y costumbres de los pueblos indígena originario campesinos). EL SUFRAGIO en Bolivia: universal, obligatorio, secreto desde los 18 años. ORGANISMOS ELECTORALES: TSE (Tribunal Supremo Electoral) y TEDs departamentales. LA DEMOCRACIA EN LA ESCUELA: directiva de curso, consejo de estudiantes, asambleas escolares. CIUDADANÍA PLENA: derechos (votar, expresarse, asociarse, petición) y deberes (respetar la ley, pagar impuestos, participar). Participación juvenil: organizaciones estudiantiles, voluntariado, activismo ambiental.',
 4, 4, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El taller literario boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='El texto literario: cuento, poema y recursos estilísticos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Leemos en voz alta un poema boliviano corto (sugerido: "A mis alpargatas" de Yolanda Bedregal, o un poema de Oscar Alfaro sobre los niños). Luego leemos el primer párrafo de un cuento boliviano contemporáneo. Pedimos que cada estudiante subraye tres palabras o frases que "les hayan llegado" o que les parecieron especiales. Compartimos en ronda: ¿cuál eligieron? ¿Por qué esa y no otra? ¿El autor usó comparaciones, exageraciones, imágenes? Las anotamos en la pizarra sin ponerles nombre todavía. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los RECURSOS ESTILÍSTICOS que encontramos: METÁFORA (A es B sin "como": "tus ojos son dos soles"), COMPARACIÓN/SÍMIL (A es como B: "la luna, como una moneda de plata"), HIPÉRBOLE (exageración que no pretende ser literal: "te lo he dicho un millón de veces"), PERSONIFICACIÓN (dar características humanas a animales u objetos: "el viento susurró su secreto"), ALITERACIÓN (repetición de sonidos: "tres tristes tigres"). Analizamos el NARRADOR en el cuento: 1ª persona (yo cuento mi historia), 3ª persona omnisciente (sabe todo de todos), testigo (observa pero no sabe todo). En el poema: verso (cada línea), estrofa (conjunto de versos), rima (consonante: mismos sonidos desde la última vocal; asonante: solo las vocales). (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'El "Taller literario boliviano" en 3 etapas. (1) ANÁLISIS: en parejas, analizan el cuento leído: identifican narrador, personajes, espacio, conflicto y 3 recursos estilísticos con cita textual y nombre del recurso. (2) CREACIÓN DE POEMA: individualmente escriben un poema de al menos 3 estrofas de 4 versos sobre un tema boliviano (la Pachamama, el lago Titicaca, el Carnaval de Oruro, el Illimani) usando obligatoriamente: 1 metáfora, 1 comparación y 1 personificación. (3) RECITAL: cada estudiante lee su poema al aula con expresividad. Los compañeros identifican los recursos usados. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura y los recursos estilísticos? ¿Cuál recurso me pareció más poderoso al leer y por qué? ¿Qué fue lo más difícil de crear mi poema: la idea, la rima o los recursos? ¿Qué autor boliviano me gustaría leer completo? ¿Cómo cambia la literatura cuando está escrita en aymara o quechua en lugar de español? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como expresión artística de la identidad cultural plurinacional y participa en el recital con respeto y apreciación hacia las creaciones propias y ajenas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Identifica y define los recursos estilísticos (metáfora, comparación, hipérbole, personificación, aliteración), diferencia los tipos de narrador y conoce los elementos formales del poema (verso, estrofa, rima consonante y asonante).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Analiza el cuento boliviano identificando narrador, personajes, conflicto y 3 recursos estilísticos con cita, y crea un poema de tema boliviano (3 estrofas) que incluye obligatoriamente metáfora, comparación y personificación; lo lee en el recital.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller literario boliviano',
    'Análisis de cuento boliviano con narrador y recursos estilísticos; creación de poema de tema boliviano con metáfora, comparación y personificación; recital en el aula.',
    'cultural', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Mi primer informe de investigación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='El informe escolar: estructura, fuentes y referencias básicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra dos textos que dicen lo mismo: (A) un párrafo copiado literalmente de internet sobre el lago Titicaca, y (B) el mismo contenido parafraseado por un estudiante, con las fuentes citadas. Leemos ambos. ¿Cuál está hecho con mayor honestidad intelectual? ¿Cuál demuestra que el estudiante realmente entendió? Conversamos sobre el plagio: ¿qué es? ¿por qué es un problema en la escuela y en la vida profesional? Luego analizamos la portada de un informe escolar real: ¿qué datos tiene? ¿qué secciones tiene el informe? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura del INFORME ESCOLAR. PORTADA: nombre del estudiante, título, nombre de la institución, materia, fecha. INTRODUCCIÓN: ¿sobre qué es? ¿por qué lo investigo? ¿qué quiero responder? DESARROLLO: los hallazgos organizados por subtemas con datos y evidencias. CONCLUSIONES: ¿qué aprendí? ¿pude responder mi pregunta inicial? REFERENCIAS: lista de fuentes en orden alfabético (para libros: Apellido, Nombre. Año. Título. Editorial; para web: Título. [Fecha de consulta]. URL). El PARAFRASEO: leer → cerrar el libro → escribir con mis palabras → comparar para no distorsionar el significado. La CITA TEXTUAL: copiar exactamente entre comillas con "según (Autor, Año)". (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Producimos "Mi primer informe de investigación" sobre un tema de cualquiera de las materias del trimestre (el lago Titicaca, las fracciones en la vida real, el cambio climático en Bolivia, los derechos de la niñez). Proceso: (1) Elegir el tema y formular 3 preguntas que quiero responder; (2) Buscar información en al menos 2 fuentes distintas (libro de texto, enciclopedia escolar u otra fuente indicada por la maestra); (3) Tomar notas en el cuaderno de investigación (parafraseo + citas textuales marcadas con ""); (4) Redactar el informe completo con las 5 secciones; (5) Elaborar la lista de referencias. En parejas revisamos: ¿tiene todas las secciones? ¿hay parafraseo y citas? ¿las referencias están completas? (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el informe escolar? ¿Qué diferencia hay entre copiar y parafrasear? ¿Por qué es importante citar las fuentes? ¿Qué fue lo más difícil de mi informe: encontrar información, organizar las ideas o escribir las referencias? ¿Para qué me servirá saber hacer informes cuando llegue a la secundaria y a la universidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Reconoce el plagio como una práctica deshonesta y asume el compromiso de producir textos académicos propios, citando las fuentes con honestidad intelectual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce la estructura del informe escolar (portada, introducción, desarrollo, conclusiones, referencias), comprende la diferencia entre copia y parafraseo, y sabe cómo elaborar una referencia básica para libro y para sitio web.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Produce el informe escolar completo con las 5 secciones, usa al menos 2 fuentes con parafraseo y una cita textual marcada, y elabora la lista de referencias en formato básico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi primer informe de investigación',
    'Informe escolar completo sobre tema elegido del trimestre: portada, introducción, desarrollo con parafraseo y citas, conclusiones y referencias en formato básico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Experto por un día"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='La exposición oral: organización, dicción y recursos visuales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Dos voluntarios exponen el mismo tema de 2 maneras contrarias: el primero lee en voz monótona sin levantar la vista, con el papel pegado a la nariz; el segundo usa un póster, establece contacto visual, varía el tono y hace una pregunta al inicio. El aula evalúa: ¿cuál fue más efectivo? ¿por qué? ¿qué hizo de diferente? Listamos en la pizarra lo que hace BUENA a una exposición oral. Luego cada estudiante intenta presentarse en 30 segundos con una "Mini-presentación espontánea": nombre, de dónde es y algo que le apasiona. Compartimos las sensaciones: ¿nervios, entusiasmo? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los pilares de la exposición oral. ESTRUCTURA: Introducción con GANCHO (pregunta retórica, dato sorprendente, anécdota: "¿Sabían que Bolivia tiene más de 3.000 especies de mariposas?") → Desarrollo con 3-5 puntos organizados y conectores ("primero… además… sin embargo… finalmente…") → Conclusión con síntesis y reflexión o llamada a la acción. LA DICCIÓN: pronunciar con claridad, velocidad media (no demasiado rápido), volumen adecuado para el aula, pausas para enfatizar. LENGUAJE NO VERBAL: postura erguida, contacto visual rotando por el público (no fijar en un punto), gestos naturales. RECURSOS VISUALES: póster o papelógrafo (letra grande, dibujos, pocos puntos), ficha-guía de apoyo (no leer de ella, solo guiarse). MANEJO DE LA ANSIEDAD: respiración previa, practicar en voz alta, mirar a personas amigables al inicio. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   '"Experto por un día": cada estudiante elige el tema del que se siente más seguro de lo aprendido en el trimestre (célula, fracciones, la Colonia, el Estado Plurinacional, etc.) y prepara una exposición oral de 3-5 minutos. Proceso: (1) Organizar el contenido en la estructura (gancho + 3 puntos + conclusión); (2) Elaborar UNO de estos recursos visuales: póster en hoja grande o esquema en la pizarra; (3) Ensayo en voz alta (2 min en parejas, el compañero da feedback); (4) Exposición formal ante la clase; (5) Ronda de preguntas (1-2 del público). Los compañeros evalúan con rúbrica sencilla: estructura (3 pts), dicción (2 pts), recursos visuales (2 pts), contacto visual (2 pts), respuesta a preguntas (1 pt). (Producción)',
   '100 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la exposición oral? ¿Qué fue lo más difícil: la estructura, el recurso visual o los nervios? ¿Qué feedback de mis compañeros voy a aplicar? ¿En qué situaciones de la vida real necesitaré exponer en público: en la secundaria, en el trabajo, en la comunidad? ¿Qué habilidad de comunicación oral quiero seguir desarrollando? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Asume la exposición oral con responsabilidad y valentía, escucha activamente las presentaciones de los compañeros y ofrece retroalimentación respetuosa y constructiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce la estructura de la exposición oral (gancho, desarrollo con conectores, conclusión), los elementos de la dicción (pronunciación, velocidad, volumen, pausas) y el lenguaje no verbal (postura, contacto visual, gestos).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Prepara y expone oralmente un tema del trimestre (3-5 min) con estructura, gancho, recurso visual propio, contacto visual rotativo y responde preguntas del público; evalúa a sus compañeros con rúbrica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Experto por un día',
    'Exposición oral formal (3-5 min) de un tema del trimestre con gancho, recurso visual y ronda de preguntas; evaluación con rúbrica entre pares.',
    'productiva', 8, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Las cuatro del taller de fracciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='Operaciones con fracciones y decimales: las cuatro operaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos la situación: "La maestra compró 3/4 de kg de queso. Usó 1/3 de kg para la ensalada. ¿Cuánto queso le queda?" Cada grupo intenta resolverlo con un método distinto: dibujos de barras, convertir a decimales, operar con fracciones. Compartimos métodos y comparamos resultados. ¿Funcionan todos? ¿Cuál es más preciso? También: una receta pide 2/3 de taza de azúcar, pero queremos hacer el doble. ¿Cuánto azúcar necesitamos? ¿Y si queremos hacer la mitad? Exploramos la multiplicación y división de fracciones de forma intuitiva. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Formalizamos las cuatro operaciones con fracciones. SUMA/RESTA con distinto denominador: hallar el MCM de los denominadores → convertir cada fracción → operar los numeradores. Ej: 1/3 + 1/4 → MCM(3,4)=12 → 4/12 + 3/12 = 7/12. MULTIPLICACIÓN: a/b × c/d = (a×c)/(b×d), simplificar antes si posible. Ej: 2/3 × 3/4 = 6/12 = 1/2. DIVISIÓN: multiplicar por el recíproco: a/b ÷ c/d = a/b × d/c. Ej: 2/3 ÷ 4/5 = 2/3 × 5/4 = 10/12 = 5/6. Con DECIMALES: suma/resta (alinear la coma), multiplicación (operar sin coma, contar decimales al final), división (mover coma). Conversión fracción↔decimal. Resolución de problemas mixtos. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos en grupos el "Recetario matemático boliviano": cada grupo elige un plato típico (fricasé, salteña, sopa de maní, api con pastel) y escala la receta para distintas cantidades de personas usando las 4 operaciones con fracciones. Presente la receta original con fracciones, escala para el doble (multiplicación), para la mitad (división) y para 3/4 (combinación). Individualmente resolvemos en el cuaderno: 4 sumas/restas con distinto denominador, 4 multiplicaciones, 4 divisiones y 4 problemas con decimales. Verificamos con la fracción equivalente decimal. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las cuatro operaciones con fracciones y decimales? ¿Cuál operación con fracciones me resultó más difícil y cuál más fácil? ¿Para qué usan las fracciones y los decimales los cocineros, los médicos y los constructores en Bolivia? ¿Cuál es el truco que más me ayudó a no confundirme? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con precisión y comparte las estrategias de resolución con el grupo, reconociendo que los errores en el proceso de calcular son parte del aprendizaje matemático.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende los algoritmos de suma/resta con MCM, multiplicación (numerador por numerador) y división (por el recíproco) de fracciones, y las reglas de operación con decimales (alinear coma en suma, contar decimales en multiplicación).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve sumas, restas, multiplicaciones y divisiones con fracciones de distinto denominador y con decimales en contextos de recetas y economía boliviana, convirtiendo entre fracción y decimal para verificar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las cuatro del taller de fracciones',
    'Recetario matemático boliviano: escalar recetas típicas usando las 4 operaciones con fracciones; tabla de verificación fracción-decimal.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "El economista del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='El porcentaje y la proporcionalidad directa e inversa';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos al aula etiquetas de productos con descuentos: "30% de descuento", "IVA incluido 13%", "2 por el precio de 1 (50% de descuento)". Preguntamos: ¿cuánto pagas realmente? ¿cuánto ahorras? Cada grupo intenta calcular con el método que conoce. Comparamos resultados. ¿Alguien usó multiplicación? ¿Alguien dividió entre 100? Presentamos también este caso: "Si 2 obreros hacen un muro en 6 días, ¿cuántos días tardan 3 obreros?" vs. "Si 2 kg de quinua cuestan 30 Bs, ¿cuánto cuestan 5 kg?" ¿En qué se diferencian? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos el PORCENTAJE: a% = a/100 = a·0,01. CALCULAR EL % DE UN TOTAL: 30% de 120 = 120 × 30/100 = 36. CALCULAR QUÉ % ES UNA PARTE: (parte ÷ total) × 100. CALCULAR EL TOTAL desde el %: total = parte ÷ (a/100). DESCUENTO: precio final = precio original × (1 - a/100). IVA: precio con IVA = precio sin IVA × 1,13. PROPORCIONALIDAD DIRECTA: cuando A sube, B sube en la misma razón (precio-cantidad). REGLA DE TRES DIRECTA: A₁/B₁ = A₂/B₂ → B₂ = B₁ × A₂ ÷ A₁. TABLA DE PROPORCIONALIDAD: construirla y graficarla. PROPORCIONALIDAD INVERSA: cuando A sube, B baja (más obreros, menos días). REGLA DE TRES INVERSA: A₁ × B₁ = A₂ × B₂ → B₂ = A₁ × B₁ ÷ A₂. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Simulamos "El economista del aula": cada grupo recibe un "caso económico boliviano": (a) el mercado: calcular precios con IVA, descuentos y propina; (b) la chacra: cuánto producto si siembro más terreno (proporcional directa); (c) la construcción: cuántos días si cambio el número de trabajadores (proporcional inversa); (d) la cooperativa: calcular % de ganancia y distribución. Resuelven con tablas de proporcionalidad y regla de tres documentadas. Individualmente en el cuaderno: 5 cálculos de porcentaje, 4 reglas de tres directas y 3 inversas con su verificación. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el porcentaje y la proporcionalidad? ¿Cuándo es directa y cuándo es inversa? ¿Por qué es importante entender los porcentajes para comprar, vender y organizarse económicamente? ¿Qué truco uso para no confundir proporcionalidad directa e inversa? ¿Dónde veo el porcentaje en mi vida cotidiana esta semana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora el dominio del porcentaje y la proporcionalidad como herramientas de autonomía económica ciudadana y participa con honestidad en la simulación de situaciones de mercado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el porcentaje como fracción de 100 y sus tres tipos de cálculo (% de total, % que representa una parte, total desde el %), distingue proporcionalidad directa e inversa y conoce la regla de tres para cada caso.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Calcula descuentos, IVA y porcentajes de ganancia/pérdida; resuelve reglas de tres directas e inversas en contextos de mercado, producción agrícola y construcción boliviana, con tabla de proporcionalidad documentada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','material',
   'Etiquetas y carteles de precios con porcentajes',
   'Colección de etiquetas impresas de productos bolivianos con precios, descuentos y porcentajes de IVA para practicar cálculo de porcentaje en contexto real de mercado. Se pueden imprimir o recortar de folletos.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El economista del aula',
    'Casos económicos bolivianos (mercado, chacra, construcción, cooperativa) para aplicar porcentaje, regla de tres directa e inversa con tablas de proporcionalidad documentadas.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Arquitectos del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='Geometría plana: ángulos, polígonos, perímetro y área';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Salimos al patio de la escuela. En grupos, medimos con cuerda y regla: el largo y el ancho del patio, el largo de la cancha, el ancho de la puerta, el lado de un loseta del piso. Anotamos las medidas. Al regresar, calculamos "a ojo": ¿cuántas losetas caben en el patio? ¿Cuánta pintura necesitamos para la pared del fondo? Dibujamos el aula en papel cuadriculado a escala simple (1 cuadrito = 1 metro). Identificamos qué figuras geométricas vemos en el aula: rectángulos, cuadrados, triángulos, trapecios. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos ÁNGULOS: clasificación por su amplitud (agudo <90°, recto =90°, obtuso entre 90°-180°, llano =180°, completo =360°). Ángulos complementarios (suman 90°) y suplementarios (suman 180°). Ángulos opuestos por el vértice son iguales. TRIÁNGULOS: por ángulos (acutángulo: 3 agudos; rectángulo: 1 recto; obtusángulo: 1 obtuso); por lados (equilátero: 3 iguales; isósceles: 2 iguales; escaleno: todos distintos). Suma de ángulos = 180°. CUADRILÁTEROS: cuadrado (4 lados iguales, 4 ángulos rectos), rectángulo (2 pares iguales, 4 ángulos rectos), paralelogramo (2 pares paralelos), trapecio (1 par paralelo), rombo (4 lados iguales). PERÍMETRO: suma de los lados. ÁREA: cuadrado = l²; rectángulo = b×h; triángulo = (b×h)÷2. FIGURAS COMPUESTAS: dividir en figuras conocidas, calcular cada área, sumar. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Somos "Arquitectos del aula": diseñamos el plano de una vivienda típica boliviana sencilla (2 habitaciones, sala, cocina, baño, patio) en papel cuadriculado, escala 1 cuadrito = 1 metro. Calculamos: perímetro total de la vivienda (para el cerco), área de cada habitación (para el piso), área del patio, área total de la vivienda. Identificamos y clasificamos todos los ángulos del plano. Individualmente resolvemos en el cuaderno: 6 cálculos de perímetro, 6 de área (incluyendo 2 figuras compuestas). Calculamos cuántas baldosas de 0,5 m × 0,5 m necesitamos para la sala de 4 m × 3 m. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geometría? ¿Cuál fue el cálculo de área más difícil y cómo lo resolví? ¿En qué trabajos de la vida real se usan el perímetro y el área (arquitectura, agricultura, costura, pintura)? ¿Por qué es útil saber dividir una figura compuesta en partes más simples? ¿Qué figura geométrica encuentro más en la arquitectura de mi comunidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora la geometría como herramienta práctica de los constructores, artesanos y agricultores de la comunidad, y trabaja con precisión y creatividad en el diseño del plano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Clasifica ángulos y triángulos por sus propiedades, reconoce los cuadriláteros principales, conoce las fórmulas de perímetro y área de cuadrado, rectángulo y triángulo, y comprende el método de división de figuras compuestas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Diseña el plano de una vivienda boliviana en papel cuadriculado calculando perímetro total, área de cada habitación y área de figuras compuestas; clasifica los ángulos del plano y resuelve el problema de las baldosas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Arquitectos del aula',
    'Plano de vivienda boliviana en papel cuadriculado con cálculo de perímetros y áreas por habitación, figuras compuestas y problema de baldosas.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "La vida se reproduce"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=1 AND titulo='Reproducción de los seres vivos: sexual, asexual y ciclos de vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Llevamos al aula (o mostramos imágenes) de 6 seres vivos reproduciéndose de formas distintas: una hoja de geranio en agua echando raíces (propagación vegetativa), un mango con su semilla, una imagen de huevos de tortuga en la arena, una imagen de una ballena amamantando a su cría, una imagen de una abeja polinizando, una imagen de hongos con esporas. Preguntamos de cada uno: ¿cómo se reproducen? ¿necesitan pareja? ¿ponen huevo o nace vivo? ¿cómo llega la semilla a otro lugar? Anotamos hipótesis grupales. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los dos grandes tipos de reproducción. ASEXUAL (un solo progenitor, sin gametos, la descendencia es clon): GEMACIÓN (la hidra o las levaduras forman una yema que se desprende), FRAGMENTACIÓN (la planaria o la estrella de mar se divide y cada parte regenera el organismo completo), ESPORULACIÓN (hongos, helechos: producen miles de esporas microscópicas), PROPAGACIÓN VEGETATIVA (plantas: esquejes de tallos, estolones del frutillero, tubérculos de papa, bulbos de cebolla). SEXUAL (dos progenitores, unión de gametos, descendencia con variación genética): EXTERNA (peces, anfibios: huevos y espermatozoides se unen en el agua), INTERNA (reptiles, aves, mamíferos: fertilización dentro de la hembra). Clasificación de animales: OVÍPAROS (desarrollo en huevo fuera: patos, cocodrilos), VIVÍPAROS (desarrollo dentro de la madre: llama, humano), OVOVIVÍPAROS (huevo dentro de la madre: algunas serpientes). En PLANTAS CON FLOR: polinización (insecto, viento) → fecundación → fruto y semilla → germinación. La PUBERTAD: proceso natural de maduración sexual con cambios físicos, emocionales y sociales; requiere cuidado, respeto e información. (Teoría)',
   '45 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Realizamos el experimento "Una planta de tres formas": (a) plantamos un esqueje (reproducción asexual vegetativa); (b) plantamos una semilla (reproducción sexual); (c) observamos cómo la levadura produce CO₂ en agua azucarada (gemación y fermentación). Documentamos en el cuaderno científico: hipótesis, procedimiento, observación al día 1 y predicción para el día 7. Elaboramos en grupos el "Álbum de reproducción del reino animal y vegetal": 8 tarjetas con animales o plantas de Bolivia (llama, condor, suri, oca, quinua, palta, carpa del Titicaca, vicuña) indicando tipo de reproducción, ovíparo/vivíparo y ciclo de vida simplificado. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la reproducción de los seres vivos? ¿Qué ventajas tiene la reproducción asexual y cuáles tiene la sexual? ¿Por qué la diversidad de formas de reproducción es importante para la vida en la Tierra? ¿Cómo cuido mi propio proceso de maduración física y emocional con respeto y responsabilidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la diversidad de estrategias reproductivas como expresión de la biodiversidad, y aborda los cambios de la pubertad con respeto, información y responsabilidad hacia su propio cuerpo y el de los demás.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Diferencia reproducción asexual (gemación, fragmentación, esporulación, propagación vegetativa) de sexual (interna/externa), clasifica animales en ovíparos, vivíparos y ovovivíparos, y describe el ciclo reproductivo de una planta con flor.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza el experimento de esqueje, semilla y levadura documentando en el cuaderno científico, y elabora el álbum de reproducción de seres vivos bolivianos con tipo de reproducción, clasificación y ciclo de vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Naturales','Primaria','material',
   'Kit de propagación vegetativa y germinación',
   'Esquejes de geranio o crotón, semillas de tomate o poroto, levadura de pan, agua tibia, azúcar, vasos transparentes, tierra, pequeñas macetas o bolsas plásticas. Materiales de bajo costo para observar tres tipos de reproducción en el aula.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La vida se reproduce',
    'Experimento de esqueje, semilla y levadura documentado; álbum de reproducción de 8 seres vivos bolivianos con tipo, clasificación y ciclo de vida.',
    'investigativa', 6, 'basicos', 'bs_10_30', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "El laboratorio de los cambios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=1 AND titulo='Transformaciones de la materia: mezclas, soluciones y reacciones químicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Realizamos 5 observaciones rápidas: (1) Doblamos una hoja de papel: ¿es un cambio físico o químico? (2) Quemamos un papel pequeño (con mucha precaución, solo la maestra): ¿qué queda? ¿podemos revertirlo? (3) Mezclamos vinagre con bicarbonato de sodio en un vaso: ¿qué pasa? ¿hay gas? ¿la temperatura cambió? (4) Disolvemos sal en agua: ¿dónde fue la sal? ¿podemos recuperarla? (5) Partimos una manzana y la dejamos 10 min: ¿qué le pasa? ¿es reversible? Para cada observación registramos: ¿se forman nuevas sustancias? ¿es reversible o irreversible? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Formalizamos la diferencia clave: CAMBIO FÍSICO (no se crea ninguna sustancia nueva: se puede revertir; ejemplos: fundir, congelar, romper, disolver), CAMBIO QUÍMICO o REACCIÓN QUÍMICA (se forman nuevas sustancias con propiedades distintas a las originales; generalmente irreversible). INDICADORES de reacción: cambio de color, producción de gas (burbujeo), formación de precipitado (sólido en líquido), cambio de temperatura, nuevo olor, producción de luz. REACCIONES COTIDIANAS: COMBUSTIÓN (madera + O₂ → CO₂ + agua + calor), OXIDACIÓN (hierro + O₂ → óxido), FERMENTACIÓN (azúcar + levadura → alcohol + CO₂, base de la chicha y el pan), NEUTRALIZACIÓN (ácido + base → sal + agua). ÁCIDOS vs. BASES: indicador natural de remolacha (rojo = ácido, verde/azul = base). Mezclas: homogéneas (soluciones) vs. heterogéneas. Sustancias puras: ELEMENTOS (una sola clase de átomos: O, H, Au) y COMPUESTOS (dos o más elementos unidos: H₂O, NaCl, CO₂). (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Realizamos 4 experimentos documentados en "El cuaderno del laboratorio". Exp. 1: VINAGRE + BICARBONATO (neutralización con CO₂): observar burbujeo, medir si el gas infla un globo. Exp. 2: INDICADOR DE REMOLACHA: extraer el jugo con agua y probar con vinagre, bicarbonato y agua del grifo. Documentar colores y clasificar como ácido, base o neutro. Exp. 3: OXIDACIÓN DE LA MANZANA: media manzana al aire vs. media con jugo de limón. ¿Por qué el limón previene la oxidación? Exp. 4: FERMENTACIÓN: mezcla de azúcar + levadura + agua tibia en botella con globo en el cuello. Observar 15 min. Para cada experimento: hipótesis → procedimiento → observación → conclusión → tipo de cambio. (Producción)',
   '100 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cambios físicos y químicos? ¿Cuál de los 4 experimentos me sorprendió más y por qué? ¿Qué reacciones químicas ocurren en mi cocina o en mi comunidad? ¿Cómo sé ahora que un cambio es químico y no solo físico? ¿Qué pregunta científica nueva me generó el laboratorio? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Trabaja con rigor y cuidado en el laboratorio, registra resultados con honestidad aunque difieran de su hipótesis, y reconoce las reacciones químicas de la vida cotidiana como parte de la ciencia que todos podemos entender.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Diferencia cambio físico de cambio químico por sus indicadores, describe las reacciones de combustión, oxidación, fermentación y neutralización con ejemplos cotidianos, y distingue mezclas de sustancias puras (elementos y compuestos).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza y documenta 4 experimentos (neutralización, indicador ácido-base, oxidación, fermentación) con hipótesis, procedimiento, observación, conclusión y clasificación del tipo de cambio en el cuaderno de laboratorio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El laboratorio de los cambios',
    'Cuatro experimentos documentados: vinagre+bicarbonato, indicador de remolacha, oxidación de manzana con limón, fermentación con levadura; cuaderno de laboratorio completo.',
    'investigativa', 8, 'basicos', 'bs_10_30', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Bolivia en tiempos de cambio climático"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=1 AND titulo='Bolivia y el cambio climático: evidencias, impactos y acción local';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos dos imágenes del nevado Chearoco (o Chacaltaya): una de 1990 con glaciar visible y otra actual con muy poco hielo. Preguntamos: ¿qué cambió? ¿qué puede haber causado esto? También mostramos imagen del lago Poopó en 2014 (lleno) y en 2016 (seco). ¿Qué consecuencias tiene para las comunidades que dependían del lago? Cada grupo responde: ¿han notado cambios en el clima de su comunidad en los últimos años? ¿Llueve más o menos que antes? ¿Hay sequías o inundaciones que antes no había? Compartimos y anotamos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos el CAMBIO CLIMÁTICO. EFECTO INVERNADERO NATURAL: la atmósfera retiene parte del calor solar como una manta, manteniendo la temperatura promedio en ~15°C (sin ella sería -18°C). EFECTO INVERNADERO POTENCIADO: la quema de combustibles fósiles y la deforestación aumentan los gases de efecto invernadero (GEI: CO₂, CH₄, N₂O, vapor de agua) → más calor retenido → temperatura global sube. CAUSAS: transporte, industria, ganadería, quemas, deforestación. EVIDENCIAS GLOBALES: aumento de temperatura +1,1°C desde 1880, deshielo de polos y glaciares, subida del nivel del mar, eventos extremos más frecuentes. IMPACTOS EN BOLIVIA: retroceso de glaciares del Illimani (menos agua potable para La Paz), desecación del lago Poopó (2015), sequías en el Chaco, inundaciones en los llanos, pérdida de cultivos de papa y quinua. RESPUESTAS: MITIGACIÓN (reducir emisiones: energías renovables, transporte limpio, reforestación), ADAPTACIÓN (ajustarse a los cambios: cultivos resistentes, siembra de agua). VIVIR BIEN (Suma Qamaña): filosofía indígena que propone armonía con la naturaleza en lugar de explotación. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos en grupos el "Plan de Acción Climática de nuestra escuela": (1) DIAGNÓSTICO: ¿qué fuentes de emisión hay en la escuela y la comunidad? (quemas, transporte, residuos). (2) PROPUESTAS DE MITIGACIÓN: al menos 3 acciones realizables (arbolado del patio, compostaje, reducir plástico de un solo uso, campaña de ahorro de agua). (3) PROPUESTAS DE ADAPTACIÓN: qué haría la comunidad si hay una sequía larga o una inundación. (4) VINCULACIÓN CON EL VIVIR BIEN: cómo se conecta la filosofía andina con la acción climática. Presentamos el Plan ante el aula y votamos cuál acción implementamos realmente esta semana. Individualmente: carta a una autoridad escolar o municipal solicitando una acción climática concreta. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el cambio climático y su impacto en Bolivia? ¿Qué me generó más preocupación al conocer las evidencias? ¿Cuál acción de mi Plan de Acción Climática creo que tendría más impacto? ¿Cómo se relaciona el Vivir Bien con el cuidado del planeta? ¿Qué cambio concreto haré en mi vida cotidiana esta semana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Asume compromisos de acción climática local con responsabilidad, conectando el cuidado del medio ambiente con la filosofía del Vivir Bien como postura ética ante la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Explica el mecanismo del efecto invernadero potenciado, identifica las causas del cambio climático, describe las evidencias en Bolivia (glaciares, lago Poopó, sequías) y diferencia mitigación de adaptación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora el Plan de Acción Climática de la escuela con diagnóstico, propuestas de mitigación y adaptación y vinculación con el Vivir Bien, y redacta una carta formal a una autoridad solicitando una acción climática concreta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en tiempos de cambio climático',
    'Plan de Acción Climática de la escuela (diagnóstico, mitigación, adaptación, Vivir Bien) y carta formal a autoridad local; votación de la acción a implementar.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "Bolivia, corazón de Sudamérica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='Bolivia en América del Sur: fronteras, vecinos e integración regional';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Extendemos el mapa de América del Sur. Cada grupo recibe una misión: ubicar a Bolivia y sus 6 países vecinos con sus capitales. Marcamos con hilo las fronteras. Luego preguntamos: ¿cuál es el único país de Sudamérica sin litoral marítimo junto con Paraguay? ¿Por qué Bolivia no tiene costa hoy? ¿Qué significa para Bolivia no tener mar? Conversamos sobre los efectos: importaciones y exportaciones más caras, sin marina de guerra, sin puertos propios. ¿Alguien tiene familiares en los países vecinos? ¿Qué idiomas se hablan cerca de las fronteras? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos la posición geopolítica de Bolivia. FRONTERAS: Perú (NO, 1.075 km), Chile (SO, 861 km), Argentina (S, 832 km), Paraguay (SE, 750 km), Brasil (E y N, 3.423 km), sin costa marítima. DEMANDA MARÍTIMA: la Guerra del Pacífico (1879-1884) entre Chile, Perú y Bolivia terminó con Bolivia sin salida al mar. Bolivia ha mantenido la demanda por décadas; en 2018 la CIJ (Corte Internacional de Justicia) falló que Chile no tiene obligación de negociar, pero la aspiración sigue vigente. DÍA DEL MAR: 23 de marzo (aniversario de la Batalla del Topáter, 1879). INTEGRACIÓN REGIONAL: CELAC (todos los países de AL y el Caribe), UNASUR (Sudamérica), CAN (Bolivia, Colombia, Ecuador, Perú: libre comercio andino), MERCOSUR (Bolivia es Estado asociado: acceso al gran mercado del sur), ALBA (Venezuela, Cuba, Bolivia: cooperación política). Ventajas: libre circulación de mercancías, cooperación en salud y educación, viajes sin visa dentro de algunos bloques. FRONTERAS VIVAS: comunidades aymaras y guaraníes en Bolivia, Perú y Chile que comparten cultura. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos en grupos el "Mapa de relaciones de Bolivia": en el mapa de Sudamérica marcamos: (a) los 6 países vecinos con su capital y bandera pequeña; (b) los bloques de integración con colores distintos (CAN, MERCOSUR, ALBA); (c) el litoral perdido con una franja punteada; (d) las rutas de exportación del gas, la quinua y el litio hacia los países vecinos. Individualmente: completamos una tabla de los 6 países vecinos con capital, idioma oficial, organismo de integración compartido y 1 dato curioso. Escribimos 3 argumentos por los que Bolivia debe integrarse con sus vecinos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la posición de Bolivia en América del Sur? ¿Por qué Bolivia es el "corazón de Sudamérica"? ¿Qué siento cuando pienso en la demanda marítima? ¿Cuál organismo de integración me parece más útil para Bolivia y por qué? ¿Qué responsabilidad tengo yo como ciudadano/a boliviano/a frente a la integración latinoamericana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la integración latinoamericana como proyecto colectivo de bienestar y reconoce la demanda marítima como una justa reivindicación histórica del pueblo boliviano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Identifica los 6 países limítrofes de Bolivia con sus capitales, describe el origen de la demanda marítima y el Día del Mar, y diferencia los organismos de integración regional (CELAC, CAN, MERCOSUR, ALBA) por sus miembros y objetivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el mapa de relaciones de Bolivia con países vecinos, banderas, bloques de integración, litoral perdido y rutas de exportación; completa la tabla de los 6 vecinos y argumenta la importancia de la integración regional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia, corazón de Sudamérica',
    'Mapa de relaciones de Bolivia: 6 países vecinos con banderas, bloques de integración, litoral perdido y rutas de exportación; tabla comparativa de vecinos.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Mis derechos, nuestra responsabilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='Los Derechos Humanos y los derechos de la niñez';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Presentamos 8 tarjetas con situaciones de la vida real boliviana: (a) "Una niña de 10 años trabaja todo el día en el mercado y no va a la escuela"; (b) "Un estudiante no puede ir al médico porque su familia no tiene dinero"; (c) "Un maestro insulta a un estudiante frente a toda la clase"; (d) "Una niña indígena no puede hablar su idioma en la escuela"; (e) "Una familia en una comunidad rural no tiene agua potable"; (f) "Un niño de 13 años trabaja en una mina". Los grupos analizan: ¿qué derecho se está violando en cada caso? ¿quién es responsable de proteger ese derecho? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los DERECHOS HUMANOS. Historia: Declaración Universal de Derechos Humanos (ONU, 10 dic. 1948) tras las atrocidades de la 2ª Guerra Mundial. Características: UNIVERSALES (para todas las personas), INALIENABLES (no se pueden renunciar ni quitar), INDIVISIBLES (todos son igual de importantes). GENERACIONES: 1ª (civiles y políticos: vida, libertad, igualdad, expresión, no tortura), 2ª (económicos, sociales y culturales: salud, educación, trabajo, vivienda), 3ª (colectivos: medio ambiente sano, paz, desarrollo, identidad de pueblos). CONVENCIÓN SOBRE LOS DERECHOS DEL NIÑO (CDN, 1989): Bolivia la firmó. DERECHOS CLAVE de la niñez: a la vida y la identidad (registro), a la educación, a la salud y la alimentación, a la familia, a no ser discriminado, al juego y el descanso, a la participación (ser escuchado), a la protección contra el trabajo infantil, la violencia y el abuso. En la CPE 2009: Arts. 58-61. Instituciones de protección: SEDEGES (Servicio Departamental de Gestión Social), Defensorías de la Niñez y Adolescencia (municipio), Fiscalía, UNICEF. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos el "Mural de los derechos del aula": en un papelógrafo grande cada estudiante dibuja y escribe UN derecho que le parece más importante, con: nombre del derecho, dibujo, situación en Bolivia donde se viola, situación donde se respeta, y quién tiene la responsabilidad de garantizarlo (familia, Estado, escuela, comunidad, yo mismo). Compilamos el mural en el aula. Individualmente: escribimos "Mi carta de derechos personal": 5 derechos que me corresponden y 5 deberes que asumo a cambio, vinculando derecho con deber. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los Derechos Humanos y los derechos de la niñez? ¿Cuál de los derechos analizados me pareció más urgente de garantizar en Bolivia? ¿Qué debo hacer si veo que se viola un derecho de un niño en mi comunidad? ¿Cuál es el derecho que más cuido en mi vida diaria y cuál el que más olvido? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reconoce la dignidad universal de cada persona como base de los Derechos Humanos y asume compromisos concretos de respetar los derechos propios y ajenos en la convivencia escolar y comunitaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Conoce el origen y las características de los Derechos Humanos (universales, inalienables, indivisibles), las tres generaciones de derechos, los derechos clave de la CDN y los mecanismos de protección de la niñez en Bolivia (SEDEGES, Defensoría).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Identifica violaciones a los derechos en situaciones concretas bolivianas, contribuye al mural de derechos del aula con su derecho ilustrado, y elabora su carta personal de derechos y deberes vinculando cada derecho con un deber correspondiente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mis derechos, nuestra responsabilidad',
    'Mural de derechos del aula (un derecho por estudiante con violación, respeto y responsables) y carta personal de 5 derechos + 5 deberes correspondientes.',
    'productiva', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Yo soy ciudadano/a"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='Ciudadanía y participación democrática en Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Realizamos una elección de directiva de curso siguiendo el proceso democrático completo: (1) Convocatoria: anunciamos que habrá elecciones (2 min); (2) Inscripción de candidatos: quienes quieran postulan y presentan su propuesta en 1 min; (3) Campaña: cada candidato/a tiene 2 min para convencer; (4) Votación: voto secreto en papeletas dobladas; (5) Conteo público y transparente; (6) Posesión del elegido/a. Al final reflexionamos: ¿fue justo el proceso? ¿todos participaron? ¿se respetó el voto secreto? ¿cómo se sintió quien perdió? ¿y quien ganó? (Práctica)',
   '50 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los tipos de democracia en la CPE boliviana. DEMOCRACIA REPRESENTATIVA: los ciudadanos eligen a sus representantes (presidente, vicepresidente, senadores, diputados, alcaldes, concejales) mediante voto. En Bolivia el voto es universal (todos los mayores de 18), secreto, directo y obligatorio. EL TSE (Tribunal Supremo Electoral): organiza y certifica las elecciones. DEMOCRACIA DIRECTA Y PARTICIPATIVA: los ciudadanos deciden directamente sobre asuntos importantes: REFERÉNDUM (votan sí o no sobre una ley o propuesta), INICIATIVA LEGISLATIVA CIUDADANA (los ciudadanos proponen una ley), REVOCATORIA DE MANDATO (destituir a un funcionario por voto), CABILDO y ASAMBLEA (reuniones ciudadanas de decisión directa). DEMOCRACIA COMUNITARIA: pueblos indígenas eligen autoridades según sus usos y costumbres (turno, consenso, deliberación colectiva). CIUDADANÍA: DERECHOS (votar, expresarse, asociarse, petición, acceso a la justicia) y DEBERES (respetar las leyes, tributar, cuidar el bien común, votar, participar). La democracia en la escuela: directiva, asamblea estudiantil, acuerdos de convivencia. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Simulamos "La Asamblea Boliviana en miniatura": el aula se convierte en la Asamblea Legislativa Plurinacional. Hay un problema real de la escuela o comunidad que debe resolverse por votación (por ejemplo: ¿armar un huerto escolar, pintar el mural del patio, organizar una feria cultural?). Proceso: (1) Presentación del problema por la maestra; (2) Debate: grupos de 4 presentan su propuesta (3 min c/u); (3) Votación secreta sobre cuál propuesta ejecutar; (4) Redacción del "Proyecto de Resolución del aula" con los acuerdos. Individualmente: completamos el "Pasaporte del ciudadano boliviano": mis derechos políticos, mis deberes, cómo participo ahora (en la escuela) y cómo participaré a los 18 años. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la democracia y la ciudadanía? ¿Cuál tipo de democracia (representativa, directa o comunitaria) me pareció más adecuado para la Bolivia de hoy? ¿Cómo me sentí siendo parte de una decisión colectiva? ¿Qué responsabilidad tengo como ciudadano/a aunque todavía no tenga 18 años? ¿Qué haré diferente en la escuela para ejercer mejor mi ciudadanía? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Asume la ciudadanía como responsabilidad activa desde la niñez, respeta el proceso democrático (voto secreto, resultado, minorías) y participa con compromiso en la toma de decisiones colectivas del aula.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Diferencia los tres tipos de democracia de la CPE boliviana (representativa, directa y participativa, comunitaria), conoce las características del sufragio boliviano y los mecanismos de participación directa (referéndum, cabildo, iniciativa legislativa).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Participa en la elección democrática del curso y en la Asamblea Boliviana en miniatura siguiendo el proceso formal, elabora el Proyecto de Resolución del aula y completa el Pasaporte del Ciudadano con derechos, deberes y compromisos de participación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Yo soy ciudadano/a',
    'Elección democrática del curso + Asamblea Boliviana en miniatura con debate y votación sobre problema real; Pasaporte del Ciudadano individual con derechos y compromisos.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ════════════════════════════════════════════════════════════════════
-- FIN ITERACIÓN 2f — Primaria · 6° Grado · Trimestre 1
-- Resumen:
--   8  objetivos de aprendizaje (2 variantes × 4 áreas)
--  12  contenidos (3 × 4 áreas)
--  12  secuencias didácticas completas
--  48  momentos formativos (4 por secuencia)
--  ~36 criterios de evaluación SER/SABER/HACER
--   3  recursos didácticos específicos
-- ════════════════════════════════════════════════════════════════════


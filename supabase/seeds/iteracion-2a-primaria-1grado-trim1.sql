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

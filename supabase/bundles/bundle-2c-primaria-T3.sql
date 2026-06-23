-- ════════════════════════════════════════════════════════════════════
-- BUNDLE: Primaria · Trimestre 3 (1°-6°)
-- Generado automáticamente. EJECUTAR UNA SOLA VEZ en el SQL Editor de Supabase.
-- PRERREQUISITO: las tablas del catálogo ya existen (schema-v2.sql aplicado).
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-2m-primaria-1grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2m — Primaria · 1° Grado · Trimestre 2 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 1° T1: leer palabras y oraciones, escuchar/contar
--   cuentos y escribir ideas · números hasta 50, la resta y figuras ·
--   el agua y el aire, el día y la noche, cuidar la naturaleza ·
--   la escuela, el tiempo cotidiano y los valores de convivencia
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
('Primaria','Comunicación y Lenguajes','1°',2,1,
 'Lee palabras y oraciones cortas con sentido, escucha y recrea cuentos sencillos y escribe sus ideas con palabras y oraciones, mediante actividades lúdicas de lectura y escritura, para fortalecer la comunicación oral y escrita inicial en su entorno familiar y comunitario.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en lectura de oraciones, escucha de cuentos y escritura inicial. Verbo: Lee, escucha y escribe.'),
('Primaria','Comunicación y Lenguajes','1°',2,1,
 'Forma y lee palabras y oraciones sencillas, comprende y narra cuentos cortos, y expresa por escrito ideas simples sobre sí mismo y su entorno, disfrutando de la lengua como medio de comunicación y juego.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en comprensión y expresión inicial. Verbo: Forma, comprende y expresa.'),

-- MATEMÁTICA
('Primaria','Matemática','1°',2,1,
 'Cuenta, lee, escribe y ordena números hasta 50, resuelve sustracciones sencillas hasta 20 y reconoce figuras, patrones y tamaños en su entorno, aplicándolos a situaciones cotidianas, para fortalecer el razonamiento matemático inicial y la resolución de problemas.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en números hasta 50, la resta y figuras/patrones. Verbo: Cuenta y resuelve.'),
('Primaria','Matemática','1°',2,1,
 'Maneja los números hasta 50, comprende la resta como quitar y separar, e identifica figuras geométricas, patrones y comparaciones de tamaño en objetos del entorno, desarrollando el pensamiento lógico-matemático con material concreto y juego.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en comprensión de la resta y nociones geométricas. Verbo: Maneja y comprende.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','1°',2,1,
 'Reconoce la importancia del agua y el aire para la vida, identifica el día, la noche y el clima, y practica acciones para cuidar la naturaleza, a través de la observación y el juego, para valorar y proteger la Madre Tierra desde la infancia.',
 1, ARRAY['Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en agua, aire, día/noche/clima y cuidado de la naturaleza. Verbo: Reconoce e identifica.'),
('Primaria','Ciencias Naturales','1°',2,1,
 'Observa y describe el agua, el aire, el día, la noche y el clima de su entorno, y participa en acciones de cuidado de la naturaleza, relacionando la observación del mundo natural con el respeto por la vida y la Madre Tierra.',
 2, ARRAY['Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en observación del entorno natural y acción de cuidado. Verbo: Observa y participa.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','1°',2,1,
 'Reconoce su escuela, sus espacios y normas, comprende el tiempo de su vida diaria y la semana, y practica valores de convivencia, para fortalecer su sentido de pertenencia y la convivencia armónica con valores sociocomunitarios.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en la escuela, el tiempo cotidiano y los valores. Verbo: Reconoce y practica.'),
('Primaria','Ciencias Sociales','1°',2,1,
 'Identifica los espacios, personas y normas de su escuela, organiza su tiempo en el día y la semana, y vive valores de respeto y solidaridad con sus compañeros, asumiendo actitudes de buena convivencia desde la infancia.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios'],
 'Variante B: énfasis en convivencia escolar y organización del tiempo. Verbo: Identifica y vive.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','1°',2,
 'Leemos palabras y oraciones',
 'Consolidación de las sílabas directas con nuevas consonantes (l, n, d, t, b, r, c, ñ). Formación y lectura de palabras de dos y tres sílabas del entorno. Lectura de oraciones cortas con sentido. La mayúscula al inicio y el punto al final. Relación entre la palabra escrita y la imagen. Lectura en voz alta con apoyo.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','1°',2,
 'Escuchamos y contamos cuentos',
 'La escucha atenta de cuentos cortos. Comprensión oral: ¿quién?, ¿qué pasó?, ¿dónde? La secuencia con imágenes (qué pasó primero, después y al final). El recontado del cuento con palabras propias. La descripción oral sencilla de personajes y lugares. Cuentos de la tradición boliviana.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','1°',2,
 'Escribimos nuestras ideas',
 'Escritura de palabras y oraciones simples sobre uno mismo, la familia y el entorno. La oración con sentido: empieza con mayúscula y termina con punto. La relación entre el dibujo y la palabra/oración. Escritura del propio nombre y de palabras significativas. El gusto por expresar ideas por escrito.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','1°',2,
 'Números hasta 50',
 'Conteo, lectura y escritura de números del 0 al 50. Conteo de 1 en 1, de 2 en 2, de 5 en 5 y de 10 en 10. Noción de decena y unidad (introducción): agrupar de a 10. Comparación y orden de números hasta 50 (mayor que, menor que, igual). El número anterior y el siguiente. Uso de los números en la vida diaria.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','1°',2,
 'La resta hasta 20',
 'Concepto de sustracción: quitar, separar y comparar. La resta de números hasta 20 con material concreto (semillas, palillos, dedos). El signo menos (−) y el igual (=). Relación entre sumar y restar. Resolución de problemas sencillos: "¿cuántos quedan?", "¿cuántos faltan?". Registro de la resta en el cuaderno.',
 3, 4, 'Educación productiva', ''),
('Primaria','Matemática','1°',2,
 'Figuras, patrones y tamaños',
 'Figuras geométricas básicas: círculo, cuadrado, triángulo y rectángulo en objetos del entorno. Los patrones y la seriación: continuar una secuencia (figura-color-tamaño). Comparaciones de tamaño y cantidad: grande/pequeño, largo/corto, alto/bajo, lleno/vacío, muchos/pocos. Clasificación de objetos por un atributo. Nociones espaciales: arriba/abajo, dentro/fuera, cerca/lejos.',
 5, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','1°',2,
 'El agua y el aire en mi vida',
 'El agua: dónde la encontramos (lluvia, ríos, grifo), para qué sirve (beber, asearnos, regar) y cómo cuidarla y no desperdiciarla. El aire: lo respiramos, lo sentimos como viento, mueve las cosas. La importancia del agua y el aire limpios para los seres vivos. Acciones sencillas de cuidado del agua y el aire en la casa y la escuela.',
 1, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','1°',2,
 'El día, la noche y el clima',
 'El Sol y su importancia: nos da luz y calor. El día y la noche: qué hacemos en cada uno. El clima del entorno: soleado, nublado, lluvioso, ventoso, frío y caluroso. La ropa adecuada según el clima. Observación del cielo y del tiempo. Los cambios del clima en las distintas épocas del año.',
 3, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','1°',2,
 'Cuido la naturaleza',
 'La naturaleza que nos rodea: plantas, animales, agua, aire y suelo. Problemas sencillos: la basura, la contaminación. Acciones de cuidado: no botar basura, separar residuos, no desperdiciar el agua, cuidar plantas y animales. La regla de las 3R de forma básica (reducir, reutilizar, reciclar). El amor y respeto por la Madre Tierra.',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','1°',2,
 'Mi escuela: espacios, personas y normas',
 'La escuela y sus espacios: el aula, el patio, la dirección, los baños, la biblioteca. Las personas de la escuela: maestros, dirección, portería, compañeros. Las normas de convivencia del aula y la escuela. El cuidado de los espacios y materiales. La amistad y el compañerismo. El sentido de pertenencia a la escuela.',
 1, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','1°',2,
 'El tiempo en mi vida: el día, la semana y mi rutina',
 'La organización del tiempo cotidiano: la mañana, la tarde y la noche. Mi rutina diaria (levantarme, ir a la escuela, jugar, dormir). Los días de la semana y para qué sirven. La noción de ayer, hoy y mañana. El calendario sencillo y las fechas importantes (mi cumpleaños, un feriado). El orden y la puntualidad.',
 3, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','1°',2,
 'Valores para convivir',
 'Los valores de la convivencia: respeto, solidaridad, honestidad, responsabilidad y compartir. El buen trato y las palabras mágicas (por favor, gracias, perdón). La resolución pacífica de pequeños conflictos: dialogar en vez de pelear. El respeto a las diferencias entre las personas. La ayuda mutua (el ayni) en la familia y la escuela.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El tren de las sílabas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='Leemos palabras y oraciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Jugamos con tarjetas de sílabas (la, le, li, lo, lu; na, ne...). Los niños juntan sílabas para formar palabras (lu-na, da-do, pe-lo-ta) y las leen en voz alta dando palmadas. Mostramos imágenes y buscamos la palabra que le corresponde. Despertamos el gusto por leer palabras nuevas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos nuevas sílabas con las consonantes l, n, d, t, b, r, c y ñ. Vemos cómo se juntan las sílabas para formar PALABRAS y cómo varias palabras forman una ORACIÓN. Aprendemos que la oración empieza con MAYÚSCULA y termina con PUNTO. Leemos juntos oraciones cortas señalando cada palabra con el dedo. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos a "El tren de las sílabas": cada vagón es una sílaba y los niños arman trenes-palabra y los leen. Luego, cada niño forma 3 palabras con sus tarjetas y escribe una oración corta con una de ellas, con mayúscula y punto, y le hace un dibujo. Leemos algunas oraciones al curso. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos con palabras sencillas: ¿Qué aprendí hoy al leer? ¿Cómo lo aprendí? ¿Qué palabra nueva puedo leer ahora? ¿Me gusta leer? Valoramos lo que ya podemos leer y nos animamos a seguir aprendiendo. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Muestra alegría e interés por aprender a leer y participa con confianza en los juegos de lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce las sílabas directas con nuevas consonantes y comprende que las palabras forman oraciones con mayúscula y punto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Forma y lee palabras y oraciones cortas y escribe una oración simple con mayúscula y punto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El tren de las sílabas',
    'Formación y lectura de palabras y oraciones con tarjetas de sílabas y escritura de una oración propia.',
    'ludica', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Cuentacuentos del 1°"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='Escuchamos y contamos cuentos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra cuenta un cuento corto con voces y muestra imágenes grandes. Los niños escuchan con atención. Al terminar, conversamos: ¿Quién salía? ¿Qué pasó? ¿Dónde fue? Recordamos juntos el cuento con alegría. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos a escuchar con atención y a recordar lo que pasó en el cuento. Con tarjetas de imágenes, ordenamos qué pasó PRIMERO, qué DESPUÉS y qué AL FINAL. Aprendemos a describir a un personaje (¿cómo es?) y el lugar (¿dónde está?). Practicamos contar el cuento con nuestras palabras. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Somos "Cuentacuentos del 1°": en grupos, los niños reciben las imágenes del cuento, las ordenan y vuelven a contarlo por turnos. Cada niño dibuja su parte favorita y la describe en una oración con ayuda. Algunos voluntarios cuentan el cuento al curso usando las imágenes. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí escuchando el cuento? ¿Cómo lo aprendí? ¿Qué parte me gustó más? ¿Qué cuento me cuentan en casa? Valoramos los cuentos como algo lindo para escuchar y compartir en familia. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Escucha con atención y respeto, disfruta de los cuentos y participa con gusto al contarlos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Comprende quién, qué y dónde de un cuento y reconoce la secuencia de qué pasó primero, después y al final.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Ordena la secuencia de un cuento con imágenes y lo recuenta con sus palabras describiendo personajes y lugar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuentacuentos del 1°',
    'Escucha, ordenamiento con imágenes y recontado de un cuento corto, con descripción de personajes y lugar.',
    'creativa', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Mi primer escritor"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='Escribimos nuestras ideas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre nosotros: ¿Cómo te llamas? ¿Qué te gusta? ¿Quiénes están en tu familia? Los niños dibujan algo que les gusta y lo cuentan al curso. La maestra escribe en la pizarra una oración que dicta un niño, mostrando cómo se pasa de hablar a escribir. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que podemos ESCRIBIR lo que pensamos y sentimos. Recordamos que una ORACIÓN empieza con MAYÚSCULA y termina con PUNTO. Vemos que el DIBUJO y la PALABRA van juntos: dibujo algo y escribo su nombre o una oración sobre él. Escribimos juntos en la pizarra oraciones sencillas sobre la familia y los gustos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Cada niño crea "Mi primer librito": en hojas, dibuja y escribe oraciones sencillas sobre sí mismo ("Me llamo...", "Me gusta...", "Mi familia es..."), con mayúscula y punto y ayuda de la maestra. Decoran la portada con su nombre. Compartimos algunos libritos en una ronda. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al escribir mis ideas? ¿Cómo lo aprendí? ¿Qué fue lo que más me gustó escribir? ¿Cómo me sentí siendo escritor? Valoramos que ya podemos escribir nuestras ideas y mostrarlas a los demás. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de expresar sus ideas por escrito y muestra confianza en sus primeras producciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Comprende que se escriben oraciones con sentido (mayúscula y punto) y que el dibujo y la palabra se relacionan.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe palabras y oraciones simples sobre sí mismo y su entorno acompañadas de dibujos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi primer escritor',
    'Escritura de oraciones simples sobre sí mismo y la familia en un librito personal ilustrado.',
    'productiva', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Contamos hasta 50"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=2 AND titulo='Números hasta 50';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Contamos juntos hasta 50 con la ayuda de semillas, tapitas y los dedos. Los niños cuentan grupos de objetos del aula (lápices, sillas). Agrupamos de a 10 con ligas para ver cuánto es una decena. Conversamos: ¿cuántos grupos de 10 podemos hacer? Despertamos la idea de contar números grandes. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a leer y escribir los números hasta 50. Contamos de 1 en 1, de 2 en 2, de 5 en 5 y de 10 en 10. Conocemos que 10 unidades forman una DECENA (introducción de decena y unidad). Aprendemos a comparar números: MAYOR QUE, MENOR QUE e IGUAL, y a decir el número ANTERIOR y el SIGUIENTE. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Jugamos con la "tabla del 50": cada niño completa números que faltan, cuenta de 5 en 5 y de 10 en 10 y colorea patrones. En parejas, juegan a comparar números con tarjetas (¿cuál es mayor?). Cada niño ordena de menor a mayor un grupo de tarjetas con números hasta 50 y escribe el anterior y el siguiente de tres números. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números hasta 50? ¿Cómo lo aprendí contando? ¿Hasta qué número puedo contar ahora? ¿Dónde veo números en mi casa? Valoramos lo que ya sabemos contar y nos animamos a más. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con entusiasmo en el conteo y los juegos numéricos y muestra confianza al trabajar con números.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Lee, escribe, cuenta y ordena números hasta 50 y comprende la noción inicial de decena y unidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Cuenta de 1, 2, 5 y 10, compara y ordena números hasta 50 e indica el anterior y el siguiente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Contamos hasta 50',
    'Conteo, lectura, escritura y orden de números hasta 50 con material concreto e introducción de la decena.',
    'ludica', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "Quitamos y restamos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=2 AND titulo='La resta hasta 20';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Con semillas o tapitas resolvemos: "Tengo 8 caramelos y me como 3, ¿cuántos me quedan?". Los niños quitan objetos y cuentan los que quedan. Hacemos varios ejemplos con cantidades hasta 20. Conversamos sobre qué significa "quitar" y "cuánto queda". (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos que la RESTA es QUITAR, SEPARAR o COMPARAR. Conocemos el signo MENOS (−) y el IGUAL (=): 8 − 3 = 5. Aprendemos que restar es lo contrario de sumar. Practicamos restas sencillas hasta 20 con material y con los dedos, y vemos cómo escribirlas en el cuaderno. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En parejas, los niños resuelven problemas de "¿cuántos quedan?" y "¿cuántos faltan?" con material concreto y luego escriben la resta. Cada niño dibuja un problema de resta de su vida (juguetes, frutas) y lo resuelve. Jugamos a la "resta veloz" con tarjetas para repasar. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la resta? ¿Cómo lo aprendí con las semillas? ¿Cuándo quito o resto cosas en mi casa? ¿Qué fue lo más fácil y lo más difícil? Compartimos un problema de resta que resolvimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra esfuerzo y confianza al resolver restas y comparte sus formas de resolver con sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la resta como quitar, separar o comparar y reconoce los signos menos e igual.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve restas sencillas hasta 20 con material concreto y problemas cotidianos, y las registra.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Quitamos y restamos',
    'La resta hasta 20 como quitar y comparar, con material concreto y problemas sencillos de la vida diaria.',
    'productiva', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Formas y patrones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°'
      AND trimestre=2 AND titulo='Figuras, patrones y tamaños';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Buscamos figuras en el aula: el reloj es un círculo, la ventana un cuadrado o rectángulo, una señal un triángulo. Los niños nombran y tocan las formas. Jugamos a continuar un patrón con bloques de colores (rojo-azul-rojo-azul...). Comparamos objetos: ¿cuál es más grande?, ¿cuál más largo? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las FIGURAS: círculo, cuadrado, triángulo y rectángulo, y las buscamos en el entorno. Aprendemos los PATRONES: secuencias que se repiten (forma, color o tamaño) y cómo continuarlas. Aprendemos a COMPARAR: grande/pequeño, largo/corto, alto/bajo, lleno/vacío, muchos/pocos, y las nociones de lugar: arriba/abajo, dentro/fuera, cerca/lejos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En estaciones: una de figuras (arman un dibujo pegando figuras de colores y las cuentan); una de patrones (continúan y crean su propio patrón); y una de tamaños (ordenan objetos de pequeño a grande y de corto a largo). Cada niño dibuja un patrón propio y clasifica objetos por su tamaño. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las figuras y los patrones? ¿Cómo lo aprendí jugando? ¿Qué figuras veo en mi casa? ¿Qué estación me gustó más? Valoramos descubrir formas y patrones en todo lo que nos rodea. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con alegría y curiosidad en los juegos de formas y patrones y trabaja con orden.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce las figuras geométricas básicas, los patrones y las comparaciones de tamaño y las nociones espaciales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Identifica figuras en el entorno, continúa y crea patrones y compara y ordena objetos por su tamaño.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Formas y patrones',
    'Reconocimiento de figuras, continuación de patrones y comparación de tamaños en estaciones de juego.',
    'investigativa', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Jugamos con agua y aire"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=2 AND titulo='El agua y el aire en mi vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Jugamos con agua en un recipiente (verter, flotar objetos) y con el aire (soplar un molinillo, inflar un globo, abanicarnos). Los niños sienten el agua y el aire. Conversamos: ¿De dónde sale el agua? ¿Podemos ver el aire? ¿Cómo sabemos que está? Despertamos la curiosidad. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que el AGUA está en la lluvia, los ríos y el grifo, y que sirve para beber, asearnos y regar. Es muy importante y debemos CUIDARLA y no desperdiciarla. Aprendemos que el AIRE no se ve pero lo respiramos, lo sentimos como viento y mueve las cosas. El agua y el aire limpios son necesarios para todos los seres vivos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Hacemos experimentos sencillos: vemos qué objetos flotan o se hunden en el agua, y con un molinillo de papel comprobamos que el aire mueve las cosas. Cada niño dibuja "para qué uso el agua" y una acción para cuidarla (cerrar el grifo). Armamos un cartel de "Cuidamos el agua y el aire". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el agua y el aire? ¿Cómo lo aprendí jugando? ¿Por qué debo cuidar el agua? ¿Qué haré en casa para no desperdiciarla? Valoramos el agua y el aire como regalos de la Madre Tierra. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el agua y el aire como necesarios para la vida y muestra compromiso con su cuidado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce dónde está el agua y el aire, para qué sirven y por qué debemos cuidarlos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza experimentos sencillos con agua y aire y representa acciones para su cuidado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Jugamos con agua y aire',
    'Experimentos sencillos con agua y aire para reconocer su importancia y acciones para cuidarlos.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "El sol, el día y la noche"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=2 AND titulo='El día, la noche y el clima';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Qué hacemos de día? ¿Y de noche? ¿Quién nos da luz de día? Miramos por la ventana y describimos cómo está el cielo hoy (soleado, nublado, con viento). Los niños cuentan qué ropa usaron hoy según el clima. Despertamos la observación del cielo y el tiempo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que el SOL nos da LUZ y CALOR. De DÍA hay luz del sol y de NOCHE está oscuro y vemos la luna y las estrellas. Conocemos el CLIMA: puede estar soleado, nublado, lluvioso, ventoso, frío o caluroso. Aprendemos a vestirnos según el clima (abrigo si hace frío, gorra si hay sol). Vemos que el clima cambia en las distintas épocas del año. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Cada niño hace un dibujo dividido en dos: lo que hace de DÍA y lo que hace de NOCHE. Armamos un "calendario del clima" donde durante varios días dibujamos cómo está el tiempo con símbolos (sol, nube, lluvia). Jugamos a vestir un muñeco de papel según el clima del día. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el día, la noche y el clima? ¿Cómo lo aprendí observando? ¿Por qué nos vestimos diferente según el clima? ¿Qué clima me gusta más? Valoramos observar la naturaleza y el cielo cada día. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Muestra curiosidad por observar el cielo y el clima y valora la importancia del sol para la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce el día y la noche, la importancia del sol y los distintos estados del clima.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Representa actividades del día y la noche y registra el clima diario con símbolos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El sol, el día y la noche',
    'Observación del día, la noche y el clima con un calendario del clima y el juego de vestir según el tiempo.',
    'ludica', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Pequeños guardianes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='1°'
      AND trimestre=2 AND titulo='Cuido la naturaleza';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Salimos a mirar el patio o la calle: ¿Hay basura? ¿Está limpio? Conversamos cómo nos sentimos en un lugar limpio y en uno sucio. Los niños cuentan qué se hace con la basura en su casa. Despertamos el deseo de cuidar nuestro entorno. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la NATURALEZA son las plantas, los animales, el agua, el aire y el suelo, y que debemos cuidarla. Vemos problemas sencillos como la BASURA y la contaminación. Aprendemos acciones de cuidado: no botar basura al suelo, separar los residuos, no desperdiciar el agua y cuidar las plantas y animales. Conocemos las 3R de forma sencilla: reducir, reutilizar y reciclar. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Somos "Pequeños guardianes": decoramos cajas para separar la basura (papel, plástico, orgánico) en el aula. Hacemos una limpieza del aula o el patio. Cada niño reutiliza un material (una botella, un cartón) para crear algo (un portalápices, un juguete). Hacemos un cartel con un mensaje para cuidar la naturaleza. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre cuidar la naturaleza? ¿Cómo lo aprendí? ¿Qué haré para cuidar mi entorno? ¿Cómo enseño a mi familia a no botar basura? Nos comprometemos como pequeños guardianes de la Madre Tierra. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la naturaleza y asume actitudes de cuidado del entorno y respeto por la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce la importancia de cuidar la naturaleza y acciones sencillas como no botar basura y las 3R.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Participa en la separación de residuos, reutiliza un material y elabora un mensaje de cuidado ambiental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Pequeños guardianes',
    'Acciones de cuidado de la naturaleza: separar residuos, reutilizar materiales y mensajes ambientales.',
    'productiva', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "Mi escuela querida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='Mi escuela: espacios, personas y normas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Hacemos un recorrido por la escuela (o lo recordamos con imágenes): el aula, el patio, la dirección, los baños, la biblioteca. Los niños nombran los lugares y dicen quién trabaja en cada uno. Conversamos: ¿Qué hacemos en cada lugar? ¿Quiénes nos cuidan en la escuela? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los ESPACIOS de la escuela y para qué sirven, y las PERSONAS que trabajan en ella (maestros, dirección, portería) y nuestros compañeros. Aprendemos las NORMAS de convivencia del aula: levantar la mano, cuidar los materiales, respetar a todos, mantener limpio. Hablamos de la AMISTAD y el compañerismo. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Dibujamos juntos un mapa sencillo de la escuela con sus espacios. Entre todos elaboramos las "Normas de nuestra aula" con dibujos y las pegamos en la pared, y todos ponemos nuestra huella o firma. Cada niño dibuja a un amigo de la escuela y dice por qué lo aprecia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre mi escuela? ¿Cómo lo aprendí? ¿Por qué son importantes las normas del aula? ¿Qué me gusta de mi escuela y mis compañeros? Valoramos nuestra escuela como un lugar para aprender y convivir. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora su escuela y a sus compañeros, cumple las normas de convivencia y cuida los espacios y materiales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los espacios y personas de la escuela y las normas de convivencia del aula.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa los espacios de la escuela y participa en la elaboración de las normas del aula.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi escuela querida',
    'Reconocimiento de los espacios, personas y normas de la escuela con un mapa y los acuerdos de convivencia del aula.',
    'cultural', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Los días de la semana"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='El tiempo en mi vida: el día, la semana y mi rutina';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos sobre nuestro día: ¿Qué haces en la mañana? ¿En la tarde? ¿En la noche? Los niños cuentan su rutina. Cantamos la canción de los días de la semana. Preguntamos: ¿Qué día venimos a la escuela? ¿Qué día descansamos? Despertamos la noción del tiempo cotidiano. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los momentos del día: MAÑANA, TARDE y NOCHE, y qué hacemos en cada uno. Aprendemos los DÍAS DE LA SEMANA en orden y para qué sirve cada uno (días de escuela, días de descanso). Conocemos las palabras AYER, HOY y MAÑANA. Vemos un CALENDARIO sencillo y ubicamos fechas importantes como un cumpleaños. Hablamos del orden y la puntualidad. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada niño elabora "Mi día": dibuja en tres partes lo que hace en la mañana, la tarde y la noche. Armamos juntos un cartel con los días de la semana y pegamos en cada día una actividad (escuela, feria, descanso). Marcamos en un calendario los cumpleaños del curso. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los días y mi rutina? ¿Cómo lo aprendí? ¿Por qué es bueno tener un orden en el día? ¿Qué día me gusta más y por qué? Valoramos organizar nuestro tiempo para hacer bien las cosas. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora el orden y la puntualidad en su vida diaria y participa con interés en las actividades sobre el tiempo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los momentos del día, los días de la semana y las nociones de ayer, hoy y mañana.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa su rutina diaria y ubica los días de la semana y fechas importantes en un calendario sencillo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los días de la semana',
    'Organización del tiempo cotidiano: los momentos del día, los días de la semana y la rutina diaria.',
    'ludica', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Convivimos felices"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='Valores para convivir';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Representamos dos escenas: una donde un niño comparte y ayuda, y otra donde no. Los niños dicen cómo se sintió cada uno. Conversamos: ¿Qué pasa cuando compartimos? ¿Qué hacemos cuando hay un problema con un amigo? Despertamos el valor de convivir bien. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los VALORES para convivir: el RESPETO, la SOLIDARIDAD, la HONESTIDAD, la RESPONSABILIDAD y el COMPARTIR. Aprendemos las "palabras mágicas": por favor, gracias y perdón. Aprendemos a resolver los problemas DIALOGANDO en vez de pelear, a respetar que todos somos diferentes y a ayudarnos (como el ayni en nuestra cultura). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Hacemos el "Árbol de los valores" del aula: cada niño escribe o dibuja en una hoja un valor o una buena acción y la pega en el árbol. Jugamos a situaciones donde practicamos compartir, pedir perdón y ayudar. Cada niño se compromete con una buena acción para la semana. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los valores para convivir? ¿Cómo lo aprendí? ¿Qué valor voy a practicar más? ¿Cómo me siento cuando me tratan bien y cuando ayudo? Valoramos convivir con respeto y cariño en la familia, la escuela y la comunidad. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Practica valores de respeto, solidaridad y buen trato y muestra disposición a convivir en armonía.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los valores de convivencia, las palabras de cortesía y la resolución pacífica de conflictos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Participa en actividades de práctica de valores y asume un compromiso de buena convivencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Convivimos felices',
    'Práctica de los valores de convivencia con un árbol de los valores y compromisos de buen trato en el aula.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 1 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '1°' AND c.trimestre = 2;


-- ─────────── iteracion-2n-primaria-4grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2n — Primaria · 4° Grado · Trimestre 3 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 4° T1 y T2: poesía, historieta y ortografía/diccionario ·
--   geometría, medidas y estadística/patrones · huesos-músculos, luz-sonido
--   y suelo-recursos · Bolivia actual (departamentos, pueblos y Estado)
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
('Primaria','Comunicación y Lenguajes','4°',3,1,
 'Lee y crea poemas e historietas reconociendo sus recursos expresivos, y aplica las normas de ortografía y el uso del diccionario para enriquecer su vocabulario, mediante la lectura y producción creativa, para fortalecer la expresión escrita y el gusto por la lengua en la vida escolar y comunitaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en creación literaria y corrección lingüística. Verbo: Lee, crea y aplica.'),
('Primaria','Comunicación y Lenguajes','4°',3,1,
 'Disfruta y produce textos poéticos e historietas con creatividad, y usa la ortografía, el diccionario y las relaciones de significado (sinónimos y antónimos) para comunicarse con corrección, valorando la lengua como medio de expresión y de identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en creatividad y reflexión sobre el vocabulario. Verbo: Disfruta y produce.'),

-- MATEMÁTICA
('Primaria','Matemática','4°',3,1,
 'Reconoce las figuras planas y calcula perímetros y áreas, maneja las unidades de medida y el dinero, y organiza e interpreta datos sencillos, aplicándolos a situaciones de la vida cotidiana y productiva, para fortalecer el razonamiento geométrico y la resolución de problemas.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en geometría, medida y estadística aplicadas. Verbo: Reconoce y calcula.'),
('Primaria','Matemática','4°',3,1,
 'Aplica el cálculo de perímetros y áreas, las conversiones de medida y el uso del dinero, e interpreta y construye tablas y gráficos sencillos con nociones de patrón y probabilidad, resolviendo problemas del entorno con autonomía matemática.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación de la medida y el análisis de datos. Verbo: Aplica e interpreta.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','4°',3,1,
 'Comprende el sistema locomotor y el movimiento del cuerpo, explica los fenómenos de la luz y el sonido, y reconoce el suelo y los recursos naturales de Bolivia, para promover el cuidado del cuerpo, la curiosidad científica y el uso responsable de los recursos de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante A: énfasis en locomoción, luz/sonido y recursos naturales. Verbo: Comprende y explica.'),
('Primaria','Ciencias Naturales','4°',3,1,
 'Investiga el movimiento del cuerpo y los fenómenos de la luz y el sonido, y analiza el suelo y los recursos naturales de Bolivia y su cuidado, relacionando la ciencia con la salud, la tecnología y la conservación de la naturaleza.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis experimental y en el cuidado de los recursos. Verbo: Investiga y analiza.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','4°',3,1,
 'Reconoce la división política de Bolivia y sus autoridades, valora la diversidad de pueblos y culturas del Estado Plurinacional, y comprende la organización del Estado y la convivencia ciudadana, para fortalecer la identidad plurinacional y la participación responsable.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en organización política, diversidad y ciudadanía. Verbo: Reconoce y valora.'),
('Primaria','Ciencias Sociales','4°',3,1,
 'Identifica los departamentos y autoridades de Bolivia, investiga los pueblos y culturas del Estado Plurinacional y analiza la organización del Estado y los valores de la convivencia ciudadana, asumiendo una identidad crítica y comprometida con su país.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante B: énfasis en investigación cívica e identidad plurinacional. Verbo: Identifica e investiga.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','4°',3,
 'La poesía: verso, rima y figuras literarias',
 'La poesía como expresión de sentimientos. El verso y la estrofa. La rima (palabras que terminan con sonidos parecidos) y el ritmo. Figuras literarias sencillas: la comparación o símil ("blanco como la nieve") y la personificación ("el sol sonríe"). Lectura expresiva de poemas. Poesía boliviana para niños (Oscar Alfaro). Creación de poemas y coplas sobre la naturaleza y la comunidad.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','4°',3,
 'La historieta: viñetas, globos e imágenes',
 'La historieta o cómic como texto que combina imagen y palabra. Elementos: las viñetas (cuadros), los globos de diálogo y de pensamiento, las onomatopeyas (¡pum!, ¡zas!), el cartel del narrador. La secuencia de las acciones. Los personajes y la expresión de emociones en los dibujos. Creación de una historieta breve con inicio, desarrollo y final.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','4°',3,
 'Ortografía, vocabulario y el diccionario',
 'Uso de mayúsculas (nombres propios, inicio de oración). Los signos de interrogación (¿?) y exclamación (¡!). La sílaba tónica y nociones de acento. El diccionario: el orden alfabético y la búsqueda de palabras. El significado de las palabras según el contexto. Sinónimos (palabras que significan lo mismo) y antónimos (significados contrarios). El cuidado de la escritura.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','4°',3,
 'Geometría: figuras planas, perímetro y área',
 'Rectas y líneas: rectas, curvas, paralelas y que se cruzan. Los ángulos: recto, agudo y obtuso. Las figuras planas: triángulo, cuadrado, rectángulo y círculo, y sus elementos (lados, vértices). El perímetro como la suma de los lados. El área del cuadrado y el rectángulo contando cuadraditos y con la fórmula sencilla. Aplicación a espacios reales: el aula, el patio, una huerta.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','4°',3,
 'Medidas y el dinero',
 'Unidades de longitud (metro, centímetro, kilómetro), de masa (kilo, gramo) y de capacidad (litro, mililitro). Conversiones sencillas (1 m = 100 cm; 1 kg = 1.000 g; 1 l = 1.000 ml). Unidades de tiempo (hora, minuto, día, semana, mes). El dinero boliviano: monedas y billetes, sumar precios, calcular el vuelto y resolver problemas de compra-venta de la vida cotidiana.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','4°',3,
 'Datos, gráficos y patrones',
 'Recolección y organización de datos sencillos. Tablas de conteo y de frecuencia. Gráficos de barras y pictogramas: construcción e interpretación. Lectura de la información (¿cuál es el mayor?, ¿el menor?). Patrones numéricos y geométricos: descubrir y continuar secuencias. Nociones de probabilidad: sucesos seguro, posible e imposible en juegos y situaciones cotidianas.',
 5, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','4°',3,
 'Huesos, músculos y movimiento',
 'El sistema locomotor: los huesos (sostienen y protegen) y los músculos (permiten el movimiento). El esqueleto y algunos huesos importantes (cráneo, columna, costillas). Las articulaciones que permiten doblar el cuerpo. Cómo trabajan juntos huesos y músculos para movernos. El cuidado del cuerpo: postura correcta, ejercicio, alimentación con calcio, prevención de lesiones.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','4°',3,
 'La luz y el sonido',
 'La LUZ: fuentes de luz naturales (sol) y artificiales (foco). Los cuerpos luminosos, transparentes, translúcidos y opacos. Las sombras y su formación. La reflexión en el espejo. El SONIDO: se produce por vibración y viaja por el aire. Sonidos fuertes y suaves, agudos y graves. El eco. El cuidado de los oídos frente a los ruidos fuertes. La luz y el sonido en la vida diaria.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','4°',3,
 'El suelo y los recursos naturales de Bolivia',
 'El suelo: sus capas y para qué sirve (sostiene las plantas, da alimento). Tipos de suelo (arenoso, arcilloso, fértil). Las rocas y los minerales. Los recursos naturales de Bolivia: renovables (agua, bosques, suelo) y no renovables (minerales, gas, petróleo). El uso responsable de los recursos y el cuidado del suelo (evitar la erosión y la contaminación). El suelo como parte de la Madre Tierra.',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','4°',3,
 'Bolivia: departamentos, provincias y autoridades',
 'La división política de Bolivia: los 9 departamentos y sus capitales. Las provincias y los municipios. La ubicación en el mapa. Las autoridades y sus funciones: el alcalde (municipio), el gobernador (departamento) y el presidente (país). Cómo se eligen las autoridades (el voto). La importancia de la organización política para la vida en común.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','4°',3,
 'Los pueblos y culturas del Estado Plurinacional',
 'Bolivia, un Estado Plurinacional con muchos pueblos y culturas. Las naciones y pueblos indígena originario campesinos. Los idiomas de Bolivia (castellano, quechua, aymara, guaraní y otros). La diversidad de costumbres, vestimentas, comidas y saberes según las regiones. La interculturalidad: convivir respetando las diferencias. La riqueza de ser un país diverso.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','4°',3,
 'El Estado boliviano y la convivencia ciudadana',
 'Qué es el Estado y para qué sirve. Los órganos del Estado de forma sencilla: Ejecutivo (gobierna), Legislativo (hace las leyes), Judicial (hace justicia), Electoral (organiza las elecciones). Las leyes y la Constitución como acuerdos para vivir en paz. Los derechos y deberes de los ciudadanos. La participación: el voto, las asambleas. La democracia y el respeto en la convivencia.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El rincón de la poesía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='La poesía: verso, rima y figuras literarias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra lee con expresividad poemas y coplas bolivianas para niños. Los estudiantes escuchan y comparten qué sintieron y qué imágenes imaginaron. Buscamos palabras que riman (terminan parecido) y conversamos: ¿en qué se diferencia un poema de un cuento? Despertamos el gusto por la poesía. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que la poesía se escribe en VERSOS (cada línea) agrupados en ESTROFAS, y que muchas veces tiene RIMA (sonidos parecidos al final) y RITMO. Conocemos dos figuras sencillas: la COMPARACIÓN ("veloz como el viento") y la PERSONIFICACIÓN ("la luna nos mira"). Leemos un poema e identificamos sus versos, su rima y sus figuras. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En "El rincón de la poesía", cada estudiante crea un poema corto o una copla (al menos dos estrofas) sobre la naturaleza o su comunidad, usando rima y al menos una figura literaria. Primero anotan palabras que riman, luego escriben el borrador y lo mejoran. Decoramos los poemas y hacemos un recital en el aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Tras el recital reflexionamos: ¿Qué aprendí sobre la poesía? ¿Cómo lo aprendí al crear mi poema? ¿Qué figura literaria me gustó usar? ¿Cómo me sentí al leerlo en voz alta? Valoramos la poesía como una forma bella de expresar lo que sentimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de la poesía y la creación literaria y valora los poemas propios y de sus compañeros y la poesía boliviana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce el verso, la estrofa y la rima e identifica la comparación y la personificación en un poema.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Crea un poema o copla con rima y una figura literaria y lo lee de forma expresiva.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El rincón de la poesía',
    'Lectura y creación de poemas y coplas con rima y figuras literarias, cerrando con un recital del aula.',
    'creativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "El taller de historietas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='La historieta: viñetas, globos e imágenes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra una historieta sencilla. Los estudiantes la leen y observan: ¿Cómo se cuenta la historia? ¿Qué son esos cuadros? ¿Y los globitos? ¿Qué significan los "¡pum!" y "¡zas!"? Conversamos sobre cómo la imagen y la palabra se juntan para contar. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los elementos de la HISTORIETA: las VIÑETAS (los cuadros en orden), los GLOBOS de diálogo (lo que dicen) y de pensamiento (lo que piensan), las ONOMATOPEYAS (palabras de sonidos: ¡pum!, ¡crash!) y el cartel del narrador. Vemos que las viñetas van en SECUENCIA (orden de las acciones) y que las caras muestran emociones. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En "El taller de historietas", cada estudiante crea una historieta breve de 4 a 6 viñetas con inicio, desarrollo y final, sobre una historia de su comunidad o invención propia. Usan globos de diálogo y al menos una onomatopeya. Compartimos las historietas en una galería del aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Recorremos la galería de historietas. Reflexionamos: ¿Qué aprendí sobre la historieta? ¿Cómo lo aprendí al crearla? ¿Qué fue más difícil: el dibujo o el diálogo? ¿Por qué la imagen ayuda a contar? Valoramos la historieta como una forma divertida de narrar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de crear historietas, valora la creatividad propia y de sus compañeros y respeta sus producciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce los elementos de la historieta (viñetas, globos, onomatopeyas) y la secuencia narrativa de las acciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Crea una historieta breve con viñetas en secuencia, globos de diálogo y onomatopeyas, con inicio, desarrollo y final.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de historietas',
    'Lectura y creación de una historieta breve con viñetas, globos de diálogo y onomatopeyas.',
    'productiva', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Exploradores del diccionario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='Ortografía, vocabulario y el diccionario';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra escribe un texto corto con errores (faltan mayúsculas, signos y hay palabras difíciles). Los estudiantes los detectan y proponen correcciones. Buscamos una palabra desconocida y preguntamos: ¿dónde podemos averiguar qué significa? Mostramos un diccionario y despertamos la curiosidad por usarlo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Repasamos el uso de MAYÚSCULAS (nombres propios e inicio de oración) y los signos de INTERROGACIÓN (¿?) y EXCLAMACIÓN (¡!). Conocemos la SÍLABA TÓNICA. Aprendemos a usar el DICCIONARIO: las palabras están en ORDEN ALFABÉTICO; buscamos por la primera letra y luego la segunda. Aprendemos los SINÓNIMOS (significan lo mismo) y los ANTÓNIMOS (significados contrarios). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Somos "Exploradores del diccionario": en una carrera por equipos, buscan palabras en el diccionario lo más rápido posible y anotan su significado. Luego cada estudiante corrige un texto colocando mayúsculas y signos, y escribe un sinónimo y un antónimo de 5 palabras. Armamos un mini-diccionario ilustrado del aula con palabras nuevas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ortografía y el diccionario? ¿Cómo lo aprendí? ¿Para qué me sirve saber buscar en el diccionario? ¿Qué palabra nueva aprendí hoy? Valoramos escribir bien y enriquecer nuestro vocabulario. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la escritura correcta y muestra interés por aprender palabras nuevas y usar el diccionario.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce el uso de mayúsculas y signos, el orden alfabético del diccionario y las nociones de sinónimo y antónimo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Busca palabras en el diccionario, corrige textos con mayúsculas y signos y usa sinónimos y antónimos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploradores del diccionario',
    'Práctica de ortografía y uso del diccionario con una carrera de búsqueda y un mini-diccionario del aula.',
    'investigativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Geometría en mi entorno"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=3 AND titulo='Geometría: figuras planas, perímetro y área';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Buscamos figuras en el aula y la escuela: ventanas, baldosas, la cancha, señales. Los estudiantes nombran las figuras y cuentan sus lados. Preguntamos: ¿cómo sabemos cuánto mide el borde de la cancha? ¿y cuánto espacio ocupa? Despertamos la noción de perímetro y área. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las RECTAS (paralelas, las que se cruzan) y los ÁNGULOS (recto, agudo, obtuso). Conocemos las FIGURAS PLANAS (triángulo, cuadrado, rectángulo, círculo) y sus lados y vértices. Aprendemos el PERÍMETRO (suma de los lados) y el ÁREA del cuadrado y el rectángulo contando cuadraditos y con la fórmula (lado × lado, largo × ancho). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Los estudiantes miden con regla o cinta espacios reales (la mesa, el aula, una huerta dibujada) y calculan su perímetro y su área. En papel cuadriculado dibujan figuras y calculan el área contando cuadraditos. Cada estudiante diseña el plano de un espacio con figuras y sus medidas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las figuras, el perímetro y el área? ¿Cómo lo aprendí midiendo? ¿En qué se diferencian el perímetro y el área? ¿Dónde se usa esto en la construcción o el campo? Compartimos lo que medimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con orden y precisión al medir y dibujar y valora la geometría en la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce rectas, ángulos y figuras planas y comprende el perímetro y el área del cuadrado y el rectángulo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Mide figuras reales y calcula su perímetro y área contando cuadraditos y con la fórmula sencilla.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Geometría en mi entorno',
    'Reconocimiento de figuras planas y cálculo de perímetro y área de espacios reales con regla y papel cuadriculado.',
    'investigativa', 4, 'mixto', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "Medimos el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=3 AND titulo='Medidas y el dinero';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos productos con etiquetas (1 kg de azúcar, 2 l de aceite) y una cinta métrica. Los estudiantes leen las medidas y conversamos: ¿cuántos gramos hay en un kilo? ¿cuántos centímetros en un metro? Mostramos monedas y billetes y planteamos una compra. Despertamos la necesidad de medir y de usar el dinero. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las unidades de LONGITUD (m, cm, km), MASA (kg, g) y CAPACIDAD (l, ml) y sus CONVERSIONES sencillas (1 m = 100 cm; 1 kg = 1.000 g; 1 l = 1.000 ml). Repasamos el TIEMPO (hora, minuto, día, semana, mes). Aprendemos a usar el DINERO boliviano: sumar precios, calcular el vuelto y resolver problemas de compra-venta. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "Medimos el mundo", los estudiantes miden longitudes, pesan objetos (si hay balanza) y miden capacidad con recipientes, y registran los datos. Montamos una "tienda" donde compran con monedas didácticas, suman precios y dan vuelto. Cada estudiante resuelve 3 problemas de medida y dinero del contexto. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las medidas y el dinero? ¿Cómo lo aprendí midiendo y comprando? ¿Cuándo uso esto en mi casa o el mercado? ¿Qué conversión me costó más? Compartimos una compra que hicimos en la tienda. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Mide con cuidado y honestidad, valora la precisión y reconoce la utilidad de la medida y el dinero en la vida diaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Conoce las unidades de longitud, masa, capacidad y tiempo y el manejo del dinero boliviano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Mide magnitudes, realiza conversiones sencillas y resuelve problemas de compra-venta con dinero.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medimos el mundo',
    'Medición real de longitud, masa y capacidad y una tienda con dinero boliviano para resolver problemas.',
    'productiva', 4, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El juego de los datos y patrones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=3 AND titulo='Datos, gráficos y patrones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Hacemos una pregunta al curso: "¿Cuál es tu fruta favorita?". Anotamos las respuestas con palitos de conteo en la pizarra. Conversamos: ¿cuál ganó? ¿cómo mostramos esto de forma clara? Despertamos la idea de organizar datos en una tabla y un gráfico. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a organizar DATOS en TABLAS de conteo y de frecuencia, y a mostrarlos en GRÁFICOS DE BARRAS y PICTOGRAMAS (dibujos que representan cantidades). Aprendemos a leerlos: ¿cuál es el mayor?, ¿el menor? Conocemos los PATRONES (secuencias que se repiten) y cómo continuarlos. Vemos la PROBABILIDAD sencilla: sucesos SEGURO, POSIBLE e IMPOSIBLE. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El juego de los datos y patrones", cada grupo hace una pequeña encuesta, organiza los datos en una tabla y construye un gráfico de barras o un pictograma, y responde preguntas sobre él. Luego completan y crean patrones numéricos y geométricos. Jugamos con un dado a predecir sucesos seguros, posibles e imposibles. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los datos, los gráficos y los patrones? ¿Cómo lo aprendí con la encuesta? ¿Para qué sirven los gráficos? ¿Dónde veo datos y patrones (deportes, calendario)? Compartimos lo que descubrimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con honestidad en la recolección de datos, colabora en el grupo y valora la utilidad de los gráficos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende las tablas y los gráficos de barras y pictogramas, los patrones y las nociones básicas de probabilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Organiza datos en tablas y gráficos, los interpreta, continúa patrones y clasifica sucesos por su probabilidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El juego de los datos y patrones',
    'Encuesta, tablas y gráficos de barras/pictogramas, patrones y nociones de probabilidad en juegos.',
    'ludica', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Mi cuerpo en movimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=3 AND titulo='Huesos, músculos y movimiento';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Hacemos movimientos: doblar el brazo, saltar, agacharnos, y tocamos nuestros huesos y músculos. Conversamos: ¿Qué nos permite movernos? ¿Por qué podemos doblar el codo pero no el hueso del brazo? ¿Qué pasa cuando apretamos el músculo? Recogemos las ideas de los estudiantes. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos el SISTEMA LOCOMOTOR: los HUESOS forman el esqueleto, que nos SOSTIENE y PROTEGE (cráneo, columna, costillas). Los MÚSCULOS se contraen y relajan para movernos. Las ARTICULACIONES (codo, rodilla) permiten doblar el cuerpo. Huesos y músculos trabajan juntos. Aprendemos a cuidar el cuerpo: buena postura, ejercicio, alimentos con calcio. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos, los estudiantes arman una silueta del cuerpo y ubican los huesos principales y algunos músculos, rotulándolos. Construyen un modelo sencillo de articulación (con cartón y un broche) para mostrar cómo se dobla. Cada estudiante elabora un cartel con consejos para cuidar huesos y músculos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los huesos, los músculos y el movimiento? ¿Cómo lo aprendí? ¿Por qué debo cuidar mi postura y hacer ejercicio? ¿Qué hábito voy a mejorar? Valoramos nuestro cuerpo y su cuidado. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el cuidado de su cuerpo y asume hábitos de buena postura, ejercicio y alimentación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende la función de los huesos, músculos y articulaciones y cómo trabajan juntos para el movimiento.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Ubica huesos y músculos en una silueta, modela una articulación y propone cuidados del cuerpo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi cuerpo en movimiento',
    'Estudio del sistema locomotor con una silueta rotulada, un modelo de articulación y cuidados del cuerpo.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Luces y sonidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=3 AND titulo='La luz y el sonido';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Jugamos con la luz: hacemos sombras con las manos y una linterna, y nos miramos en un espejo. Jugamos con el sonido: tocamos un tambor y sentimos la vibración, hacemos eco. Conversamos: ¿de dónde viene la luz? ¿cómo se hace una sombra? ¿qué pasa cuando algo suena? Despertamos la curiosidad. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos sobre la LUZ: hay fuentes naturales (el sol) y artificiales (el foco). Los cuerpos pueden ser transparentes, translúcidos u opacos; los opacos forman SOMBRAS. La luz se REFLEJA en el espejo. Aprendemos sobre el SONIDO: se produce por VIBRACIÓN y viaja por el aire; hay sonidos fuertes y suaves, agudos y graves, y existe el ECO. Cuidamos los oídos de los ruidos muy fuertes. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Realizamos experimentos: con una linterna comprobamos qué objetos dejan pasar la luz y cuáles hacen sombra, y medimos cómo cambia la sombra. Fabricamos un instrumento sencillo (un tambor con una lata, una flauta de pajita) y exploramos sonidos fuertes/suaves y agudos/graves. Cada estudiante registra sus observaciones en una ficha. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la luz y el sonido? ¿Cómo lo aprendí experimentando? ¿Cómo se forma una sombra? ¿Por qué debo cuidar mis oídos? ¿Dónde veo luz y sonido en mi vida? Valoramos la observación y la experimentación científica. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra curiosidad científica, trabaja con cuidado en los experimentos y valora el cuidado de los oídos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende las fuentes de luz, las sombras y la reflexión, y que el sonido se produce por vibración y viaja por el aire.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza experimentos con la luz y el sonido y registra sus observaciones sobre sombras y vibraciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Luces y sonidos',
    'Experimentos con la luz (sombras y reflexión) y el sonido (vibración y eco) con instrumentos sencillos.',
    'ludica', 4, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Los tesoros de la tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=3 AND titulo='El suelo y los recursos naturales de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Observamos y tocamos muestras de tierra, arena y piedras. Conversamos: ¿De qué está hecho el suelo? ¿Para qué sirve? ¿Qué cosas sacamos de la tierra? Los estudiantes nombran productos y minerales que conocen. Despertamos el interés por el suelo y los recursos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que el SUELO tiene capas y sirve para que crezcan las plantas y vivan muchos seres. Hay distintos tipos (arenoso, arcilloso, fértil). Conocemos las ROCAS y los MINERALES. Aprendemos los RECURSOS NATURALES de Bolivia: RENOVABLES (agua, bosques, suelo) y NO RENOVABLES (minerales, gas, petróleo). Aprendemos a usarlos con responsabilidad y a cuidar el suelo de la erosión y la contaminación. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos, los estudiantes hacen un experimento de capas del suelo en un frasco (tierra, arena, agua) y observan cómo se asientan. Investigan un recurso natural de Bolivia y arman una ficha (qué es, dónde está, para qué sirve, cómo cuidarlo) y la clasifican en renovable o no renovable. Armamos un mural de "Los tesoros de la tierra de Bolivia". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el suelo y los recursos naturales? ¿Cómo lo aprendí? ¿Por qué algunos recursos se pueden acabar? ¿Cómo cuido el suelo y los recursos de mi comunidad? Valoramos los recursos de la Madre Tierra y su uso responsable. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el suelo y los recursos naturales de Bolivia y asume actitudes de uso responsable y cuidado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Conoce el suelo y sus tipos, las rocas y minerales y los recursos naturales renovables y no renovables de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Experimenta con las capas del suelo e investiga y clasifica un recurso natural de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los tesoros de la tierra',
    'Experimento de las capas del suelo e investigación de los recursos naturales de Bolivia y su cuidado.',
    'investigativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "El mapa de mi Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='Bolivia: departamentos, provincias y autoridades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos el mapa de Bolivia con sus departamentos. Los estudiantes ubican dónde viven y nombran departamentos que conocen. Conversamos: ¿Quién manda en nuestra ciudad? ¿Y en el departamento? ¿Y en el país? Recogemos lo que saben sobre las autoridades. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos la DIVISIÓN POLÍTICA de Bolivia: 9 DEPARTAMENTOS con sus capitales, las PROVINCIAS y los MUNICIPIOS. Aprendemos las AUTORIDADES y qué hacen: el ALCALDE (gobierna el municipio), el GOBERNADOR (el departamento) y el PRESIDENTE (el país). Aprendemos que las autoridades se eligen por el VOTO de los ciudadanos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Entre todos armamos un gran mapa político de Bolivia: ubicamos y rotulamos los 9 departamentos y sus capitales, y señalamos el nuestro. En grupos, elaboran un cuadro de las autoridades (alcalde, gobernador, presidente) con lo que hace cada una. Cada estudiante escribe a qué municipio y departamento pertenece. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los departamentos y las autoridades de Bolivia? ¿Cómo lo aprendí? ¿Por qué es importante elegir bien a nuestras autoridades? ¿En qué departamento vivo? Valoramos conocer y participar en la organización de nuestro país. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la organización política de Bolivia y la importancia de elegir y respetar a las autoridades.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los 9 departamentos y sus capitales y las funciones del alcalde, el gobernador y el presidente.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Ubica los departamentos en el mapa y elabora un cuadro de las autoridades y sus funciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mapa de mi Bolivia',
    'Construcción de un mapa político de Bolivia con los departamentos y un cuadro de las autoridades y sus funciones.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Somos diversos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='Los pueblos y culturas del Estado Plurinacional';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿Qué idiomas se hablan en Bolivia además del castellano? ¿Conocen palabras en quechua, aymara o guaraní? ¿Cómo se visten y qué comen en distintas regiones? Los estudiantes comparten lo que saben de los pueblos de Bolivia. Despertamos el orgullo por la diversidad. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que Bolivia es un ESTADO PLURINACIONAL con muchos PUEBLOS Y CULTURAS: las naciones y pueblos indígena originario campesinos. Conocemos los IDIOMAS de Bolivia (castellano, quechua, aymara, guaraní y muchos más). Aprendemos que cada pueblo tiene sus costumbres, vestimentas, comidas y saberes. Valoramos la INTERCULTURALIDAD: convivir respetando las diferencias. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un pueblo o cultura de Bolivia y preparan un cartel con su región, idioma, vestimenta, comida y una costumbre. Hacemos una pequeña feria "Somos diversos". Cada estudiante aprende y comparte un saludo o palabra en una lengua originaria. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Recorremos la feria. Reflexionamos: ¿Qué aprendí sobre los pueblos y culturas de Bolivia? ¿Cómo lo aprendí? ¿Por qué es una riqueza ser un país diverso? ¿Cómo respeto a quienes son diferentes? Valoramos la diversidad cultural como parte de nuestra identidad. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora y respeta la diversidad de pueblos, culturas e idiomas de Bolivia y demuestra una actitud intercultural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce el carácter plurinacional de Bolivia, sus principales idiomas y la diversidad de culturas según las regiones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga y presenta un pueblo o cultura de Bolivia y aprende una palabra en una lengua originaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos diversos',
    'Investigación de los pueblos y culturas del Estado Plurinacional con una feria intercultural del aula.',
    'cultural', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Ciudadanos del Estado Plurinacional"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='El Estado boliviano y la convivencia ciudadana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿Quién hace las leyes? ¿Qué pasa cuando alguien no respeta una norma? ¿Por qué necesitamos reglas para vivir juntos? Los estudiantes dan ejemplos de normas de su casa, escuela y comunidad. Despertamos la idea del Estado y la convivencia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos qué es el ESTADO y para qué sirve. Conocemos de forma sencilla sus ÓRGANOS: EJECUTIVO (gobierna), LEGISLATIVO (hace las leyes), JUDICIAL (hace justicia) y ELECTORAL (organiza las elecciones). Aprendemos que las LEYES y la CONSTITUCIÓN son acuerdos para vivir en paz, y que los ciudadanos tienen DERECHOS y DEBERES y participan con el VOTO y el diálogo en democracia. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes relacionan cada órgano del Estado con lo que hace mediante un juego de tarjetas. Elaboran un cartel de "Derechos y deberes del buen ciudadano". Hacemos una pequeña asamblea del aula para decidir algo en común mediante el diálogo y el voto, viviendo la democracia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerrando el año, reflexionamos: ¿Qué aprendí sobre el Estado y la convivencia ciudadana? ¿Cómo lo aprendí? ¿Cómo puedo ser un buen ciudadano desde mi escuela? ¿Por qué son importantes las leyes y el respeto? Valoramos la democracia y la participación responsable. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora las leyes y la democracia, practica derechos y deberes y asume actitudes de buena convivencia ciudadana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende qué es el Estado y sus órganos de forma sencilla, y el sentido de las leyes, los derechos y los deberes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Relaciona los órganos del Estado con sus funciones y participa en una asamblea del aula con diálogo y voto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudadanos del Estado Plurinacional',
    'Estudio del Estado y sus órganos con un juego de tarjetas y una asamblea del aula para vivir la democracia.',
    'cultural', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 4 T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '4°' AND c.trimestre = 3;


-- ─────────── iteracion-2o-primaria-5grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2o — Primaria · 5° Grado · Trimestre 3 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 5° T1 y T2: narrativa, entrevista y vocabulario ·
--   múltiplos/divisores/primos, proporcionalidad y estadística ·
--   sistemas de nutrición, salud y clima/fenómenos · América (geografía,
--   civilizaciones y Bolivia en América Latina)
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
('Primaria','Comunicación y Lenguajes','5°',3,1,
 'Lee y produce textos narrativos, aplica la entrevista y la búsqueda de información para investigar, y enriquece su vocabulario con sinónimos, antónimos y el uso del diccionario, mediante la lectura y producción de textos, para fortalecer la comunicación, la investigación y la expresión escrita.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en narrativa, investigación y vocabulario. Verbo: Lee, produce y enriquece.'),
('Primaria','Comunicación y Lenguajes','5°',3,1,
 'Crea cuentos y leyendas con estructura narrativa, utiliza la entrevista y diversas fuentes para obtener información, y amplía su léxico mediante familias de palabras y el diccionario, valorando la lengua como herramienta de creación, conocimiento e identidad.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en creación narrativa y manejo de fuentes. Verbo: Crea y utiliza.'),

-- MATEMÁTICA
('Primaria','Matemática','5°',3,1,
 'Reconoce los múltiplos, divisores y números primos, aplica la proporcionalidad y el porcentaje, y organiza e interpreta datos estadísticos, en situaciones de la vida productiva y social, para fortalecer el razonamiento matemático y la resolución de problemas.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en teoría de números, proporcionalidad y estadística. Verbo: Reconoce y aplica.'),
('Primaria','Matemática','5°',3,1,
 'Aplica los múltiplos, divisores y números primos, la razón, la proporción y el porcentaje, e interpreta tablas y gráficos estadísticos, resolviendo problemas del entorno con autonomía y desarrollando el cálculo y el análisis de datos.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación de la proporcionalidad y el análisis de datos. Verbo: Aplica e interpreta.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',3,1,
 'Comprende los sistemas de nutrición del cuerpo humano, reconoce las enfermedades comunes y su prevención, y analiza el clima y los fenómenos naturales de Bolivia, para promover la salud integral y la prevención de riesgos en armonía con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante A: énfasis en nutrición, salud y clima/fenómenos. Verbo: Comprende y analiza.'),
('Primaria','Ciencias Naturales','5°',3,1,
 'Explica el funcionamiento de los sistemas de nutrición y los hábitos de salud, e investiga el clima y los fenómenos naturales de su región y la prevención de riesgos, relacionando la ciencia con el cuidado de la salud y de la naturaleza.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante B: énfasis en salud preventiva y gestión de riesgos. Verbo: Explica e investiga.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',3,1,
 'Reconoce la geografía del continente americano, valora las grandes civilizaciones de América y comprende la relación de Bolivia con sus países vecinos, para ampliar su mirada del mundo y fortalecer la identidad latinoamericana.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante A: énfasis en geografía de América, civilizaciones e integración. Verbo: Reconoce y valora.'),
('Primaria','Ciencias Sociales','5°',3,1,
 'Investiga la geografía y las civilizaciones de América y analiza la ubicación de Bolivia entre sus vecinos y la integración latinoamericana, vinculando lo nacional con lo continental para construir una identidad abierta y solidaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación continental e identidad latinoamericana. Verbo: Investiga y analiza.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','5°',3,
 'La narrativa: el cuento y la leyenda',
 'El texto narrativo literario. La estructura: inicio, nudo y desenlace. El narrador (en primera y tercera persona). Los personajes (principales y secundarios) y su caracterización. El ambiente (lugar y tiempo). La leyenda como narración tradicional que explica un origen. Lectura de cuentos y leyendas bolivianas. Planificación, escritura y revisión de un cuento o leyenda propio.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','5°',3,
 'La entrevista y la búsqueda de información',
 'La entrevista como técnica para obtener información: el entrevistador, el entrevistado y el cuestionario. La elaboración de preguntas claras (abiertas y cerradas). La encuesta sencilla. Las fuentes de información: personas, libros, textos. El registro y la organización de la información obtenida. La presentación de los resultados de una pequeña investigación.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','5°',3,
 'Enriquecemos nuestro vocabulario',
 'El significado de las palabras y el contexto. Los sinónimos (significado parecido) y los antónimos (significado contrario). Las familias de palabras (palabras que comparten una raíz: pan, panadero, panadería). Los aumentativos y diminutivos. El uso del diccionario para ampliar el vocabulario. Préstamos de las lenguas originarias en el castellano boliviano. La precisión en el uso de las palabras.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','5°',3,
 'Múltiplos, divisores y números primos',
 'Los múltiplos de un número (la tabla de multiplicar extendida). Los divisores de un número. Criterios de divisibilidad sencillos (por 2, 5 y 10). El mínimo común múltiplo (MCM) y el máximo común divisor (MCD) de forma básica. Los números primos (solo divisibles por 1 y por sí mismos) y los compuestos. La criba de Eratóstenes. Aplicación a problemas de reparto y agrupación.',
 1, 4, 'Educación productiva', ''),
('Primaria','Matemática','5°',3,
 'Proporcionalidad y porcentaje',
 'La razón como comparación entre dos cantidades. La proporción: dos razones iguales. La proporcionalidad directa: si una cantidad aumenta, la otra aumenta. La regla de tres simple directa. El porcentaje como tantos por ciento (%): cálculo del porcentaje de una cantidad (25% de 80). Aplicaciones cotidianas: descuentos, propinas, recetas, mezclas. Problemas de la economía familiar y el comercio.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','5°',3,
 'Estadística: datos, tablas y gráficos',
 'La recolección de datos mediante encuestas. La muestra. Las tablas de frecuencia. Los gráficos estadísticos: de barras, de líneas y circular (de sectores). La construcción e interpretación de gráficos. La media o promedio y la moda. La lectura crítica de datos y gráficos de la vida real (deportes, salud, población). El uso de los datos para tomar decisiones.',
 5, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',3,
 'Los sistemas de nutrición del cuerpo humano',
 'La nutrición como función vital. El sistema DIGESTIVO (transforma los alimentos), el RESPIRATORIO (toma oxígeno), el CIRCULATORIO (transporta nutrientes y oxígeno) y el EXCRETOR (elimina desechos). Cómo trabajan juntos los cuatro sistemas. Los nutrientes y la alimentación equilibrada. La importancia del agua. Hábitos saludables para cuidar el sistema digestivo y el corazón.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','5°',3,
 'La salud y las enfermedades',
 'La salud y la enfermedad. Los microbios (bacterias, virus) y cómo se transmiten algunas enfermedades. Enfermedades comunes en Bolivia y su prevención (diarreas, gripe, dengue, mal de Chagas). La importancia de las vacunas, la higiene y el agua segura. La alimentación y el ejercicio para una buena salud. Nociones de primeros auxilios. La salud comunitaria y la posta de salud.',
 3, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','5°',3,
 'El clima, los fenómenos naturales y la prevención de riesgos',
 'La diferencia entre tiempo atmosférico y clima. Los factores del clima (altitud, latitud). Los fenómenos naturales: lluvia, granizo, heladas, sequías, inundaciones, sismos. Los fenómenos en las regiones de Bolivia. Los desastres naturales y la gestión de riesgos: prevención, plan de emergencia familiar y escolar, qué hacer ante un sismo o una inundación. El cuidado del ambiente para reducir riesgos.',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',3,
 'América: geografía del continente',
 'El continente americano: América del Norte, Central y del Sur. Los países de América y sus capitales (de forma general). El relieve (cordilleras, llanuras, selvas, desiertos), los grandes ríos (Amazonas) y los climas. Los océanos que rodean América. La ubicación de Bolivia en América del Sur. El uso del mapa del continente y los puntos cardinales.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','5°',3,
 'Las grandes civilizaciones de América',
 'Las grandes civilizaciones precolombinas de América: los MAYAS (Mesoamérica: escritura, calendario, matemáticas), los AZTECAS (México: Tenochtitlan) y los INCAS (Andes: Tawantinsuyu, del que Bolivia formó parte). Sus aportes: agricultura, arquitectura, astronomía, organización. La diversidad de pueblos originarios de América ayer y hoy. El legado que pervive en nuestra cultura.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','5°',3,
 'Bolivia en América Latina: vecinos e integración',
 'Los países vecinos de Bolivia: Perú, Chile, Argentina, Paraguay y Brasil. Lo que compartimos con América Latina: historia, idiomas (español y portugués), culturas y desafíos comunes. La integración latinoamericana: el comercio, la cultura y la cooperación entre países. Los organismos de integración (de forma sencilla). La importancia de la amistad y la solidaridad entre los pueblos hermanos.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El taller del cuento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='La narrativa: el cuento y la leyenda';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra lee una leyenda boliviana y un cuento. Los estudiantes comparan: ¿En qué se parecen y en qué se diferencian? ¿Quién narra cada historia? ¿Qué explica la leyenda? Identificamos juntos los personajes, el lugar y el momento de mayor emoción. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura del texto NARRATIVO: INICIO, NUDO y DESENLACE. Conocemos al NARRADOR (en primera persona "yo" o en tercera "él/ella"), los PERSONAJES (principales y secundarios) y el AMBIENTE (lugar y tiempo). Aprendemos que la LEYENDA es una narración tradicional que explica un origen. Vemos los pasos para crear una narración: planificar, escribir y revisar. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En "El taller del cuento", cada estudiante planifica en una ficha (narrador, personajes, ambiente, conflicto, final) y escribe un cuento o una leyenda propia con inicio, nudo y desenlace. Intercambia con un compañero para mejorar, corrige y pasa en limpio su texto ilustrado. Armamos la "Antología del 5°" con todas las creaciones. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Algunos estudiantes leen su cuento. Reflexionamos: ¿Qué aprendí al crear mi narración? ¿Cómo lo aprendí? ¿Qué parte me costó más? ¿Qué sugerencia me ayudó a mejorar? Valoramos la creación literaria y las narraciones de nuestra cultura. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de la creación narrativa, valora los textos propios y de sus compañeros y aprecia las leyendas bolivianas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce la estructura narrativa, los tipos de narrador, los personajes y el ambiente, y distingue el cuento de la leyenda.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Planifica, escribe, revisa y mejora un cuento o leyenda propio con estructura, personajes y ambiente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller del cuento',
    'Creación de un cuento o leyenda propio con estructura narrativa, narrador, personajes y ambiente, en una antología del aula.',
    'creativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Reporteros investigadores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='La entrevista y la búsqueda de información';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Mostramos una entrevista (escrita o en video) a una persona de la comunidad. Los estudiantes observan: ¿Quién pregunta? ¿Quién responde? ¿Qué tipo de preguntas se hacen? Conversamos sobre cómo podemos averiguar algo preguntando a las personas que saben. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la ENTREVISTA: el ENTREVISTADOR pregunta, el ENTREVISTADO responde, y se prepara un CUESTIONARIO. Aprendemos a hacer PREGUNTAS claras: ABIERTAS (¿cómo?, ¿por qué?) y CERRADAS (sí/no). Conocemos la ENCUESTA sencilla y las FUENTES de información (personas, libros, textos). Aprendemos a REGISTRAR y ORGANIZAR la información para presentarla. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Como "Reporteros investigadores", en grupos eligen un tema de la comunidad (un oficio, una tradición, un problema) y preparan un cuestionario de 5 preguntas. Entrevistan a una persona (un compañero, un familiar o un trabajador de la escuela), registran las respuestas y organizan la información en un pequeño informe que presentan al curso. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la entrevista y la búsqueda de información? ¿Cómo lo aprendí? ¿Qué pregunta me dio la mejor respuesta? ¿Para qué me sirve saber investigar? Valoramos preguntar y escuchar a los demás como forma de aprender. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Muestra respeto y escucha activa al entrevistar y valora la información de las personas y las fuentes de su comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce la estructura de la entrevista, los tipos de preguntas y las fuentes de información.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Elabora un cuestionario, realiza una entrevista y organiza y presenta la información obtenida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Reporteros investigadores',
    'Elaboración de un cuestionario y realización de una entrevista en la comunidad con presentación de un informe.',
    'investigativa', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "El tesoro de las palabras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='Enriquecemos nuestro vocabulario';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Jugamos a decir de otra forma una palabra (bonito → lindo, hermoso) y su contrario (alto → bajo). Buscamos palabras "de la misma familia" (pan, panadero, panadería). Conversamos: ¿por qué es útil conocer muchas palabras? Despertamos el interés por enriquecer el vocabulario. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los SINÓNIMOS (significado parecido) y los ANTÓNIMOS (significado contrario). Conocemos las FAMILIAS DE PALABRAS (comparten una raíz) y los AUMENTATIVOS y DIMINUTIVOS (casa → casona, casita). Aprendemos a deducir el SIGNIFICADO por el CONTEXTO y a usar el DICCIONARIO. Conocemos PRÉSTAMOS de las lenguas originarias en el castellano boliviano (cancha, chuño). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos al "Tesoro de las palabras" por equipos: buscan sinónimos y antónimos, forman familias de palabras y crean aumentativos y diminutivos, ganando puntos. Luego cada estudiante reescribe un párrafo cambiando palabras repetidas por sinónimos para mejorarlo, y arma una ficha con una familia de palabras y 3 préstamos del quechua o aymara. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí para enriquecer mi vocabulario? ¿Cómo lo aprendí jugando? ¿Por qué usar sinónimos mejora lo que escribo? ¿Qué palabra nueva voy a usar? Valoramos la riqueza de las palabras y de las lenguas de Bolivia. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Muestra interés por enriquecer su vocabulario y valora las palabras de las lenguas originarias del castellano boliviano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Comprende los sinónimos, antónimos, familias de palabras, aumentativos y diminutivos y el significado por contexto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Usa sinónimos, antónimos y familias de palabras para mejorar un texto y consulta el diccionario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El tesoro de las palabras',
    'Juego de sinónimos, antónimos y familias de palabras para enriquecer el vocabulario y mejorar los textos.',
    'ludica', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "El club de los números"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Múltiplos, divisores y números primos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Repartimos 12 semillas en grupos iguales de distintas maneras (2, 3, 4, 6) y vemos cuáles funcionan sin que sobre. Conversamos: ¿entre qué números se puede repartir 12 exactamente? Contamos de 3 en 3 y de 4 en 4. Despertamos las ideas de divisor y múltiplo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos los MÚLTIPLOS de un número (resultan de multiplicarlo: los múltiplos de 3 son 3, 6, 9...) y los DIVISORES (lo dividen exactamente). Conocemos los criterios de DIVISIBILIDAD por 2, 5 y 10. Aprendemos el MCM y el MCD de forma básica. Distinguimos los números PRIMOS (solo divisibles por 1 y por sí mismos) de los COMPUESTOS, y usamos la criba de Eratóstenes. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El club de los números", cada grupo aplica la criba de Eratóstenes en una tabla del 1 al 100 para descubrir los primos. Resuelven retos: hallar múltiplos y divisores de varios números, usar la divisibilidad y resolver problemas de reparto y agrupación con MCM y MCD. Cada estudiante crea un reto numérico para un compañero. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre múltiplos, divisores y primos? ¿Cómo lo aprendí con la criba? ¿Para qué sirven los divisores al repartir? ¿Qué número primo me pareció interesante? Valoramos descubrir los patrones y secretos de los números. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra curiosidad y perseverancia ante los retos numéricos y comparte sus descubrimientos con el grupo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende los múltiplos y divisores, los criterios de divisibilidad y la diferencia entre números primos y compuestos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Halla múltiplos y divisores, identifica números primos con la criba y resuelve problemas con MCM y MCD básicos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El club de los números',
    'Descubrimiento de múltiplos, divisores y números primos con la criba de Eratóstenes y retos de reparto.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "Proporciones en la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Proporcionalidad y porcentaje';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Planteamos: "Si 1 pan cuesta Bs. 0,50, ¿cuánto cuestan 4 panes? ¿y 10?". Los estudiantes resuelven y notan que el precio sube en la misma proporción. Mostramos un cartel de "20% de descuento" y preguntamos qué significa. Despertamos las ideas de proporción y porcentaje. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos la RAZÓN (comparación entre dos cantidades) y la PROPORCIÓN (dos razones iguales). Conocemos la PROPORCIONALIDAD DIRECTA (si una sube, la otra sube) y la REGLA DE TRES SIMPLE directa. Aprendemos el PORCENTAJE como tantos por ciento (%) y a calcular el porcentaje de una cantidad (25% de 80 = 20). Vemos aplicaciones: descuentos, propinas y recetas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "Proporciones en la vida", cada grupo resuelve problemas reales con regla de tres (precios por cantidad, ingredientes para más personas) y calcula porcentajes (descuentos en una tienda, parte de una cantidad). Cada estudiante crea un problema de proporcionalidad o porcentaje de la economía familiar y lo resuelve. Verificamos en parejas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la proporcionalidad y el porcentaje? ¿Cómo lo aprendí? ¿Dónde veo porcentajes en la vida (descuentos, notas)? ¿Cómo me ayuda la regla de tres? Compartimos un problema útil que resolvimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora la utilidad de la proporcionalidad y el porcentaje en la vida diaria y trabaja con orden en la resolución.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la razón, la proporción, la proporcionalidad directa, la regla de tres simple y el porcentaje.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve problemas con regla de tres directa y calcula porcentajes de cantidades en contextos reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Proporciones en la vida',
    'Resolución de problemas de proporcionalidad directa con regla de tres y cálculo de porcentajes del contexto.',
    'productiva', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El juego de las estadísticas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Estadística: datos, tablas y gráficos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Planteamos una pregunta de interés del curso ("¿Cuántas horas duermes?" o "¿Cuál es tu materia favorita?") y recolectamos los datos. Los anotamos en la pizarra de forma desordenada. Conversamos: ¿cómo organizamos esto para entenderlo mejor? Despertamos la necesidad de tablas y gráficos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a recolectar DATOS con encuestas y a organizarlos en TABLAS DE FRECUENCIA. Conocemos los GRÁFICOS de BARRAS, de LÍNEAS y CIRCULAR (de sectores) y cuándo usar cada uno. Aprendemos a interpretarlos y a calcular la MEDIA o promedio (sumar y dividir) y la MODA (el dato que más se repite). Practicamos leer gráficos de la vida real de forma crítica. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El juego de las estadísticas", cada grupo realiza una encuesta, organiza los datos en una tabla y construye un gráfico de barras o circular, calcula el promedio y la moda y escribe dos conclusiones. Presentan su gráfico al curso. Cada estudiante interpreta un gráfico real (de un periódico o inventado) respondiendo preguntas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estadística? ¿Cómo lo aprendí con la encuesta? ¿Para qué sirven los gráficos y el promedio? ¿Dónde veo estadísticas en la vida real? Valoramos los datos para conocer la realidad y decidir mejor. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con honestidad en la recolección de datos, colabora en el grupo y valora la estadística para comprender la realidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la organización de datos en tablas y gráficos y el cálculo de la media y la moda.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Realiza una encuesta, organiza los datos en tabla y gráfico, calcula la media y la moda e interpreta gráficos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El juego de las estadísticas',
    'Encuesta, tablas y gráficos estadísticos con cálculo de media y moda e interpretación de datos reales.',
    'ludica', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "El viaje de los nutrientes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=3 AND titulo='Los sistemas de nutrición del cuerpo humano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Comemos un bocado de pan (o lo imaginamos) y seguimos su recorrido: ¿por dónde pasa? Respiramos hondo y sentimos el aire. Tomamos el pulso. Conversamos: ¿cómo llega el alimento y el oxígeno a todo el cuerpo? ¿qué pasa con lo que no sirve? Recogemos las ideas de los estudiantes. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los cuatro sistemas de la NUTRICIÓN y cómo trabajan juntos: el DIGESTIVO transforma los alimentos en nutrientes; el RESPIRATORIO toma el oxígeno; el CIRCULATORIO (corazón y sangre) lleva nutrientes y oxígeno a todo el cuerpo; y el EXCRETOR (riñones) elimina los desechos. Conocemos los nutrientes y la alimentación equilibrada, y la importancia del agua y los buenos hábitos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos, los estudiantes elaboran "El viaje de los nutrientes": un esquema grande con flechas que muestra cómo el alimento y el oxígeno recorren los cuatro sistemas hasta llegar a las células y cómo salen los desechos. Cada estudiante diseña un menú equilibrado y explica qué sistema cuida cada alimento. Presentamos los esquemas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas de nutrición? ¿Cómo lo aprendí? ¿Por qué los cuatro sistemas dependen unos de otros? ¿Qué hábito mejora mi nutrición? Valoramos nuestro cuerpo y el cuidado de la alimentación. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el cuidado de su cuerpo y la alimentación equilibrada y asume hábitos saludables con responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende la función de los sistemas digestivo, respiratorio, circulatorio y excretor y cómo trabajan juntos en la nutrición.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora un esquema del recorrido de los nutrientes y diseña un menú equilibrado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El viaje de los nutrientes',
    'Estudio integrado de los sistemas de nutrición con un esquema del recorrido de los nutrientes y un menú equilibrado.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Defensores de la salud"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=3 AND titulo='La salud y las enfermedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Por qué a veces nos enfermamos? ¿Qué enfermedades son comunes en nuestra zona? ¿Qué hacemos para no enfermarnos? Los estudiantes comparten experiencias y la maestra anota las enfermedades y los cuidados que mencionan. Despertamos el interés por la salud y la prevención. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos la diferencia entre SALUD y ENFERMEDAD. Conocemos los MICROBIOS (bacterias y virus) y cómo se transmiten algunas enfermedades. Estudiamos enfermedades comunes en Bolivia y su PREVENCIÓN (diarreas, gripe, dengue, mal de Chagas). Aprendemos la importancia de las VACUNAS, la HIGIENE, el agua segura, la alimentación y el ejercicio. Conocemos la posta de salud y nociones de primeros auxilios. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Defensores de la salud", cada grupo investiga una enfermedad común de Bolivia y elabora un afiche de prevención (cómo se contagia, cómo evitarla). Hacemos una campaña de salud para la escuela con mensajes (lavado de manos, vacunas, agua segura). Cada estudiante elabora su "carné de hábitos saludables" con metas personales. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la salud y las enfermedades? ¿Cómo lo aprendí? ¿Qué puedo hacer para prevenir enfermedades en mi familia? ¿Por qué son importantes las vacunas y la higiene? Valoramos el cuidado de la salud propia y comunitaria. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la salud y la prevención y asume hábitos de higiene y cuidado para sí mismo y su comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende cómo se transmiten algunas enfermedades comunes de Bolivia y las medidas de prevención y vacunación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Investiga una enfermedad común y elabora un afiche y una campaña de prevención de la salud.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Defensores de la salud',
    'Investigación de enfermedades comunes de Bolivia y una campaña escolar de prevención y hábitos saludables.',
    'productiva', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Preparados ante la naturaleza"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=3 AND titulo='El clima, los fenómenos naturales y la prevención de riesgos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos sobre el tiempo y el clima: ¿Cómo está el tiempo hoy? ¿Es igual todo el año? ¿Han vivido una granizada, una sequía o una inundación? Los estudiantes comparten experiencias de fenómenos naturales de su región. Despertamos la idea de clima y de prevención. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos la diferencia entre el TIEMPO atmosférico (de un día) y el CLIMA (durante el año), y los factores que lo afectan (altitud). Conocemos los FENÓMENOS NATURALES: lluvia, granizo, heladas, sequías, inundaciones y sismos, y cómo se dan en las regiones de Bolivia. Aprendemos la GESTIÓN DE RIESGOS: prevenir, tener un plan de emergencia familiar y escolar, y qué hacer ante un sismo o inundación. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Preparados ante la naturaleza", cada grupo elabora un plan de emergencia (para un sismo, una inundación) con los pasos a seguir y los lugares seguros, y crea un mapa de zonas seguras del aula o la escuela. Hacemos un simulacro sencillo. Cada estudiante diseña un afiche de prevención de un fenómeno natural de su región. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el clima y los fenómenos naturales? ¿Cómo lo aprendí? ¿Por qué es importante estar preparados? ¿Qué haré ante una emergencia en mi casa? Valoramos la prevención y el cuidado de la vida ante la naturaleza. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la prevención y la preparación ante los riesgos naturales y muestra responsabilidad por el cuidado de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Distingue el tiempo del clima, conoce los fenómenos naturales de Bolivia y las medidas de gestión de riesgos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora un plan de emergencia y un mapa de zonas seguras y participa en un simulacro de prevención.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Preparados ante la naturaleza',
    'Estudio del clima y los fenómenos naturales de Bolivia con un plan de emergencia, mapa de zonas seguras y simulacro.',
    'creativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "Viajamos por América"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='América: geografía del continente';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos un mapa de América y ubicamos Bolivia. Los estudiantes observan lo grande que es el continente. Conversamos: ¿Qué países conocen de América? ¿Dónde queda el Amazonas? ¿Qué océanos rodean América? Despertamos la curiosidad por el continente donde vivimos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que AMÉRICA se divide en América del NORTE, CENTRAL y del SUR, y conocemos sus países y capitales de forma general. Estudiamos el RELIEVE (cordillera de los Andes, llanuras, la selva amazónica, desiertos), los grandes RÍOS (el Amazonas) y los CLIMAS. Conocemos los OCÉANOS que rodean América y ubicamos a Bolivia en América del Sur usando los puntos cardinales. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En "Viajamos por América", cada grupo investiga una región de América (Norte, Central o Sur) y elabora una ficha con sus países, relieve, clima y un dato curioso. Ubicamos juntos los países y océanos en un gran mapa de América. Cada estudiante elige un país americano que le gustaría conocer y explica por qué. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía de América? ¿Cómo lo aprendí? ¿Cómo me ayuda conocer el continente a entender el mundo? ¿Qué país me gustaría visitar? Valoramos pertenecer a América, un continente diverso del que Bolivia forma parte. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Muestra interés por conocer América y valora la pertenencia de Bolivia a un continente diverso.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce las regiones de América, sus países, relieve, ríos, climas y océanos, y ubica a Bolivia en el continente.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga una región de América y ubica países y océanos en un mapa del continente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Viajamos por América',
    'Investigación de la geografía de América y construcción de un mapa del continente con la ubicación de Bolivia.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Los grandes pueblos de América"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='Las grandes civilizaciones de América';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Recordamos lo aprendido sobre el Tawantinsuyu y Tiwanaku. Mostramos imágenes de pirámides mayas, Tenochtitlan y Machu Picchu. Preguntamos: ¿Conocen estos lugares? ¿Quiénes los construyeron? ¿Sabían que hubo grandes civilizaciones en toda América? Despertamos el interés por nuestros antepasados americanos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos las grandes CIVILIZACIONES precolombinas de América: los MAYAS (escritura, calendario y matemáticas), los AZTECAS (México, la ciudad de Tenochtitlan) y los INCAS (los Andes, el Tawantinsuyu del que Bolivia formó parte). Conocemos sus APORTES: agricultura, arquitectura, astronomía y organización. Valoramos la diversidad de pueblos originarios de América de ayer y de hoy. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una civilización (maya, azteca o inca) y elaboran un cartel con su ubicación, sus aportes y una construcción famosa. Montamos una galería "Los grandes pueblos de América". Cada estudiante identifica un aporte de estas civilizaciones que aún usamos hoy (alimentos, conocimientos). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Recorremos la galería. Reflexionamos: ¿Qué aprendí sobre las civilizaciones de América? ¿Cómo lo aprendí? ¿Qué aporte me parece más admirable? ¿Cómo pervive ese legado en nuestra cultura? Valoramos la sabiduría de los pueblos originarios de América. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora el legado de las civilizaciones originarias de América y siente orgullo por la herencia cultural compartida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce las civilizaciones maya, azteca e inca, su ubicación y sus principales aportes a la humanidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga y presenta una civilización americana e identifica aportes que pervive en la actualidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los grandes pueblos de América',
    'Investigación de las civilizaciones maya, azteca e inca y sus aportes en una galería del aula.',
    'cultural', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Bolivia y sus vecinos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='Bolivia en América Latina: vecinos e integración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'En el mapa, ubicamos los países que rodean a Bolivia. Los estudiantes los nombran y conversamos: ¿Tienen familiares o conocen personas de países vecinos? ¿Qué cosas compartimos con ellos (comidas, música, idioma)? Despertamos la idea de los pueblos hermanos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los PAÍSES VECINOS de Bolivia: Perú, Chile, Argentina, Paraguay y Brasil. Conocemos lo que COMPARTIMOS con América Latina: historia, idiomas (español y portugués), culturas y desafíos comunes. Aprendemos sobre la INTEGRACIÓN latinoamericana: el comercio, la cultura y la cooperación entre países, y los organismos de integración de forma sencilla. Valoramos la amistad entre los pueblos hermanos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, cada uno investiga un país vecino de Bolivia y elabora una ficha (capital, idioma, una comida, una costumbre y qué compartimos con él). Armamos un mapa de Bolivia y sus vecinos con las fichas. Cada estudiante escribe un mensaje de amistad y cooperación a los pueblos hermanos de Latinoamérica. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerrando el año, reflexionamos: ¿Qué aprendí sobre Bolivia y sus vecinos? ¿Cómo lo aprendí? ¿Por qué es bueno que los países cooperen? ¿Qué compartimos con los pueblos hermanos? Valoramos la integración y la solidaridad latinoamericana. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la amistad, la cooperación y la integración con los pueblos hermanos de América Latina.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los países vecinos de Bolivia, lo que compartimos con América Latina y el sentido de la integración.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga un país vecino y elabora un mapa de Bolivia y sus vecinos con lo que compartimos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia y sus vecinos',
    'Investigación de los países vecinos de Bolivia y la integración latinoamericana con un mapa de los pueblos hermanos.',
    'investigativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 5 T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '5°' AND c.trimestre = 3;


-- ─────────── iteracion-2p-primaria-6grado-trim3.sql ───────────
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


-- ─────────── iteracion-2q-primaria-1grado-trim3.sql ───────────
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


-- ─────────── iteracion-2r-primaria-2grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2r — Primaria · 2° Grado · Trimestre 3 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- CIERRE DE 2° — y de toda la PRIMARIA en el catálogo:
--   poesía/rimas, texto instructivo y comprensión lectora ·
--   números hasta 1.000, multiplicación (tablas) y la división como reparto ·
--   el cuerpo y la salud, la materia y el cuidado del medio ambiente ·
--   el municipio y los servicios, el tiempo histórico y la diversidad cultural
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
('Primaria','Comunicación y Lenguajes','2°',3,1,
 'Disfruta y crea poemas y rimas, comprende y produce textos instructivos sencillos y lee comprensivamente textos breves, mediante la lectura y la escritura creativa, para consolidar la comunicación oral y escrita al concluir el segundo grado.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en poesía, texto instructivo y comprensión lectora. Verbo: Disfruta, comprende y produce.'),
('Primaria','Comunicación y Lenguajes','2°',3,1,
 'Recita y crea poemas y rimas, sigue y escribe instrucciones sencillas y comprende textos cortos respondiendo preguntas, valorando la lengua como medio de comunicación, creación y disfrute.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en creación lúdica y comprensión de instrucciones y textos. Verbo: Recita y comprende.'),

-- MATEMÁTICA
('Primaria','Matemática','2°',3,1,
 'Cuenta, lee y escribe números hasta 1.000, afianza la multiplicación con las tablas y comprende la división como reparto, aplicándolos a situaciones cotidianas, para consolidar el razonamiento matemático del segundo grado.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en números hasta 1.000, multiplicación y división. Verbo: Cuenta y comprende.'),
('Primaria','Matemática','2°',3,1,
 'Maneja los números hasta 1.000, multiplica con las tablas del 2 al 5 y reparte en partes iguales (división), resolviendo problemas de la vida diaria con material concreto y desarrollando el pensamiento lógico-matemático.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación de la multiplicación y el reparto. Verbo: Maneja y reparte.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','2°',3,1,
 'Reconoce las partes y el cuidado del cuerpo, identifica la materia y sus estados, y practica el cuidado del medio ambiente, a través de la observación y la experiencia, para valorar la salud y la naturaleza en armonía con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante A: énfasis en el cuerpo y la salud, la materia y el medio ambiente. Verbo: Reconoce e identifica.'),
('Primaria','Ciencias Naturales','2°',3,1,
 'Cuida su cuerpo y su salud, observa la materia y sus cambios sencillos, y participa en acciones de cuidado del medio ambiente, relacionando la salud y el cuidado de la naturaleza con el bienestar de la comunidad.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante B: énfasis en autocuidado y cuidado del entorno. Verbo: Cuida y participa.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','2°',3,1,
 'Reconoce el municipio y sus servicios, comprende el paso del tiempo y la historia de su comunidad, y valora la diversidad cultural de Bolivia, para fortalecer la identidad, la pertenencia y la convivencia con valores sociocomunitarios.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en municipio, tiempo histórico y diversidad cultural. Verbo: Reconoce y valora.'),
('Primaria','Ciencias Sociales','2°',3,1,
 'Identifica los servicios del municipio, comprende cómo cambia la comunidad con el tiempo y reconoce la diversidad cultural de Bolivia, asumiendo orgullo por su identidad y respeto por la diversidad de su país.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante B: énfasis en servicios, cambio histórico e identidad cultural. Verbo: Identifica y reconoce.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','2°',3,
 'Poemas y rimas',
 'La poesía para niños: el verso y la estrofa de forma sencilla. Las palabras que riman. El ritmo y la repetición. Las adivinanzas y los trabalenguas. La recitación con entonación y gestos. La creación de rimas y versos sencillos sobre la naturaleza, los animales y la familia. El disfrute de la sonoridad de las palabras y la poesía boliviana para niños.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','2°',3,
 'El texto instructivo: seguir y dar instrucciones',
 'El texto instructivo: para qué sirve (recetas, reglas de juego, manualidades). Sus partes: título, materiales y pasos en orden. Los verbos de acción (corta, pega, mezcla). La importancia del orden de los pasos. Seguir instrucciones sencillas para hacer algo. Escribir instrucciones cortas y claras de una actividad conocida.',
 3, 4, 'Educación productiva', ''),
('Primaria','Comunicación y Lenguajes','2°',3,
 'Comprensión lectora de textos breves',
 'Lectura de textos breves narrativos e informativos (5 a 8 oraciones). Las estrategias de comprensión: antes (predecir), durante (preguntarse) y después (resumir). La idea principal del texto. Las preguntas literales (¿qué dice?) e inferenciales (¿por qué?). El vocabulario nuevo según el contexto. La lectura en voz alta con fluidez y la recomendación de textos.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','2°',3,
 'Números hasta 1.000',
 'Conteo, lectura y escritura de números hasta 1.000. El valor posicional: centena (C), decena (D) y unidad (U). Descomposición: 345 = 300 + 40 + 5. Conteo de 100 en 100 y de 10 en 10. Comparación y orden de números hasta 1.000. El número anterior y el siguiente. Uso de los números grandes en la vida diaria (precios, distancias, cantidades).',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','2°',3,
 'La multiplicación y las tablas',
 'La multiplicación como suma de grupos iguales (repaso). Construcción y memorización de las tablas del 2, 3, 4 y 5. La propiedad conmutativa (3 × 4 = 4 × 3). Los arreglos rectangulares (filas y columnas). La multiplicación por 10. Resolución de problemas sencillos de grupos iguales del contexto familiar y productivo.',
 3, 4, 'Educación productiva', ''),
('Primaria','Matemática','2°',3,
 'La división como reparto',
 'La división como repartir en partes iguales (reparto equitativo). El reparto con material concreto. La relación entre la multiplicación y la división (operaciones contrarias). El reparto exacto y lo que sobra (residuo de forma sencilla). Resolución de problemas cotidianos de reparto justo (caramelos, frutas, materiales) en la familia y la comunidad (el ayni).',
 5, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','2°',3,
 'Mi cuerpo y mi salud',
 'Las partes del cuerpo y su cuidado. Los órganos de los sentidos (repaso) y su protección. La higiene personal: baño, lavado de manos y de dientes. La alimentación saludable y el ejercicio. El descanso y el sueño. La prevención de enfermedades comunes. El respeto y cuidado del propio cuerpo y el de los demás.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','2°',3,
 'La materia y sus estados',
 'La materia: todo lo que ocupa un lugar (lo que vemos y tocamos). Los estados de la materia: sólido (forma fija), líquido (toma la forma del recipiente) y gaseoso (el aire). Ejemplos del entorno de cada estado. Los cambios sencillos: el hielo se derrite, el agua se evapora. La observación de la materia en la vida cotidiana (la cocina, el clima).',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','2°',3,
 'Cuidamos el medio ambiente',
 'El medio ambiente: las plantas, los animales, el agua, el aire y el suelo que nos rodean. Los problemas: la basura y la contaminación. Las acciones de cuidado: no botar basura, separar los residuos, no desperdiciar el agua, cuidar las plantas y los animales. Las 3R de forma sencilla (reducir, reutilizar, reciclar). El amor y respeto por la Madre Tierra.',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','2°',3,
 'El municipio y sus servicios',
 'El municipio: el lugar donde vivimos con sus barrios o comunidades. Las autoridades del municipio (el alcalde) de forma sencilla. Los servicios que recibimos: agua potable, recojo de basura, alumbrado, mercado, posta de salud, escuela. Quiénes cuidan estos servicios. El cuidado de los bienes y servicios que son de todos. La participación de la comunidad.',
 1, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','2°',3,
 'El tiempo y la historia de mi comunidad',
 'El paso del tiempo en la comunidad: cómo era antes y cómo es ahora. Las fuentes de la historia: las fotos antiguas, los objetos viejos y los relatos de los abuelos. Los cambios en las casas, las calles y las costumbres. La historia de cómo se fundó la comunidad o el barrio. El valor de la memoria de los mayores. La línea de tiempo sencilla de la comunidad.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','2°',3,
 'La diversidad cultural de Bolivia',
 'Bolivia, un país de muchos pueblos y culturas. Los idiomas que se hablan (castellano, quechua, aymara, guaraní y otros). Las costumbres, comidas, vestimentas y danzas de las distintas regiones. El respeto a las diferencias entre las personas y los pueblos. La interculturalidad: convivir y aprender unos de otros. El orgullo por la riqueza cultural de nuestro país.',
 5, 4, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "Pequeños poetas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='Poemas y rimas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra recita con alegría poemas y rimas bolivianas para niños. Los estudiantes escuchan y descubren las palabras que riman. Jugamos a decir adivinanzas y un trabalenguas. Conversamos: ¿qué palabras suenan parecido? ¿qué sentimos al escuchar el poema? Despertamos el gusto por la poesía. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que la POESÍA se escribe en VERSOS (cada línea) y ESTROFAS (grupos de versos), y que muchas veces tiene RIMA (palabras que suenan parecido al final) y RITMO. Conocemos las ADIVINANZAS y los TRABALENGUAS. Buscamos juntos palabras que riman y leemos un poema marcando su ritmo con palmadas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Como "Pequeños poetas", cada estudiante crea una rima o un poema corto (2 o 3 versos) sobre un animal, la naturaleza o su familia, usando palabras que riman, y lo ilustra. Memoriza y recita un poema con entonación y gestos. Hacemos un "recital de poesía" y un mural con los poemas del aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los poemas y las rimas? ¿Cómo lo aprendí? ¿Pude crear mi propia rima? ¿Qué poema me gustó más? Valoramos la poesía como una forma bonita de jugar con las palabras y expresar lo que sentimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de la poesía y las rimas, participa con alegría en el recital y valora los poemas de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce el verso, la rima y el ritmo y los textos lúdicos (poema, adivinanza, trabalenguas).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Crea una rima o poema corto con palabras que riman y lo recita con entonación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Pequeños poetas',
    'Creación y recitación de poemas y rimas sencillas con un recital y un mural de poesía del aula.',
    'creativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Manos a la obra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='El texto instructivo: seguir y dar instrucciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra trae las instrucciones de una manualidad sencilla y las seguimos juntos paso a paso. Los estudiantes notan qué pasa si cambiamos el orden de los pasos. Conversamos: ¿para qué sirven las instrucciones? ¿dónde las usamos? Despertamos la idea del texto instructivo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que el TEXTO INSTRUCTIVO nos enseña a hacer algo (una receta, un juego, una manualidad). Tiene TÍTULO, los MATERIALES que necesitamos y los PASOS en ORDEN. Los pasos usan VERBOS DE ACCIÓN (corta, pega, dobla). Aprendemos que el orden de los pasos es muy importante para que salga bien. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Manos a la obra: seguimos un instructivo para hacer una manualidad sencilla (un títere, un barquito de papel). Luego cada estudiante escribe las instrucciones de algo que sabe hacer (un juego, una merienda) con título, materiales y pasos numerados con verbos de acción, y las ilustra. Intercambiamos instructivos y los seguimos para comprobar si son claros. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre seguir y dar instrucciones? ¿Cómo lo aprendí? ¿Por qué es importante el orden de los pasos? ¿Dónde uso instrucciones en mi vida? Valoramos escribir con claridad para que los demás nos entiendan. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la escritura clara y ordenada para ayudar a otros y sigue las instrucciones con atención y respeto.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce las partes del texto instructivo (título, materiales, pasos) y los verbos de acción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Sigue instrucciones sencillas y escribe un texto instructivo con pasos ordenados y verbos de acción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Manos a la obra',
    'Seguimiento de un instructivo en una manualidad y escritura de instrucciones propias con pasos ordenados.',
    'productiva', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Exploradores de textos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='Comprensión lectora de textos breves';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra un texto breve y pregunta: "¿De qué creen que trata?". Leemos juntos y luego en parejas. Los estudiantes subrayan lo que les parece más importante. Conversamos sobre lo que entendieron y comparamos lo que subrayó cada uno. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos a COMPRENDER mejor un texto en tres momentos: ANTES (predecir de qué trata mirando el título y las imágenes), DURANTE (preguntarse qué dice y qué significan las palabras nuevas) y DESPUÉS (decir la IDEA PRINCIPAL y resumir). Distinguimos las preguntas LITERALES (¿qué dice?) de las INFERENCIALES (¿por qué crees que...?). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Como "Exploradores de textos", cada estudiante lee un texto breve y responde preguntas literales e inferenciales y dice cuál es la idea principal. En grupos, comparan respuestas y elaboran un "cartel del texto" con el título, la idea principal y un dibujo. Recomiendan a la clase el texto que más les gustó. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos al cerrar el grado: ¿Qué aprendí para comprender mejor lo que leo? ¿Cómo lo aprendí? ¿Qué estrategia me ayuda más? ¿Me gusta leer? Valoramos la lectura como una forma de aprender y disfrutar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Muestra interés y gusto por leer y comprender, y respeta las interpretaciones de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce las estrategias de comprensión (antes, durante y después) e identifica la idea principal de un texto breve.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Lee un texto breve y responde preguntas literales e inferenciales expresando la idea principal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploradores de textos',
    'Lectura comprensiva de textos breves con estrategias e identificación de la idea principal y un cartel del texto.',
    'investigativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "El reino de los mil"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Números hasta 1.000';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Con material de base 10 (unidades, barras de 10 y placas de 100) formamos números grandes. Los estudiantes arman cantidades como 245 y cuentan cuántas centenas, decenas y unidades tienen. Conversamos: ¿cuántas decenas hay en 100? ¿y cuántas centenas en 1.000? Despertamos la idea de la centena. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a leer y escribir números hasta 1.000 y el VALOR POSICIONAL: CENTENA (C), DECENA (D) y UNIDAD (U). Descomponemos: 345 = 300 + 40 + 5. Contamos de 100 en 100 y de 10 en 10. Comparamos y ordenamos números (mayor, menor, igual) y decimos el anterior y el siguiente. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El reino de los mil", los estudiantes forman números con base 10 y los escriben, los descomponen en C, D y U y los representan en un tablero de valor posicional. En parejas comparan números y los ordenan. Cada estudiante escribe 5 números de su entorno (precios, cantidades) y los descompone. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números hasta 1.000? ¿Cómo lo aprendí con el material? ¿Para qué sirve saber el valor de cada cifra? ¿Dónde veo números grandes en mi vida? Valoramos lo que aprendimos a contar y descomponer. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con interés y confianza en el trabajo con números y comparte sus formas de resolver.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Lee, escribe, descompone, compara y ordena números hasta 1.000 según el valor posicional (C, D, U).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Representa, descompone y ordena números hasta 1.000 con material de base 10 y el tablero posicional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El reino de los mil',
    'Lectura, escritura, descomposición y orden de números hasta 1.000 con material de base 10 y valor posicional.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "La fiesta de las tablas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='La multiplicación y las tablas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Formamos grupos iguales con semillas: "4 grupos de 3, ¿cuántas hay?". Contamos de 3 en 3. Hacemos arreglos en filas y columnas y descubrimos que contar grupos iguales es multiplicar. Conversamos: ¿hay una forma rápida de saber el total? Despertamos el repaso de la multiplicación. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Repasamos que MULTIPLICAR es sumar GRUPOS IGUALES (4 × 3 = 3 + 3 + 3 + 3). Construimos y memorizamos las TABLAS del 2, 3, 4 y 5 contando y con arreglos rectangulares. Aprendemos la propiedad CONMUTATIVA (3 × 4 = 4 × 3) y la multiplicación por 10. Vemos cómo las tablas nos ayudan a calcular más rápido. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "La fiesta de las tablas", los estudiantes construyen carteles de las tablas del 2 al 5 con dibujos de arreglos. Jugamos con tarjetas y juegos de tablas (bingo, dominó de multiplicación). Cada estudiante resuelve problemas sencillos de grupos iguales y crea uno de su entorno (bolsas, cajas). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la multiplicación y las tablas? ¿Cómo lo aprendí jugando? ¿Por qué multiplicar es más rápido que sumar muchas veces? ¿Qué tabla me gustó más? Valoramos las tablas como una herramienta útil. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con entusiasmo en los juegos de tablas, muestra perseverancia y colabora con sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la multiplicación como grupos iguales, las tablas del 2 al 5 y la propiedad conmutativa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Construye y usa las tablas del 2 al 5 con arreglos y resuelve problemas sencillos de grupos iguales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fiesta de las tablas',
    'Construcción y memorización de las tablas del 2 al 5 con arreglos y juegos, y problemas de grupos iguales.',
    'ludica', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El reparto justo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='La división como reparto';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Repartimos material: "Tenemos 12 caramelos para 4 niños en partes iguales. ¿Cuántos le tocan a cada uno?". Los estudiantes reparten físicamente formando grupos iguales y cuentan. Probamos con otras cantidades y vemos qué pasa cuando sobra algo. Despertamos la idea del reparto equitativo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos que REPARTIR EN PARTES IGUALES es la DIVISIÓN. Aprendemos que es lo CONTRARIO de la multiplicación (si 4 × 3 = 12, entonces 12 repartido entre 4 es 3). Vemos el reparto EXACTO (no sobra nada) y cuando SOBRA algo (residuo, de forma sencilla). Relacionamos el reparto justo con valores de nuestra comunidad como el ayni. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El reparto justo", en parejas resuelven problemas de reparto con material concreto (repartir frutas, panes, materiales) y dibujan cómo quedó el reparto. Cada estudiante inventa un problema de reparto de su casa (entre hermanos, en una fiesta) y lo resuelve. Conversamos sobre repartir con justicia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre repartir en partes iguales? ¿Cómo lo aprendí? ¿Por qué es importante repartir con justicia? ¿Cuándo reparto cosas en mi casa? Valoramos el reparto justo como un valor de nuestra comunidad. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora el reparto justo como práctica de equidad y muestra esfuerzo y colaboración al resolver.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la división como reparto en partes iguales y su relación contraria con la multiplicación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve repartos en partes iguales con material concreto y problemas cotidianos de reparto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El reparto justo',
    'La división como reparto en partes iguales con material concreto y problemas cotidianos de reparto justo.',
    'productiva', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Mi cuerpo, mi tesoro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=3 AND titulo='Mi cuerpo y mi salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Jugamos a "Simón dice" señalando partes del cuerpo y los sentidos. Conversamos: ¿Cómo cuidamos nuestro cuerpo? ¿Qué hacemos para no enfermarnos? Los estudiantes comparten sus hábitos de higiene y cuidado. Despertamos el interés por cuidar el cuerpo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Repasamos las partes del cuerpo y los órganos de los SENTIDOS y cómo protegerlos. Aprendemos los hábitos de SALUD: la HIGIENE (baño, lavado de manos y de dientes), la ALIMENTACIÓN saludable, el EJERCICIO y el DESCANSO. Aprendemos a prevenir enfermedades comunes y a respetar y cuidar nuestro cuerpo y el de los demás. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Cada estudiante elabora su "afiche del cuidado del cuerpo" con sus hábitos saludables (lavarse las manos y los dientes, comer sano, dormir, jugar). En grupos representan situaciones de buen cuidado del cuerpo. Elaboramos juntos los "acuerdos de higiene y salud" del aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre cuidar mi cuerpo y mi salud? ¿Cómo lo aprendí? ¿Qué hábito voy a mejorar? ¿Por qué es importante la higiene? Valoramos nuestro cuerpo como un tesoro que debemos cuidar cada día. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora y cuida su cuerpo y su salud y practica hábitos de higiene y alimentación saludable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce las partes del cuerpo, los sentidos y los hábitos de higiene, alimentación, ejercicio y descanso.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora un afiche de hábitos saludables y participa en los acuerdos de higiene y salud del aula.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi cuerpo, mi tesoro',
    'Repaso del cuerpo y los sentidos y hábitos de salud e higiene con un afiche y los acuerdos del aula.',
    'productiva', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Sólido, líquido y gaseoso"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=3 AND titulo='La materia y sus estados';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos una piedra, agua en un vaso y un globo inflado. Los estudiantes los tocan y describen: ¿cuál tiene forma fija?, ¿cuál toma la forma del vaso?, ¿qué hay en el globo? Conversamos sobre las diferencias. Despertamos la idea de los estados de la materia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la MATERIA es todo lo que ocupa un lugar (lo que vemos y tocamos) y que tiene 3 ESTADOS: SÓLIDO (forma fija, como la piedra), LÍQUIDO (toma la forma del recipiente, como el agua) y GASEOSO (como el aire). Damos ejemplos de cada estado del entorno. Aprendemos cambios sencillos: el hielo se derrite, el agua se evapora con el calor. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos, los estudiantes clasifican objetos y sustancias en una tabla de 3 columnas (sólido, líquido, gaseoso). Hacemos experimentos sencillos: ponemos un hielo al sol y observamos cómo se derrite, y vertimos agua en distintos recipientes para ver que cambia de forma. Cada estudiante registra con dibujos lo que observó. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la materia y sus estados? ¿Cómo lo aprendí experimentando? ¿Dónde veo sólidos, líquidos y gases en mi casa? ¿Qué hace que el hielo se derrita? Valoramos observar la materia que nos rodea. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Muestra curiosidad y cuidado al observar y experimentar con la materia de su entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce los tres estados de la materia (sólido, líquido y gaseoso) y los cambios sencillos por el calor.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Clasifica objetos según su estado y realiza experimentos sencillos sobre los cambios de la materia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sólido, líquido y gaseoso',
    'Clasificación de la materia por su estado y experimentos sencillos sobre los cambios por el calor.',
    'investigativa', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Guardianes de la Tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=3 AND titulo='Cuidamos el medio ambiente';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Observamos el patio o imágenes del entorno: ¿hay basura?, ¿está limpio el lugar? Conversamos cómo nos sentimos en un lugar limpio y en uno sucio. Los estudiantes cuentan qué hacen con la basura en su casa. Despertamos el deseo de cuidar el medio ambiente. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que el MEDIO AMBIENTE son las plantas, los animales, el agua, el aire y el suelo que nos rodean, y que debemos cuidarlos. Conocemos problemas como la BASURA y la contaminación. Aprendemos acciones de cuidado: no botar basura, separar los residuos, no desperdiciar el agua y cuidar plantas y animales. Conocemos las 3R: reducir, reutilizar y reciclar. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Guardianes de la Tierra", decoramos cajas para separar la basura (papel, plástico, orgánico) y hacemos una limpieza del aula o el patio. Cada estudiante reutiliza un material para crear algo útil. Elaboramos carteles con mensajes para cuidar el medio ambiente y los colocamos en la escuela. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Cerrando el segundo grado, reflexionamos: ¿Qué aprendí sobre cuidar el medio ambiente? ¿Cómo lo aprendí? ¿Qué haré para cuidar la naturaleza? ¿Cómo enseño a mi familia a reciclar? Nos comprometemos como guardianes de la Madre Tierra. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el medio ambiente y asume actitudes de cuidado y respeto por la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce los elementos del medio ambiente y las acciones de cuidado, incluidas las 3R.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Participa en la separación de residuos, reutiliza un material y elabora mensajes de cuidado ambiental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Guardianes de la Tierra',
    'Acciones de cuidado del medio ambiente: separar residuos, reutilizar materiales y mensajes ecológicos.',
    'productiva', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "Mi municipio nos cuida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='El municipio y sus servicios';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿De dónde viene el agua de nuestra casa? ¿Quién recoge la basura? ¿Quién arregla las calles? Los estudiantes cuentan los servicios que conocen. Mostramos imágenes de servicios del municipio (agua, basura, mercado, posta). Despertamos la idea del municipio que nos cuida. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que el MUNICIPIO es el lugar donde vivimos con sus barrios y comunidades, y que tiene una autoridad: el ALCALDE. Conocemos los SERVICIOS que recibimos: agua potable, recojo de basura, alumbrado, mercado, posta de salud y escuela. Aprendemos que estos servicios son de todos y debemos cuidarlos, y que la comunidad participa para mejorarlos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un cartel de un servicio del municipio (de dónde viene, para qué sirve, cómo lo cuidamos). Armamos un mapa sencillo del municipio o barrio con sus servicios (mercado, posta, escuela, plaza). Cada estudiante dibuja un servicio que usa su familia y cómo lo cuida. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el municipio y sus servicios? ¿Cómo lo aprendí? ¿Por qué debemos cuidar los servicios que son de todos? ¿Qué servicio es más importante para mi familia? Valoramos los servicios de la comunidad y su cuidado. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora los servicios del municipio como bienes de todos y asume actitudes de cuidado y participación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce el municipio, la autoridad del alcalde y los principales servicios que presta a la comunidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa los servicios del municipio en un cartel y un mapa sencillo y explica cómo cuidarlos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi municipio nos cuida',
    'Reconocimiento del municipio y sus servicios con un mapa del barrio y carteles de cuidado de lo público.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Antes y ahora en mi comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='El tiempo y la historia de mi comunidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos una foto antigua de una ciudad o comunidad boliviana y una actual. Los estudiantes comparan: ¿qué cambió?, ¿qué sigue igual? Conversamos: ¿cómo era la comunidad cuando tus abuelos eran niños? Recogemos lo que saben sobre el pasado de su comunidad. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que las comunidades CAMBIAN con el TIEMPO: antes las casas, las calles y las costumbres eran distintas. Para conocer el pasado usamos FUENTES: las FOTOS antiguas, los OBJETOS viejos y los RELATOS de los abuelos. Aprendemos cómo se fundó nuestra comunidad o barrio y el valor de la memoria de las personas mayores. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada estudiante, con ayuda de su familia, recoge un dato o una foto de cómo era antes su comunidad y lo comparte. Elaboramos un cuadro de "Antes y ahora" con dibujos (las casas, los juegos, el transporte). Armamos una línea de tiempo sencilla de la comunidad con los datos recogidos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la historia de mi comunidad? ¿Cómo lo aprendí? ¿Qué fue lo que más me sorprendió del pasado? ¿Por qué es importante escuchar a los abuelos? Valoramos la memoria de los mayores y la historia de nuestra comunidad. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la historia de su comunidad y aprecia la memoria y los relatos de las personas mayores.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende que la comunidad cambia con el tiempo y reconoce las fuentes de la historia (fotos, objetos, relatos).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Recoge un testimonio o fuente del pasado y elabora un cuadro de antes y ahora y una línea de tiempo sencilla.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Antes y ahora en mi comunidad',
    'Indagación de la historia de la comunidad con fuentes, un cuadro de antes y ahora y una línea de tiempo.',
    'cultural', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Bolivia, muchos colores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='La diversidad cultural de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de personas, danzas, comidas y vestimentas de distintas regiones de Bolivia. Los estudiantes observan la variedad y comentan. Conversamos: ¿qué idiomas conocen además del castellano? ¿qué comidas o fiestas distintas conocen? Despertamos el orgullo por la diversidad. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que Bolivia es un país de MUCHOS PUEBLOS Y CULTURAS. Se hablan varios IDIOMAS (castellano, quechua, aymara, guaraní y otros). Cada región tiene sus COSTUMBRES, comidas, vestimentas y danzas. Aprendemos el RESPETO a las diferencias y la INTERCULTURALIDAD: convivir y aprender unos de otros. La diversidad es una riqueza de la que estamos orgullosos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Hacemos el mural "Bolivia, muchos colores": cada estudiante dibuja o aporta un elemento de la diversidad boliviana (una danza, una comida, un traje, una palabra en lengua originaria). Cada uno aprende y comparte un saludo en quechua, aymara o guaraní. Armamos el mural colectivo de la Bolivia diversa. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerrando el segundo grado, reflexionamos: ¿Qué aprendí sobre la diversidad de Bolivia? ¿Cómo lo aprendí? ¿Por qué es lindo que Bolivia tenga muchas culturas? ¿Cómo respeto a quienes son diferentes? Valoramos la riqueza cultural de nuestro país con orgullo y respeto. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora y respeta la diversidad de pueblos, culturas e idiomas de Bolivia y muestra orgullo por su país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce la diversidad de pueblos, idiomas y costumbres de Bolivia y el valor de la interculturalidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa un elemento de la diversidad cultural de Bolivia y aprende un saludo en una lengua originaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia, muchos colores',
    'Valoración de la diversidad cultural de Bolivia con un mural colectivo y saludos en lenguas originarias.',
    'cultural', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 2 T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '2°' AND c.trimestre = 3;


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

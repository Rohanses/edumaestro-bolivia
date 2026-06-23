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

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

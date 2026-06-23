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

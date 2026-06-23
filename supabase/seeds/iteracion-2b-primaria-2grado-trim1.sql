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

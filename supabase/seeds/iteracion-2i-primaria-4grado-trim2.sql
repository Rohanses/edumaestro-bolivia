-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2i — Primaria · 4° Grado · Trimestre 2 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 4° T1: textos instructivo/descriptivo, oración y cuento ·
--   multiplicación 2×2, división y fracciones · seres vivos, plantas y
--   ecosistemas · Conquista, Colonia/resistencias e Independencia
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
('Primaria','Comunicación y Lenguajes','4°',2,1,
 'Comprende y produce textos instructivos y descriptivos del entorno boliviano, reconoce la oración y las clases de palabras como herramientas para escribir con claridad, y crea cuentos propios con estructura narrativa, para fortalecer la expresión escrita y la comunicación en la vida escolar y comunitaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en producción textual y reflexión gramatical. Verbo: Comprende y produce.'),
('Primaria','Comunicación y Lenguajes','4°',2,1,
 'Analiza la estructura de textos instructivos, descriptivos y narrativos, aplica las clases de palabras y la concordancia en la oración, y se expresa por escrito mediante la creación de cuentos con personajes, escenario y conflicto, valorando la lengua como medio de creación e identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis estructural y creación literaria. Verbo: Analiza y se expresa.'),

-- MATEMÁTICA
('Primaria','Matemática','4°',2,1,
 'Resuelve multiplicaciones de dos cifras y divisiones con divisor de una cifra, comprende la fracción como parte de un todo y sus primeros decimales, aplicándolos a situaciones de reparto, comercio y economía familiar de la comunidad, para fortalecer el cálculo y la resolución de problemas.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en multiplicación, división y fracciones aplicadas. Verbo: Resuelve y comprende.'),
('Primaria','Matemática','4°',2,1,
 'Aplica el algoritmo de la multiplicación por dos cifras y de la división exacta e inexacta, representa y compara fracciones de uso cotidiano e inicia el trabajo con decimales mediante el dinero, resolviendo problemas de la vida productiva y desarrollando el cálculo mental y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en algoritmos y representación de fracciones y decimales. Verbo: Aplica y representa.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','4°',2,1,
 'Clasifica los seres vivos según sus características y funciones vitales, explica el proceso de la fotosíntesis y la reproducción de las plantas, y reconoce los ecosistemas de Bolivia y sus cadenas alimentarias, para valorar la biodiversidad y asumir el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante A: énfasis en clasificación de seres vivos, plantas y ecosistemas. Verbo: Clasifica y explica.'),
('Primaria','Ciencias Naturales','4°',2,1,
 'Investiga las funciones vitales de los seres vivos, experimenta con las plantas y la fotosíntesis, y analiza las relaciones alimentarias de los ecosistemas bolivianos, relacionando la ciencia con la conservación de la biodiversidad y el equilibrio de la naturaleza.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación intracultural'],
 'Variante B: énfasis experimental y en relaciones ecológicas. Verbo: Investiga y analiza.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','4°',2,1,
 'Reconoce los hechos de la conquista española, la organización de la Colonia y las resistencias indígenas, y comprende el proceso de la independencia y el nacimiento de Bolivia, para valorar la lucha de los pueblos por la libertad y fortalecer la identidad plurinacional.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en proceso histórico Conquista-Colonia-Independencia. Verbo: Reconoce y comprende.'),
('Primaria','Ciencias Sociales','4°',2,1,
 'Investiga la conquista, la vida colonial y las sublevaciones indígenas, y analiza la gesta libertaria que dio origen a Bolivia en 1825, vinculando el pasado con el presente para construir una identidad crítica, solidaria y comprometida con su pueblo.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación histórica y memoria de las luchas. Verbo: Investiga y analiza.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','4°',2,
 'El texto instructivo y la descripción',
 'El texto instructivo: recetas, reglas de juego, manuales; sus partes (título, materiales, pasos numerados) y los verbos en imperativo o infinitivo. El texto descriptivo: retrato de personas, descripción de lugares y objetos. Los adjetivos calificativos y el orden de la descripción (de lo general a lo particular). Claridad y secuencia lógica en lo que se escribe.',
 1, 4, 'Educación productiva', ''),
('Primaria','Comunicación y Lenguajes','4°',2,
 'La oración y las clases de palabras',
 'La oración como unidad con sentido completo: sujeto (¿quién?) y predicado (¿qué hace?). Clases de palabras: sustantivo (común/propio), adjetivo, verbo, artículo y pronombre personal. Concordancia de género y número entre artículo, sustantivo y adjetivo. Los tiempos verbales: presente, pasado y futuro. La oración como herramienta para escribir mejor.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','4°',2,
 'El cuento: estructura y producción',
 'El cuento como texto narrativo: estructura (inicio, nudo, desenlace), el narrador, los personajes (protagonista y antagonista), el escenario y el conflicto. El diálogo en la narración y el uso de la raya de diálogo. Pasos para crear un cuento propio: planificar, escribir el borrador, revisar y mejorar. Conexión con la tradición oral y literaria boliviana.',
 5, 4, 'Educación intracultural, intercultural y plurilingüe', ''),

-- MATEMÁTICA
('Primaria','Matemática','4°',2,
 'Multiplicación por dos cifras y múltiplos',
 'Algoritmo de la multiplicación de dos cifras por dos cifras (34 × 26): productos parciales y suma final. La multiplicación por 10, 100 y 1.000. Múltiplos de un número. Propiedades: conmutativa, asociativa y distributiva. Estimación del producto. Resolución de problemas multiplicativos del comercio, la producción y la vida cotidiana de la comunidad.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','4°',2,
 'La división: reparto, exacta e inexacta',
 'La división como reparto y como agrupación. Términos: dividendo, divisor, cociente y residuo. Algoritmo de la división con divisor de una cifra. División exacta (residuo 0) e inexacta (con residuo). Relación entre multiplicación y división (operaciones inversas). Prueba de la división. Resolución de problemas de reparto equitativo en el contexto familiar y productivo.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','4°',2,
 'Fracciones y primeros decimales',
 'La fracción como parte de un todo y como parte de un conjunto. Lectura, escritura y representación gráfica de fracciones. Fracciones equivalentes y comparación de fracciones con igual denominador. Fracciones de uso cotidiano (1/2, 1/3, 1/4, 3/4). Iniciación a los decimales con el dinero (Bs. 1,50 = un boliviano y 50 centavos): décimos y centésimos. Relación fracción-decimal sencilla.',
 5, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','4°',2,
 'Los seres vivos y sus funciones vitales',
 'Características de los seres vivos: nacen, crecen, se nutren, se relacionan, se reproducen y mueren. Funciones vitales: nutrición, relación y reproducción. Clasificación de los seres vivos: reino animal (vertebrados e invertebrados) y reino vegetal; los hongos y microorganismos. Criterios de clasificación según alimentación, hábitat y reproducción. La diversidad de la vida en Bolivia.',
 1, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','4°',2,
 'Las plantas y la fotosíntesis',
 'Partes de la planta y sus funciones (raíz, tallo, hojas, flor, fruto, semilla). La fotosíntesis: la planta fabrica su alimento usando luz solar, agua, dióxido de carbono y clorofila, y libera oxígeno. La respiración de las plantas. La reproducción de las plantas: por semilla (sexual) y por esquejes, bulbos y estacas (asexual). Importancia de las plantas para la vida y plantas útiles de Bolivia.',
 3, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','4°',2,
 'Ecosistemas de Bolivia y cadenas alimentarias',
 'El ecosistema: seres vivos (factores bióticos) y medio físico (factores abióticos: agua, suelo, aire, luz). Ecosistemas de Bolivia: altiplano, valles, yungas, amazonía, chaco. Cadenas alimentarias: productores (plantas), consumidores (herbívoros, carnívoros, omnívoros) y descomponedores. Las redes alimentarias. El equilibrio ecológico y las amenazas: deforestación, caza, contaminación. El cuidado de la biodiversidad.',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','4°',2,
 'La conquista española y el Cerro Rico de Potosí',
 'La llegada de los españoles a América y al territorio andino (siglo XVI). El encuentro/choque de dos mundos: armas, caballos y enfermedades. La caída del Tawantinsuyu. El descubrimiento del Cerro Rico de Potosí (1545) y la explotación de la plata. La mita colonial: el trabajo forzado de los indígenas en las minas. Las consecuencias para los pueblos originarios.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','4°',2,
 'La Colonia y las resistencias indígenas',
 'La organización de la sociedad colonial: españoles, criollos, mestizos, indígenas y afrodescendientes. La encomienda y el tributo. El sincretismo cultural y el mestizaje. Las grandes sublevaciones indígenas: Túpac Katari y Bartolina Sisa (cerco a La Paz, 1781), Tomás Katari. El significado de la resistencia para la dignidad de los pueblos.',
 3, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','4°',2,
 'La independencia y el nacimiento de Bolivia',
 'Las causas de la independencia. El primer grito libertario de La Paz (1809) y de otras ciudades. La guerra de la independencia y las republiquetas. Las heroínas y héroes: Juana Azurduy de Padilla, Manuel Ascencio Padilla, Pedro Domingo Murillo. El papel de Bolívar y Sucre. La firma del Acta de la Independencia el 6 de agosto de 1825 y el nacimiento de la República de Bolivia.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El manual del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='El texto instructivo y la descripción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra trae una receta de una comida boliviana (sopa de maní, api, buñuelos) y las reglas de un juego tradicional (la rayuela, las canicas). Los estudiantes las leen y responden: ¿Para qué sirve cada texto? ¿Cómo están organizados? ¿Qué tienen en común? Descubrimos que ambos nos enseñan a HACER algo paso a paso. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos las partes del TEXTO INSTRUCTIVO: TÍTULO (qué se va a hacer), MATERIALES o ingredientes (qué necesito) y PASOS numerados en orden. Los pasos usan verbos de acción en imperativo o infinitivo (mezcla/mezclar, corta/cortar). Aprendemos que el orden importa: si cambiamos los pasos, no funciona. Comparamos con el TEXTO DESCRIPTIVO, que en lugar de ordenar acciones pinta con palabras cómo es algo usando adjetivos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En grupos elaboramos el "Manual del aula": cada grupo escribe un texto instructivo de algo que sepa hacer (preparar una merienda, armar un juego, cuidar una planta) con título, materiales y pasos numerados con verbos de acción. Luego, individualmente, cada estudiante escribe un texto descriptivo de un objeto o lugar de su comunidad usando al menos 5 adjetivos, ordenando de lo general a lo particular. Reunimos todo en el manual ilustrado del 4°. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos instructivos y descriptivos? ¿Cómo lo aprendí? ¿Por qué es importante que un instructivo sea claro y ordenado? ¿Dónde uso estos textos en mi vida diaria? Intercambiamos manuales y cada estudiante sigue las instrucciones de otro grupo para comprobar si son claras. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la escritura clara y ordenada como forma de ayudar y comunicarse con los demás, y respeta los textos producidos por sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce las partes del texto instructivo y del descriptivo, y distingue los verbos de acción y los adjetivos calificativos según el tipo de texto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe un texto instructivo con título, materiales y pasos ordenados, y un texto descriptivo con adjetivos y secuencia lógica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El manual del aula',
    'Lectura de recetas y reglas, y producción de un manual instructivo y descripciones de la comunidad con verbos de acción y adjetivos.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "El taller de la oración"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='La oración y las clases de palabras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra escribe en la pizarra grupos de palabras desordenadas ("perro el corre patio en el") y oraciones completas. Los estudiantes descubren cuáles "se entienden" y cuáles no, y ordenan las palabras para formar oraciones con sentido. Conversamos: ¿Qué necesita una oración para entenderse? Activamos la idea de sentido completo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que la ORACIÓN tiene SUJETO (¿de quién se habla?) y PREDICADO (¿qué se dice del sujeto?). Conocemos las CLASES DE PALABRAS: el sustantivo (nombra), el artículo (el, la, los, las), el adjetivo (describe), el verbo (acción) y el pronombre (yo, tú, él). Aprendemos la CONCORDANCIA: el artículo y el adjetivo concuerdan en género y número con el sustantivo (los perros negros). Repasamos los tiempos del verbo: presente, pasado y futuro. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos al "Taller de la oración": con tarjetas de colores (artículo, sustantivo, adjetivo, verbo) cada grupo construye oraciones correctas separando sujeto y predicado, cuidando la concordancia. Luego cada estudiante escribe en su cuaderno 5 oraciones sobre su comunidad, subraya el sujeto de una color y el predicado de otro, e identifica las clases de palabras. Conjugamos un verbo en los 3 tiempos en una oración propia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración y las clases de palabras? ¿Cómo lo aprendí? ¿Para qué me sirve conocer el sujeto y el predicado cuando escribo? ¿Qué clase de palabra me costó más reconocer? Compartimos la oración más creativa que formamos en el taller. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Muestra interés por escribir correctamente y colabora con sus compañeros en la construcción de oraciones, valorando el cuidado de la lengua.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Identifica el sujeto y el predicado de una oración, reconoce las clases de palabras y comprende la concordancia de género y número.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Construye oraciones con concordancia correcta, separa sujeto y predicado y clasifica las palabras según su función en la oración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de la oración',
    'Construcción de oraciones con tarjetas de clases de palabras, distinguiendo sujeto, predicado y concordancia.',
    'ludica', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Mi cuento boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='El cuento: estructura y producción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra lee en voz alta un cuento boliviano breve con diálogos. Los estudiantes escuchan y al terminar identifican: ¿Cómo empieza? ¿Qué problema surge? ¿Cómo termina? ¿Quiénes son los personajes? ¿Dónde ocurre? Marcamos en la pizarra las tres partes del cuento y conversamos sobre el momento de mayor emoción. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura del CUENTO: INICIO (se presentan personajes y escenario), NUDO (aparece el conflicto o problema) y DESENLACE (se resuelve). Conocemos al NARRADOR (quien cuenta la historia), al PROTAGONISTA y al ANTAGONISTA. Aprendemos a escribir DIÁLOGOS con la raya (—) para dar voz a los personajes. Vemos los pasos para crear un cuento: planificar, escribir el borrador, revisar y mejorar. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante crea "Mi cuento boliviano": primero planifica en una ficha (personajes, escenario, conflicto, final), luego escribe el borrador con inicio, nudo y desenlace, incluyendo al menos un diálogo con raya. Intercambia con un compañero para recibir sugerencias, corrige y pasa en limpio su cuento ilustrado. Armamos el "Libro de cuentos del 4°" con todas las creaciones. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Algunos estudiantes leen su cuento al curso. Reflexionamos: ¿Qué aprendí al crear mi propio cuento? ¿Cómo lo aprendí? ¿Qué parte me costó más: el inicio, el nudo o el final? ¿Qué sugerencia de mi compañero me ayudó a mejorar? Valoramos la creación literaria como forma de expresar lo que sentimos e imaginamos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de la creación literaria, valora su imaginación y la de sus compañeros, y recibe las sugerencias como una ayuda para mejorar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce la estructura del cuento (inicio, nudo, desenlace), los personajes, el narrador y el uso del diálogo con raya.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Planifica, escribe, revisa y mejora un cuento propio con estructura completa, personajes y al menos un diálogo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi cuento boliviano',
    'Creación de un cuento propio con estructura, personajes y diálogo, siguiendo el proceso de planificar, escribir y revisar.',
    'creativa', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "El taller de multiplicar en grande"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=2 AND titulo='Multiplicación por dos cifras y múltiplos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Planteamos un problema real: "Una panadería hace 24 panes por bandeja y tiene 13 bandejas. ¿Cuántos panes hace?". Los estudiantes intentan resolverlo como puedan (sumando, agrupando) y comparten sus estrategias. Notamos que sumar 24 trece veces es muy largo: necesitamos una forma más rápida de multiplicar números grandes. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos el algoritmo de la MULTIPLICACIÓN POR DOS CIFRAS: primero multiplicamos por las unidades, luego por las decenas (corriendo un lugar a la izquierda) y sumamos los productos parciales (24 × 13 = 24×3 + 24×10 = 72 + 240 = 312). Aprendemos a multiplicar por 10, 100 y 1.000 agregando ceros. Conocemos los MÚLTIPLOS de un número y las propiedades conmutativa y distributiva. Estimamos antes de calcular para verificar. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En el "Taller de multiplicar en grande", cada grupo recibe tarjetas con problemas multiplicativos de la comunidad (producción de una chacra, ventas de una tienda, asientos de un micro por número de viajes) y los resuelve con el algoritmo de dos cifras, estimando primero. Luego cada estudiante inventa y resuelve un problema multiplicativo de su entorno y lo ilustra. Verificamos los resultados entre parejas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre multiplicar por dos cifras? ¿Cómo lo aprendí? ¿Por qué la estimación me ayuda a saber si mi resultado tiene sentido? ¿Dónde veo multiplicaciones grandes en la vida de mi familia? Compartimos el problema más interesante que inventamos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Demuestra perseverancia y orden en el cálculo, comparte sus estrategias y valora la utilidad de la multiplicación en la vida productiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el algoritmo de la multiplicación por dos cifras, la multiplicación por 10, 100 y 1.000, y el concepto de múltiplo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve multiplicaciones de dos cifras con productos parciales, estima resultados y plantea y resuelve problemas multiplicativos de su entorno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de multiplicar en grande',
    'Resolución de problemas con el algoritmo de multiplicación por dos cifras y estimación en contextos productivos de la comunidad.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "El reparto del 4°"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=2 AND titulo='La división: reparto, exacta e inexacta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Repartimos materiales reales: "Tenemos 27 semillas para repartir entre 4 grupos en partes iguales. ¿Cuántas le tocan a cada grupo? ¿Sobra alguna?". Los estudiantes reparten físicamente y descubren que cada grupo recibe 6 y sobran 3. Conversamos sobre qué hacer con lo que sobra y conectamos con repartos reales de la casa. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos la DIVISIÓN y sus términos: DIVIDENDO (lo que repartimos), DIVISOR (entre cuántos), COCIENTE (cuánto toca a cada uno) y RESIDUO (lo que sobra). Distinguimos la división EXACTA (residuo 0) de la INEXACTA (con residuo). Aprendemos el algoritmo con divisor de una cifra y que la división es la operación INVERSA de la multiplicación, lo que nos da la PRUEBA: divisor × cociente + residuo = dividendo. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El reparto del 4°", cada grupo resuelve problemas de reparto equitativo del contexto familiar y productivo (repartir la cosecha, las ganancias, los materiales), usando el algoritmo de la división y comprobando con la prueba. Identifican en cada caso si la división es exacta o inexacta y qué significa el residuo. Cada estudiante crea un problema de reparto de su vida y lo resuelve. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la división y el residuo? ¿Cómo lo aprendí? ¿Por qué la prueba me ayuda a saber si dividí bien? ¿Qué significa "repartir en partes iguales" en la vida de mi comunidad (el ayni, la minka)? Compartimos un reparto justo que hayamos vivido. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora el reparto equitativo como práctica de justicia comunitaria y muestra perseverancia al comprobar sus resultados.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Identifica los términos de la división, distingue la división exacta de la inexacta y comprende la relación inversa con la multiplicación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve divisiones con divisor de una cifra, aplica la prueba de la división y resuelve problemas de reparto del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El reparto del 4°',
    'Reparto con material concreto y algoritmo de división exacta e inexacta, con prueba y problemas del contexto familiar.',
    'productiva', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "La feria de las fracciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=2 AND titulo='Fracciones y primeros decimales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Partimos frutas, panes y hojas de papel en partes iguales: medios, tercios y cuartos. Los estudiantes manipulan los pedazos y responden: ¿Qué es más grande, 1/2 o 1/4? ¿Cuántos cuartos forman un entero? Comparamos visualmente los tamaños y conversamos sobre dónde vemos partes de un todo en la vida diaria (media hora, un cuarto de pollo). (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos que la FRACCIÓN representa partes de un todo: el NUMERADOR (arriba) indica las partes que tomamos y el DENOMINADOR (abajo) en cuántas partes se dividió. Aprendemos a leer, escribir y representar fracciones, a reconocer FRACCIONES EQUIVALENTES (2/4 = 1/2) y a comparar fracciones de igual denominador. Iniciamos los DECIMALES con el dinero: Bs. 1,50 es un boliviano y 50 centavos (medio boliviano = 0,50). Relacionamos 1/2 con 0,50 y 1/4 con 0,25. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Organizamos "La feria de las fracciones": cada grupo arma un puesto donde se venden productos en fracciones (medio kilo, un cuarto de queso) con precios en bolivianos y centavos. Con monedas didácticas, compran y dan vuelto usando decimales. Cada estudiante elabora una ficha con 3 fracciones representadas gráficamente, su equivalente decimal en dinero y una fracción equivalente. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fracciones y los decimales? ¿Cómo lo aprendí en la feria? ¿Cómo se relaciona 1/2 con 0,50 y con el dinero? ¿Dónde uso fracciones y centavos en mi vida? Compartimos una compra que hicimos en la feria y cómo calculamos el vuelto. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con entusiasmo en las actividades de representación y valora la utilidad de las fracciones y el dinero en la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la fracción como parte de un todo, reconoce fracciones equivalentes y relaciona fracciones sencillas con decimales del dinero.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Representa y compara fracciones, identifica equivalencias y usa decimales con el dinero para comprar y dar vuelto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La feria de las fracciones',
    'Representación de fracciones con material concreto y feria simulada que relaciona fracciones con decimales del dinero.',
    'ludica', 4, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "El reino de los seres vivos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=2 AND titulo='Los seres vivos y sus funciones vitales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos imágenes y, si es posible, seres vivos reales (una planta, un insecto en un frasco) junto a objetos sin vida (una piedra, un juguete). Los estudiantes los separan en "vivos" y "no vivos" y justifican: ¿Cómo sabemos que algo está vivo? Recogemos sus ideas sobre lo que hace a un ser vivo diferente de un objeto. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que los SERES VIVOS nacen, crecen, se nutren, se relacionan, se reproducen y mueren. Conocemos las tres FUNCIONES VITALES: NUTRICIÓN (obtener energía), RELACIÓN (responder al medio) y REPRODUCCIÓN (tener descendencia). Aprendemos a CLASIFICARLOS: el reino animal (vertebrados, con huesos, e invertebrados, sin huesos) y el reino vegetal, además de hongos y microorganismos. Usamos criterios de alimentación, hábitat y reproducción. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos elaboramos "El reino de los seres vivos": un mural-clasificador donde ubican seres vivos de Bolivia (llama, cóndor, lombriz, mariposa, quinua, hongo) según el reino al que pertenecen y sus criterios (vertebrado/invertebrado, qué come, dónde vive). Cada estudiante elige un ser vivo, dibuja su ficha e indica cómo cumple las tres funciones vitales. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los seres vivos y sus funciones vitales? ¿Cómo lo aprendí? ¿Por qué es útil clasificar a los seres vivos? ¿Qué seres vivos de mi comunidad puedo nombrar ahora con su clasificación? Valoramos la diversidad de la vida en Bolivia como una riqueza que debemos conocer y cuidar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la diversidad de los seres vivos como parte de la Madre Tierra y muestra cuidado y respeto hacia las plantas y animales de su entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce las características y funciones vitales de los seres vivos y los clasifica según criterios de reino, esqueleto, alimentación y hábitat.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Clasifica seres vivos de Bolivia en un cuadro o mural y describe cómo cumplen las funciones vitales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El reino de los seres vivos',
    'Clasificación de seres vivos de Bolivia en un mural según reino y criterios, relacionándolos con las funciones vitales.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "La fábrica verde"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=2 AND titulo='Las plantas y la fotosíntesis';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Observamos una planta completa con lupa e identificamos sus partes. Preguntamos: ¿De dónde saca su alimento una planta si no tiene boca? ¿Por qué las plantas necesitan luz del sol? ¿Qué pasaría con una planta en un cuarto oscuro? Recogemos las hipótesis de los estudiantes antes de explicar la fotosíntesis. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las partes de la planta y sus funciones, y la FOTOSÍNTESIS: las hojas, con la CLOROFILA (lo verde), captan la LUZ SOLAR y, junto con el AGUA (que sube por la raíz) y el DIÓXIDO DE CARBONO del aire, fabrican el alimento de la planta y liberan OXÍGENO. Por eso las plantas son la "fábrica verde" que nos da el oxígeno que respiramos. Conocemos la reproducción de las plantas por semilla (sexual) y por esquejes, bulbos y estacas (asexual). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Montamos "La fábrica verde": un experimento donde colocamos una planta al sol y otra en oscuridad para observar los cambios durante varios días, registrando en una bitácora. Además, cada grupo elabora un esquema de la fotosíntesis con flechas (luz + agua + CO₂ → alimento + oxígeno) y siembra un esqueje o semilla para observar la reproducción. Cada estudiante completa una ficha del proceso. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Comparamos las plantas del experimento. Reflexionamos: ¿Qué aprendí sobre la fotosíntesis? ¿Cómo lo aprendí observando? ¿Por qué decimos que las plantas son la fábrica de oxígeno del planeta? ¿Cómo cuido las plantas de mi entorno? Valoramos a las plantas como fuente de vida y nos comprometemos a cuidarlas. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora a las plantas como fuente de oxígeno y vida, y demuestra responsabilidad en su cuidado y observación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Explica el proceso de la fotosíntesis y los elementos que intervienen, y conoce las formas de reproducción de las plantas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza un experimento sobre la necesidad de luz, elabora un esquema de la fotosíntesis y registra la reproducción de una planta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fábrica verde',
    'Experimento sobre la fotosíntesis y la necesidad de luz, con esquema del proceso y siembra para observar la reproducción.',
    'investigativa', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "La red de la vida boliviana"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=2 AND titulo='Ecosistemas de Bolivia y cadenas alimentarias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Qué come la llama? ¿Quién se come a quién en el campo? Los estudiantes proponen ejemplos de "quién se alimenta de quién" en su región. La maestra muestra imágenes de un ecosistema boliviano (la puna, la amazonía) y observamos qué seres vivos hay y de qué se alimentan. Despertamos la idea de que todos los seres están conectados. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que el ECOSISTEMA reúne a los seres vivos (bióticos) y al medio físico (abióticos: agua, suelo, aire, luz). Conocemos los ecosistemas de Bolivia: altiplano, valles, yungas, amazonía y chaco. Aprendemos la CADENA ALIMENTARIA: los PRODUCTORES (plantas, fabrican su alimento), los CONSUMIDORES (herbívoros, carnívoros, omnívoros) y los DESCOMPONEDORES (hongos, bacterias). El sol es la fuente de energía. Si se rompe un eslabón, se afecta todo el equilibrio. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Construimos "La red de la vida boliviana": cada grupo elige un ecosistema de Bolivia y arma una cadena alimentaria con tarjetas (sol → planta → herbívoro → carnívoro → descomponedor) unidas con flechas que indican "es alimento de". Luego conectan varias cadenas formando una red. Analizan qué pasaría si desapareciera un eslabón (por caza o deforestación). Presentan su red al curso. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ecosistemas y las cadenas alimentarias? ¿Cómo lo aprendí? ¿Por qué es importante cuidar cada ser vivo de la cadena? ¿Qué amenaza a los ecosistemas de mi región y cómo puedo ayudar? Asumimos un compromiso para cuidar la biodiversidad de Bolivia. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el equilibrio de los ecosistemas y la biodiversidad de Bolivia, y asume compromisos para su cuidado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende qué es un ecosistema, reconoce los ecosistemas de Bolivia e identifica los eslabones de una cadena alimentaria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye cadenas y redes alimentarias de un ecosistema boliviano y analiza el efecto de la pérdida de un eslabón.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La red de la vida boliviana',
    'Construcción de cadenas y redes alimentarias de los ecosistemas de Bolivia y análisis del equilibrio ecológico.',
    'investigativa', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "El choque de dos mundos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=2 AND titulo='La conquista española y el Cerro Rico de Potosí';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Recordamos lo aprendido sobre el Tawantinsuyu (4° T1) y planteamos: ¿Qué habrá pasado cuando llegaron personas de otro continente con armas y caballos nunca vistos? Mostramos imágenes de la llegada de los españoles y del Cerro Rico de Potosí. Los estudiantes imaginan y comentan cómo se habrán sentido los pueblos originarios ante ese encuentro. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre la CONQUISTA española del territorio andino en el siglo XVI: el encuentro/choque de dos mundos, las armas de fuego, los caballos y las enfermedades que causaron la caída del Tawantinsuyu. Conocemos el descubrimiento del CERRO RICO DE POTOSÍ (1545) y la enorme riqueza de plata que se extrajo. Aprendemos qué fue la MITA colonial: el trabajo forzado de los indígenas en las minas, en condiciones muy duras, y sus consecuencias para los pueblos originarios. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos elaboramos una "línea de tiempo de la conquista" con los hechos principales (llegada de los españoles, caída del Tawantinsuyu, descubrimiento de Potosí, la mita). Cada grupo investiga un aspecto y prepara un cartel. Luego, individualmente, cada estudiante escribe un breve relato imaginando un día de un niño o niña en la mita de Potosí, basándose en lo aprendido. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la conquista y la mita de Potosí? ¿Cómo lo aprendí? ¿Por qué es importante conocer esta parte de nuestra historia, aunque sea dolorosa? ¿Qué siento al saber cómo vivieron nuestros antepasados? Valoramos la memoria histórica como camino para construir un país más justo. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la memoria histórica de los pueblos originarios y muestra empatía y respeto ante el sufrimiento que causó la conquista.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los hechos de la conquista española, el descubrimiento del Cerro Rico de Potosí y el significado de la mita colonial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo de la conquista y produce un relato histórico basado en la vida en la mita de Potosí.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El choque de dos mundos',
    'Estudio de la conquista y la mita de Potosí con línea de tiempo y un relato histórico empático.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Voces de resistencia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=2 AND titulo='La Colonia y las resistencias indígenas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: cuando algo es injusto, ¿qué hacen las personas? Presentamos la idea de que en la Colonia los pueblos indígenas no aceptaron pasivamente el maltrato. Mostramos imágenes de Túpac Katari y Bartolina Sisa y preguntamos a los estudiantes si conocen estos nombres y por qué hay calles, plazas y un satélite con esos nombres. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos cómo se organizaba la SOCIEDAD COLONIAL: españoles, criollos, mestizos, indígenas y afrodescendientes, con la encomienda y el tributo. Conocemos el MESTIZAJE y el sincretismo cultural. Estudiamos las grandes RESISTENCIAS INDÍGENAS: Túpac Katari y Bartolina Sisa, que cercaron La Paz en 1781, y Tomás Katari. Aprendemos que su lucha fue por la dignidad y la libertad de los pueblos, y que su legado sigue vivo. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan a un personaje de la resistencia (Túpac Katari, Bartolina Sisa, Tomás Katari) y elaboran una "ficha de héroe": quién fue, qué hizo, por qué luchó y su frase o legado ("Volveré y seré millones"). Montamos una galería "Voces de resistencia". Cada estudiante escribe qué valor admira de estos personajes. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Colonia y las resistencias indígenas? ¿Cómo lo aprendí? ¿Por qué es importante recordar a Túpac Katari y Bartolina Sisa? ¿Qué injusticias veo hoy que debemos seguir cambiando? Valoramos la lucha por la dignidad y la justicia como herencia de nuestros pueblos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la lucha de los pueblos indígenas por la dignidad y la justicia, y reconoce su legado en la identidad plurinacional.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende la organización de la sociedad colonial, el mestizaje y el significado de las sublevaciones indígenas de 1781.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga y presenta a un personaje de la resistencia indígena con su historia y su legado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Voces de resistencia',
    'Investigación de la sociedad colonial y las sublevaciones de Túpac Katari y Bartolina Sisa con una galería de héroes.',
    'cultural', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "El nacimiento de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=2 AND titulo='La independencia y el nacimiento de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿Qué celebramos el 6 de agosto? ¿Por qué Bolivia es un país libre? Los estudiantes comparten lo que saben de las fiestas patrias. Mostramos imágenes de los próceres y de la firma del Acta de la Independencia, y planteamos cómo se logró que Bolivia naciera como país independiente. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos las causas de la INDEPENDENCIA y el PRIMER GRITO LIBERTARIO de La Paz (16 de julio de 1809), uno de los primeros de América. Conocemos la larga guerra de la independencia y las REPUBLIQUETAS, y a sus héroes y heroínas: JUANA AZURDUY DE PADILLA, Manuel Ascencio Padilla, Pedro Domingo Murillo. Aprendemos el papel de Simón Bolívar y Antonio José de Sucre, y la firma del ACTA DE LA INDEPENDENCIA el 6 DE AGOSTO DE 1825, cuando nació la República de Bolivia. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes preparan una breve dramatización o "noticiero histórico" de un momento de la independencia (el primer grito de 1809, una batalla de Juana Azurduy, la firma del Acta en 1825). Elaboran también una línea de tiempo de la independencia. Cada estudiante escribe una carta de agradecimiento a un héroe o heroína de la patria por su valentía. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos cerrando el recorrido histórico: ¿Qué aprendí sobre la independencia y el nacimiento de Bolivia? ¿Cómo lo aprendí? ¿Qué heroína o héroe me inspira más y por qué? ¿Cómo honro hoy la libertad que ellos consiguieron? Valoramos la libertad y la patria como un legado que debemos cuidar con responsabilidad. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la libertad y la independencia como conquistas del pueblo boliviano y honra la memoria de los héroes y heroínas de la patria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Conoce las causas y los hechos principales de la independencia, a sus protagonistas y el significado del 6 de agosto de 1825.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa un hecho de la independencia, elabora una línea de tiempo y produce un texto en homenaje a un prócer.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El nacimiento de Bolivia',
    'Estudio de la independencia con dramatización, línea de tiempo y homenaje a los héroes y heroínas de la patria.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 4 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '4°' AND c.trimestre = 2;

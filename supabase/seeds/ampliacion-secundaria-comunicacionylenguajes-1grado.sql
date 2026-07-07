-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Comunicación y Lenguajes · 1° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La sílaba: diptongo, triptongo e hiato
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='La sílaba: diptongo, triptongo e hiato';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',1,
      'La sílaba: diptongo, triptongo e hiato',
      'Las unidades mínimas de la lengua: fonemas y grafemas. La palabra y la sílaba. Diptongo, triptongo e hiato: reconocimiento y separación silábica. Aplicación a la lectura y escritura de textos del contexto.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Jugamos a partir palabras aplaudiendo cada sílaba: nombres propios, lugares de Bolivia y palabras de nuestras lenguas originarias. Descubrimos que algunas vocales van juntas en una sílaba y otras se separan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los FONEMAS y GRAFEMAS, la SÍLABA como golpe de voz, y las combinaciones de vocales: DIPTONGO (dos vocales juntas), TRIPTONGO (tres) e HIATO (vocales separadas), con sus reglas de reconocimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Cada estudiante elabora un tarjetero con quince palabras del contexto clasificadas por diptongo, triptongo o hiato, con la separación silábica marcada y verificada en parejas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la sílaba y sus combinaciones? ¿Cómo lo aprendí: aplaudiendo o clasificando? ¿Para qué sirve al acentuar y escribir? ¿Qué dificultades tuve con el hiato? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la riqueza sonora del castellano y de las lenguas del entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue diptongos, triptongos e hiatos en la separación silábica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Separa correctamente en sílabas palabras con combinaciones vocálicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las palabras se parten con reglas.',
      'Separación silábica con diptongos, triptongos e hiatos desde palabras del entorno.',
      'ludica',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La comunicación no verbal y el lenguaje de señas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='La comunicación no verbal y el lenguaje de señas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',1,
      'La comunicación no verbal y el lenguaje de señas',
      'La comunicación verbal y no verbal: gestos, posturas y silencios. Los tipos de lenguaje: cotidiano, literario, científico y culto. El lenguaje de señas boliviano como derecho e inclusión. Práctica de señas básicas.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Jugamos una ronda de charadas: comunicamos mensajes solo con gestos y posturas. Luego intentamos presentarnos sin voz y conversamos: ¿cómo se comunica una persona sorda en nuestra comunidad? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la COMUNICACIÓN NO VERBAL (gestos, posturas, distancias, silencios), los TIPOS DE LENGUAJE (cotidiano, literario, científico, culto) y el LENGUAJE DE SEÑAS boliviano: su alfabeto y saludos básicos como derecho a la comunicación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','En equipos aprendemos y presentamos al curso un saludo y una frase útil en lengua de señas boliviana, y elaboramos un cartel inclusivo para un espacio de la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la comunicación no verbal? ¿Cómo lo aprendí: actuando y señando? ¿Para qué sirve incluir a todas las personas? ¿Qué dificultades tuve con las señas? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume actitudes de inclusión y respeto hacia las personas sordas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende los elementos de la comunicación no verbal y el rol del lenguaje de señas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Comunica mensajes básicos con gestos y señas del lenguaje de señas boliviano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hablamos también sin palabras.',
      'La comunicación no verbal y las primeras señas del lenguaje de señas boliviano.',
      'integrada',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Épocas y escritores de la literatura boliviana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='Épocas y escritores de la literatura boliviana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',2,
      'Épocas y escritores de la literatura boliviana',
      'Las épocas de la literatura boliviana: expresiones orales de los pueblos originarios, época colonial, republicana y de 1900 a nuestros días. Escritores principales: Adela Zamudio, Yolanda Bedregal, Gaby Vallejo, Antonio Díaz Villamil, Antonio Paredes Candia y Raúl Salmón, con lectura de obras cortas.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Escuchamos un relato oral de nuestros abuelos o de la tradición local y leemos un cuento corto de Paredes Candia: ¿qué tienen en común? Armamos una línea de tiempo con lo que sabemos de la literatura de nuestro país. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las ÉPOCAS de la literatura boliviana (oral originaria, COLONIAL, REPUBLICANA y de 1900 a hoy) y conocemos a ADELA ZAMUDIO, YOLANDA BEDREGAL, GABY VALLEJO, DÍAZ VILLAMIL, PAREDES CANDIA y RAÚL SALMÓN con fragmentos de sus obras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Cada equipo adopta un escritor boliviano, lee una obra corta y presenta al curso su época, su vida y una lectura dramatizada del fragmento que más le gustó. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la literatura boliviana? ¿Cómo lo aprendí: leyendo y dramatizando? ¿Para qué sirve conocer nuestras voces propias? ¿Qué dificultades tuve al ubicar las épocas? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Fortalece su identidad valorando a las escritoras y escritores bolivianos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Identifica las épocas de la literatura boliviana y sus representantes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Lee y presenta obras cortas de autores bolivianos con expresión propia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voces bolivianas de todos los tiempos.',
      'Recorrido por las épocas de la literatura boliviana leyendo a sus escritores.',
      'cultural',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Prefijos, sufijos y familias de palabras
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='Prefijos, sufijos y familias de palabras';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',2,
      'Prefijos, sufijos y familias de palabras',
      'La formación de la palabra en lengua castellana: prefijos y sufijos. Familias de palabras y su uso práctico en diferentes contextos verbales. Uso del diccionario físico y digital como herramienta de estudio.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Jugamos a fabricar palabras: partimos de pan, flor y tierra, y les agregamos piezas adelante y atrás (panadero, florecer, desterrar). Competimos por equipos: ¿qué familia de palabras crece más? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la FORMACIÓN DE PALABRAS con PREFIJOS (des-, re-, in-) y SUFIJOS (-ero, -ción, -oso), las FAMILIAS DE PALABRAS a partir de una raíz común, y el uso práctico del DICCIONARIO para verificar significados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Cada estudiante construye el árbol de dos familias de palabras del contexto (una de un oficio local), con al menos ocho derivados verificados en el diccionario y usados en oraciones propias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los prefijos y sufijos? ¿Cómo lo aprendí: jugando a fabricar? ¿Para qué sirve conocer las familias de palabras al leer? ¿Qué dificultades tuve con el diccionario? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la curiosidad por el origen y la formación de las palabras.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende el rol de prefijos y sufijos en la formación de palabras.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Forma familias de palabras y verifica significados en el diccionario.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Fábrica de palabras.',
      'Prefijos, sufijos y familias léxicas para multiplicar el vocabulario propio.',
      'ludica',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El cómic, la historieta y la fotonovela
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='El cómic, la historieta y la fotonovela';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',3,
      'El cómic, la historieta y la fotonovela',
      'El lenguaje verbal y no verbal en la imagen. El cómic, la historieta y la fotonovela: características y procesos de producción. Las funciones de las imágenes: informativa, expresiva, exhortativa y estética. Denotación y connotación.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Leemos historietas y cómics que traemos o que comparte el docente: ¿cómo hablan los personajes sin narrador?, ¿qué dicen los globos, las onomatopeyas y los gestos dibujados? Identificamos qué nos informa y qué nos emociona. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el CÓMIC, la HISTORIETA y la FOTONOVELA con sus elementos (viñeta, globo, cartela, onomatopeya), las FUNCIONES DE LA IMAGEN (informativa, expresiva, exhortativa, estética) y la diferencia entre DENOTACIÓN y CONNOTACIÓN. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','En parejas producimos una historieta de seis a ocho viñetas sobre una historia o problema de nuestra comunidad, cuidando guion, dibujo y globos, y la exponemos en el mural del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí del lenguaje del cómic? ¿Cómo lo aprendí: leyendo y dibujando? ¿Para qué sirven las imágenes que connotan? ¿Qué dificultades tuve al guionar mi historieta? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la creatividad propia y el trabajo colaborativo en la producción gráfica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende los elementos del cómic y las funciones de la imagen.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Produce una historieta con guion, viñetas y globos sobre su realidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Contar historias con viñetas.',
      'Del análisis del cómic a la producción de una historieta propia del contexto.',
      'creativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Uso responsable de las redes sociales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='Uso responsable de las redes sociales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',3,
      'Uso responsable de las redes sociales',
      'La interacción comunicativa virtual: terminología y neologismos. El poder de la palabra en las redes sociales y el patriarcado. Uso responsable de las redes: privacidad, huella digital y prevención de la violencia digital.',
      4, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Analizamos publicaciones reales (anonimizadas) de redes sociales: ¿qué palabras nuevas usan?, ¿qué mensajes esconden burla o violencia?, ¿qué publicaríamos distinto? Compartimos experiencias de lo que vemos en línea. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la INTERACCIÓN VIRTUAL con sus NEOLOGISMOS, la INTENCIONALIDAD y la INFLUENCIA de los mensajes, el poder de la palabra frente al PATRIARCADO en las redes, y las prácticas de USO RESPONSABLE: privacidad, huella digital y PREVENCIÓN DE LA VIOLENCIA DIGITAL. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','En equipos elaboramos una campaña breve (afiches o videos cortos) con acuerdos del curso para una convivencia digital sin violencia, y la difundimos en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí del uso responsable de las redes? ¿Cómo lo aprendí: analizando casos reales? ¿Para qué sirve cuidar mi palabra y mi huella digital? ¿Qué decido cambiar en mis publicaciones? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume respeto y responsabilidad en su interacción digital cotidiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la influencia de los mensajes en redes y las formas de violencia digital.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Produce mensajes digitales responsables y estrategias de prevención.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ciudadanos digitales con palabra respetuosa.',
      'Neologismos, mensajes e influencia de las redes con prevención de la violencia digital.',
      'investigativa',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

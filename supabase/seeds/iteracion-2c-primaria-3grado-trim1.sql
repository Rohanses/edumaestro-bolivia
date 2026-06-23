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

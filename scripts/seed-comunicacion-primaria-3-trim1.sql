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

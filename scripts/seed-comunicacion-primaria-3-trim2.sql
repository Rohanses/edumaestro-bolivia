-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Comunicación y Lenguajes · Primaria · 3° · Trimestre 2
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_papel uuid; v_rec_libros uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 2, 1,
     'Desarrollamos la producción de textos escritos propios —cartas, noticias y cuentos— el reconocimiento de las palabras según su función en la oración y la comprensión de textos expositivos y narrativos, mediante la escritura creativa y la lectura activa, para fortalecer la comunicación como herramienta de expresión cultural y convivencia comunitaria.',
     1, ARRAY['Educación intracultural, intercultural y plurilingüe']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 2, 1,
     'Producimos textos escritos con inicio, desarrollo y final, identificamos sustantivos, adjetivos y verbos en la oración y comprendemos textos expositivos reconociendo su idea principal, a través de la escritura colaborativa y juegos de lectura, fortaleciendo la comunicación oral y escrita en la comunidad.',
     2, ARRAY['Educación para la producción']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'SER',
     'Valora la escritura como medio de comunicación y expresión cultural, respeta los textos producidos por sus compañeros y participa con entusiasmo en actividades de lectura y escritura colectiva.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'SABER',
     'Conoce la estructura de los textos escritos (carta, noticia, cuento), identifica sustantivos, adjetivos y verbos en la oración y reconoce las ideas principales de un texto expositivo.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'HACER',
     'Escribe textos propios con estructura clara, clasifica palabras en categorías gramaticales y extrae la idea principal de textos expositivos breves con apoyo de organizadores gráficos.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Texto de aprendizaje de Comunicación y Lenguajes - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos de producción escrita, gramática y comprensión lectora.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para escritura y gramática.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'material',
     'Materiales para escritura creativa',
     'Hojas de papel, sobres, marcadores de colores, tijeras, pegamento, cartulinas para afiches y periódico mural, masking tape.') RETURNING id INTO v_rec_papel;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'material',
     'Biblioteca de aula y textos expositivos',
     'Cuentos, recortes de noticias de periódico local, enciclopedias infantiles ilustradas, revistas de ciencia para niños y libros de leyendas bolivianas apropiados para 3°.') RETURNING id INTO v_rec_libros;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_papel, v_rec_libros];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 2,
     'Producción de textos escritos: carta, noticia y cuento',
     'Estructura del texto escrito: inicio, desarrollo y desenlace. La carta: destinatario, saludo, cuerpo y despedida. La noticia escolar: titular y las 5 preguntas. El cuento propio con personajes y conflicto. Uso de mayúsculas y punto.',
     1, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 2,
     'Gramática básica: sustantivo, adjetivo y verbo',
     'El sustantivo común y propio. El adjetivo calificativo. El verbo: acción en presente, pasado y futuro, y el imperativo. La oración: sujeto y predicado. Concordancia de género y número.',
     2, 4, 'Educación para la producción') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 2,
     'Comprensión lectora de textos expositivos y narrativos',
     'Diferencia entre texto narrativo y expositivo. Identificación de ideas principales y secundarias. Vocabulario en contexto. Resumen oral y escrito. Organizadores gráficos.',
     3, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Producción de textos escritos
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: La cadena de cartas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra muestra una carta breve de un familiar o de un personaje histórico boliviano. Los estudiantes observan y responden: ¿Quién la escribió? ¿A quién? ¿Por qué? ¿Qué partes tiene? Entre todos identificamos en la pizarra las partes de la carta: fecha, destinatario, saludo, cuerpo, despedida y firma. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Sistematizamos en un afiche colectivo las partes de la carta: fecha, destinatario (a quién), saludo, cuerpo (el mensaje), despedida y firma. Aprendemos el uso de la mayúscula al inicio de la oración, en nombres propios y después del punto. Practicamos oralmente cómo formar oraciones completas para el cuerpo de una carta. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Sorteamos los destinatarios: cada estudiante saca un nombre de una bolsa. Cada uno escribe una carta a su compañero sorteado siguiendo el esquema del afiche, con al menos 3 oraciones en el cuerpo. Doblan la carta, la meten en un sobre con el nombre del destinatario y la entregan. La maestra reparte los sobres y cada estudiante lee en silencio la carta que recibió. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Voluntarios leen en voz alta la carta que recibieron (con permiso del remitente). Comentamos: ¿Qué les gustó? ¿Qué cambiarían? Reflexionamos: ¿Para qué sirve escribir cartas? ¿Cuándo lo haríamos en la vida real? Las cartas se guardan en la carpeta del aula como evidencia de producción escrita. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La cadena de cartas',
          'Juego epistolar: cada estudiante escribe y entrega una carta a un compañero sorteado, aplicando la estructura de la carta y el uso de mayúsculas.',
          'ludica', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CULTURAL: El cronista de mi comunidad
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra trae recortes de noticias de un periódico local. Los estudiantes las leen brevemente y responden: ¿Qué pasó? ¿Dónde? ¿Cuándo? ¿A quién? Identificamos juntos la estructura de la noticia: titular, subtítulo y cuerpo (quién, qué, cuándo, dónde). (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos que la noticia responde a 5 preguntas clave: quién, qué, cuándo, dónde y por qué. Conversamos sobre el lenguaje de la noticia: claro, objetivo, en pasado o presente, sin opinión del cronista. Elaboramos juntos un titular de ejemplo sobre un evento de la escuela. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'En parejas, eligen un evento real de la escuela o la comunidad (una actividad deportiva, un acto cívico, una visita especial). Redactan su noticia con titular, subtítulo y al menos 3 oraciones en el cuerpo. La ilustran con un dibujo que funcione como "fotografía". Recortamos y montamos todas las noticias en un periódico mural de papel kraft. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Exhibimos el periódico mural en el pasillo. Cada pareja presenta su noticia en un minuto. El grupo valora: ¿Cuál responde mejor a las 5 preguntas? ¿Cuál tiene el mejor titular? Reflexionamos: ¿Qué eventos de la comunidad merecen ser recordados y contados? (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El cronista de mi comunidad',
          'Los estudiantes escriben noticias sobre eventos reales de la escuela aplicando las 5 preguntas y publican un periódico mural.',
          'cultural', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 CREATIVA: El cuento en cadena
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra lee en voz alta un cuento breve con inicio, desarrollo y desenlace claros (puede ser una leyenda boliviana adaptada). Los estudiantes escuchan y responden: ¿Dónde pasa? ¿Quiénes son los personajes? ¿Cuál es el problema? ¿Cómo termina? Dibujamos en la pizarra el esquema Inicio → Desarrollo → Desenlace. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos los 4 elementos del cuento con ejemplos del cuento leído: personajes (protagonista y antagonista), escenario (dónde y cuándo), conflicto (el problema) y resolución (el final). Conversamos: ¿Qué hace emocionante a un cuento? ¿Qué personajes conocen de las leyendas bolivianas? (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'La maestra escribe el inicio del cuento en la pizarra (presenta personaje, lugar y el inicio del problema). El Grupo 1 continúa el desarrollo con las complicaciones; el Grupo 2 agrega un giro inesperado; el Grupo 3 escribe el desenlace y qué aprendió el personaje. El texto final se pasa en limpio en una hoja grande y cada grupo ilustra la parte que escribió. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Un voluntario lee el cuento completo en voz alta mientras se muestran las ilustraciones. Identificamos las partes (inicio, desarrollo, desenlace) en el cuento producido. Reflexionamos: ¿Cómo fue escribir en equipo? ¿Qué fue lo más difícil? El cuento ilustrado se incorpora a la biblioteca del aula. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El cuento en cadena',
          'Escritura colaborativa de un cuento por partes (inicio, desarrollo, desenlace) que culmina en un cuento ilustrado de la clase.',
          'creativa', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Gramática básica
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 LÚDICA: El juego de las etiquetas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra escribe en la pizarra 5 oraciones sencillas del cuento de la actividad anterior. Los estudiantes subrayan palabras que "nombran cosas o personas", palabras que "describen" y palabras que "dicen qué hacemos". Compartimos y discutimos los subrayados sin dar todavía los nombres técnicos. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Presentamos un mapa visual con tres conceptos: el Sustantivo nombra (mesa, niño, Bolivia), el Adjetivo describe (grande, alegre) y el Verbo es acción o estado (leer, correr). Aprendemos la diferencia entre sustantivo común y propio, y la concordancia: el adjetivo cambia con el sustantivo (niño alegre / niña alegre). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Repartimos tarjetas de colores (amarillo = sustantivo, verde = adjetivo, rojo = verbo). Cada estudiante elige 3 objetos del aula, los etiqueta con el sustantivo amarillo y añade un adjetivo verde que lo describa. En grupos de 4 construyen una oración completa en el suelo con tarjetas: sujeto (sustantivo + adjetivo) y predicado (verbo + complemento). Las mejores oraciones se pegan en la pizarra. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'La maestra dice una palabra y los estudiantes levantan la mano indicando si es sustantivo, adjetivo o verbo. Hacemos una ronda de "oración en cadena": un estudiante dice un sustantivo, el siguiente añade un adjetivo y el tercero un verbo, formando oraciones divertidas. Reflexionamos: ¿Por qué es útil conocer estas palabras para escribir mejor? (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El juego de las etiquetas',
          'Etiquetado de objetos del aula con tarjetas de colores para distinguir sustantivos, adjetivos y verbos, y construcción de oraciones movibles.',
          'ludica', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 INVESTIGATIVA: El detective de palabras
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra plantea el reto: "Hoy son detectives de palabras; su misión es clasificar todas las palabras de un texto misterioso." Entrega a cada pareja un fragmento del libro de Comunicación del MinEdu (3-4 oraciones). Las parejas leen y marcan con lápices de colores las palabras que creen que son sustantivos, adjetivos o verbos. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos las "pistas" del detective: el Sustantivo admite "el" o "la" delante (el niño, la mesa); el Adjetivo contesta ¿cómo es? (bonito, pequeño); el Verbo cambia con el tiempo (corro / corrí / correré). Los estudiantes prueban las pistas con 3 palabras de su texto y ajustan su clasificación. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada pareja completa una ficha de investigación con 3 columnas: SUSTANTIVOS, ADJETIVOS y VERBOS encontrados en su texto. Cuentan cuántos hallaron de cada tipo y anotan el total. Comparan con otra pareja que tuvo el mismo texto y reconcilian las diferencias. Las fichas se exponen en la pizarra agrupadas por texto analizado. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Cada pareja reporta sus hallazgos: ¿Cuál clase de palabra fue la más frecuente? La clase compara los datos de todos los textos. Reflexionamos: ¿Para qué sirve saber clasificar palabras cuando escribimos un texto propio? Dejamos un reto para casa: clasificar 5 palabras de una etiqueta de producto o de una noticia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El detective de palabras',
          'Análisis gramatical de textos reales usando pistas de identificación y una ficha de investigación con conteo por categoría.',
          'investigativa', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 PRODUCTIVA: El recetario del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra trae 2 o 3 recetas reales de comidas típicas bolivianas (sopa de maní, salteñas, api con buñuelos). Los estudiantes las leen e identifican la lista de ingredientes, los pasos de preparación y las cantidades. Preguntamos: ¿Qué tipo de palabras son los ingredientes? ¿Cómo son los verbos de los pasos? (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos el verbo en imperativo, que sirve para dar instrucciones (mezcle, agregue, cocine, sirva), y lo contrastamos con el presente ("yo mezclo" vs. "mezcle"). Trabajamos el adjetivo de cantidad y calidad en la receta: "dos tazas grandes", "a fuego lento", "bien dorado". Practicamos transformando verbos de presente a imperativo en la pizarra. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante elige una comida boliviana que conoce de su familia o comunidad. Escribe la receta con el nombre del plato, la lista de ingredientes (sustantivos + adjetivos de cantidad) y al menos 5 pasos con verbos en imperativo. Ilustra el plato terminado. Reunimos todas las recetas en un recetario titulado "Sabores de Bolivia". (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Presentamos el recetario y tres voluntarios leen su receta en voz alta. El grupo identifica verbos en imperativo, sustantivos de ingredientes y adjetivos en las recetas leídas. Reflexionamos: ¿Qué aprendimos de las comidas bolivianas? ¿Cómo usamos los sustantivos, adjetivos y verbos al escribir? El recetario queda en la biblioteca del aula. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El recetario del aula',
          'Escritura de recetas de comidas bolivianas con verbos en imperativo, sustantivos y adjetivos, integrando lengua e identidad culinaria.',
          'productiva', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Comprensión lectora
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Los exploradores de textos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra reparte dos textos breves sobre el cóndor: el Texto A es un fragmento de leyenda andina (el cóndor mensajero del sol) y el Texto B es una descripción expositiva del cóndor andino (su envergadura, su alimentación). Los estudiantes leen ambos en silencio y comentan: ¿Son iguales? ¿En qué se diferencian? (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Construimos un cuadro comparativo: el texto NARRATIVO tiene personajes, cuenta una historia y usa el pasado; el texto EXPOSITIVO explica información real, es objetivo y define o describe. Aprendemos que la idea principal del narrativo es el "mensaje del cuento" y la del expositivo es "la información más importante". Practicamos hallar el significado de una palabra por su contexto. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'En grupos de 3, eligen uno de los dos textos y completan un organizador gráfico con: tipo de texto, tema, idea principal (una oración) y dos ideas secundarias. Luego escriben un resumen de 2 o 3 oraciones que capture la idea principal. Los organizadores se comparten entre grupos del mismo y de distinto tipo de texto. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Un representante de cada grupo presenta su organizador y su resumen. La clase verifica si la idea principal capturada es la más importante del texto. Reflexionamos: ¿Por qué es útil distinguir tipos de texto? ¿Cuándo leemos textos expositivos en la vida real (instrucciones, enciclopedias, artículos)? Dejamos un texto expositivo nuevo para analizar de tarea. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los exploradores de textos',
          'Comparación de un texto narrativo y uno expositivo sobre el mismo tema, con organizador gráfico de idea principal.',
          'investigativa', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: Adivina de qué trata
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra lee en voz alta un texto breve (6-8 líneas) sobre un tema de interés. Presenta 3 opciones de idea principal: una demasiado general, una correcta y un detalle secundario. El grupo vota con tarjetas de color y discute por qué una es correcta y las otras no. Explicamos la mecánica del juego: equipos, puntos y turnos. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos 3 estrategias para hallar la idea principal: leer el primer y el último párrafo; preguntarse "¿de qué trata principalmente?"; y verificar que la opción elegida "abrace" todo el texto, no solo una parte. Advertimos que las opciones trampa son siempre demasiado grandes (dicen de más) o demasiado pequeñas (son un detalle). (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Dividimos la clase en 4 equipos. La maestra tiene 6 textos breves con su pregunta de idea principal. En cada ronda lee un texto, los equipos deliberan un minuto y el vocero anuncia la respuesta (1 punto por acierto). Tras cada ronda discutimos por qué la respuesta correcta lo es. Al final sumamos el marcador y anunciamos al equipo ganador. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Conversamos: ¿Qué estrategia usaron más? ¿Cuál fue el texto más difícil y por qué? Cada estudiante escribe en su cuaderno, con sus palabras, la estrategia que le resultó más útil. Reflexionamos: ¿Cómo usar esta habilidad al leer textos de Ciencias o Sociales? Cada equipo recomienda al grupo el texto que le pareció más interesante. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Adivina de qué trata',
          'Juego por equipos para identificar la idea principal eligiendo entre 3 opciones, con estrategias explícitas de comprensión.',
          'ludica', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INTEGRADA: El periódico del aula integrado
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra trae periódicos locales y muestra sus secciones: noticias, deportes, cultura, ciencia y pasatiempos. En grupos, los estudiantes exploran los periódicos e identifican qué tipos de texto hay y cuál es expositivo, narrativo o instructivo. Presentamos la misión: producir un periódico del aula con 4 secciones, y asignamos roles. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos a usar el vocabulario en contexto: cuando no sabemos una palabra, leemos las que la rodean para deducir su significado. Practicamos con 3 palabras de un artículo científico antes de buscarlas en el diccionario. Repasamos los géneros que cada equipo producirá: noticia, artículo expositivo y problema matemático. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'El Equipo 1 (Noticias) escribe 2 noticias de la escuela; el Equipo 2 (Ciencias) un artículo expositivo sobre un tema de Ciencias Naturales del trimestre con su idea principal; el Equipo 3 (Sociales) un artículo sobre un tema cultural boliviano con vocabulario en contexto; y el Equipo 4 (Pasatiempos) un problema matemático y una sopa de letras. La maestra, como editora jefe, revisa los textos y los monta en una hoja kraft grande. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Exhibimos el periódico en el pasillo y un representante de cada equipo presenta su sección en 30 segundos. En el aula reflexionamos: ¿Qué tipo de texto fue más difícil de escribir? ¿Cómo usamos el vocabulario en contexto? Cada estudiante escribe en una tarjeta "Hoy aprendí que…" y las pegamos en la portada del periódico. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El periódico del aula integrado',
          'Proyecto integrador: producción de un periódico del aula con noticia, artículo expositivo y sección matemática, articulando varias áreas.',
          'integrada', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;

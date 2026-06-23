-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2G · CATÁLOGO SEP · PRIMARIA 3° · TRIMESTRE 2
-- Consolidado de 4 áreas core: Comunicación y Lenguajes, Matemática,
-- Ciencias Naturales y Ciencias Sociales.
-- 4 áreas × 3 contenidos × 3 secuencias = 36 secuencias + 144 momentos
-- Alineado a RM N°0001/2026. Patrón DO $seed$ (pool compartido por área).
-- Ejecutar DESPUÉS de schema-v2.sql.
-- Consolidado desde scripts/ (mismo enfoque que iteracion-2c).
-- ════════════════════════════════════════════════════════════════════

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


-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Matemática · Primaria · 3° · Trimestre 2
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_concreto uuid; v_rec_medida uuid; v_rec_fracc uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 2, 1,
     'Desarrollamos el pensamiento lógico-matemático mediante el aprendizaje de la división, las fracciones simples y las medidas de longitud y tiempo, aplicándolos a situaciones de la vida cotidiana y comunitaria, para fortalecer la resolución de problemas y la convivencia productiva.',
     1, ARRAY['Educación productiva y comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 2, 1,
     'Aplicamos la división como reparto equitativo, reconocemos las fracciones de uso cotidiano (1/2, 1/3, 1/4) y utilizamos unidades de longitud y tiempo mediante juegos, mediciones reales y proyectos productivos en el aula y la familia.',
     2, ARRAY['Educación productiva', 'Educación matemática para la vida']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SER',
     'Demuestra perseverancia en la resolución de problemas, comparte estrategias con sus compañeros y valora el sentido práctico de las matemáticas en la vida cotidiana.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SABER',
     'Identifica la división como reparto equitativo, reconoce fracciones simples (medio, tercio, cuarto) y conoce las unidades básicas de longitud (cm, m) y tiempo (hora, día, semana).',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'HACER',
     'Resuelve divisiones sencillas, representa fracciones con material concreto, mide longitudes con regla y registra el paso del tiempo en relojes y calendarios de la vida cotidiana.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Texto de aprendizaje de Matemática - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos de división, fracciones y medidas.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Material concreto para reparto y fracciones',
     'Semillas grandes (porotos, maíz), tapitas, palitos, frutas y panes para repartir, papel de colores para recortar fracciones, cuerdas para representar medidas.') RETURNING id INTO v_rec_concreto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Reglas, cintas métricas y reloj de aula',
     'Reglas de 30 cm (una por estudiante), una cinta métrica de 1 m o 1.5 m, un reloj de pared con números visibles, un calendario del año en curso.') RETURNING id INTO v_rec_medida;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Tarjetas de fracciones y rompecabezas',
     'Conjunto de tarjetas con dibujos de fracciones (medios, tercios, cuartos) usando círculos, cuadrados y barras. Rompecabezas de fracciones para armar.') RETURNING id INTO v_rec_fracc;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_concreto, v_rec_medida, v_rec_fracc];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 2,
     'La división como reparto equitativo',
     'Concepto de división. Reparto en partes iguales. Tablas de dividir hasta 10. Resolución de problemas sencillos de la vida cotidiana.',
     1, 4, 'Educación productiva') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 2,
     'Fracciones simples: medios, tercios y cuartos',
     'La fracción como parte de un todo. Representación gráfica. Las fracciones 1/2, 1/3, 1/4 en situaciones cotidianas: cocina, reparto, dinero.',
     2, 4, 'Educación productiva') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 2,
     'Medidas de longitud y tiempo',
     'Unidades de longitud: centímetro y metro. Uso de la regla y la cinta métrica. Unidades de tiempo: hora, día, semana, mes. Lectura del reloj y el calendario.',
     3, 4, 'Educación matemática para la vida') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: La división como reparto equitativo
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: El reparto justo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Empezamos con una historia: "Pedrito tiene 12 caramelos y quiere repartirlos entre sus 4 amigos. ¿Cuántos caramelos le tocan a cada uno?". Usamos tapitas, semillas o papelitos para representar los caramelos. En grupos, los estudiantes hacen el reparto físicamente: separan 12 objetos en 4 montoncitos iguales. Comparamos los resultados. Después la maestra propone otros problemas: 15 panes para 5 niños, 18 lápices para 6 amigos, 20 mandarinas para 4 personas. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que la DIVISIÓN es REPARTIR EN PARTES IGUALES. Conocemos el símbolo ÷ y los términos: DIVIDENDO (cuántos hay), DIVISOR (entre cuántos repartimos), COCIENTE (cuántos toca a cada uno). Ejemplo: 12 ÷ 4 = 3. Aprendemos a leer: "doce dividido entre cuatro es igual a tres". Practicamos divisiones de las tablas: 2, 5, 10, después 3, 4, 6. Hacemos un cartel grande con la "Tabla del reparto justo". (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Jugamos al "Repartidor del 3°": cada estudiante recibe una tarjeta con un problema de reparto (ej: "Repartir 24 galletas entre 6 niños"). Los compañeros, en parejas, resuelven con material concreto y escriben la división en su cuaderno. Después intercambian tarjetas con otra pareja. Al final cada estudiante inventa su propio problema de reparto de su vida cotidiana (con hermanos, animales, dulces) y lo dibuja en una cartulina. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Por qué es importante repartir en partes iguales? ¿Qué pasa cuando el reparto no es justo? ¿En qué situaciones de mi familia hacemos divisiones? ¿Qué problema me costó más resolver hoy? Compartimos un caso de "reparto justo" de la vida real. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El reparto justo',
          'Reparto físico con semillas/tapitas, juego del repartidor con tarjetas y problemas inventados de la vida cotidiana.',
          'ludica', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CULTURAL: La cosecha de la familia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Qué se cosecha en tu familia o en tu pueblo? ¿Cómo se reparte? La maestra cuenta una historia: "Don Mariano cosechó 30 papas y las quiere repartir entre sus 5 hijos para que cada uno tenga lo mismo". Usamos papas reales o piedritas y representamos. Discutimos: ¿qué pasa si tiene 31? ¿qué hace con la que sobra? Compartimos cómo se reparte en nuestras casas la cosecha, la comida, el dinero. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos sobre la DIVISIÓN EXACTA (cuando no sobra nada: 30 ÷ 5 = 6) y la DIVISIÓN INEXACTA o con RESIDUO (cuando sobra: 31 ÷ 5 = 6 y sobra 1). Conocemos el concepto de RESIDUO. Vinculamos con prácticas de la vida boliviana: el "ayni" como ayuda mutua, el "minka" como trabajo comunitario, donde el reparto del fruto se hace siempre con justicia. Aprendemos que en la cultura andina y amazónica el reparto equitativo es un valor fundamental. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora "Mi cuaderno de cosechas": dibuja al menos 3 situaciones reales de su familia donde se hace un reparto (la comida, los caramelos, las tareas de casa, el dinero para la merienda). Escribe la operación de división correspondiente. Después, en grupos, los estudiantes inventan una historia del "ayni del 3°": un problema de división con residuo donde se debe decidir qué hacer con lo que sobra (compartirlo, guardarlo, regalarlo). Presentan sus historias. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Qué aprendí del reparto en mi familia? ¿Por qué nuestros abuelos siempre han repartido todo? ¿Qué hago yo cuando algo sobra: lo guardo o lo comparto? ¿Cómo aplica el ayni en mi vida diaria? Compartimos un valor que aprendimos del reparto justo. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La cosecha de la familia',
          'Reparto con cosecha familiar, ayni y minka, división exacta vs con residuo en contexto cultural boliviano.',
          'cultural', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 PRODUCTIVA: La empresa del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Sabes cuánto cuesta una galleta? ¿Cuánto el pan? Si compras una bolsa de caramelos, ¿cuántos hay y cuánto cuesta cada uno? La maestra propone que el 3° forme una "Empresa del aula": imagina que producen 60 galletas para vender en el recreo a sus compañeros, y deben repartir las ganancias entre los 12 trabajadores. Empezamos a planear con materiales (papelitos como galletas, tapitas como bolivianos). (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a APLICAR la división en situaciones productivas: si producimos 60 galletas y queremos vender en bolsitas de 5, ¿cuántas bolsitas haremos? (60 ÷ 5 = 12 bolsitas). Si la ganancia total es Bs. 36 y somos 12 trabajadores, ¿cuánto le toca a cada uno? (36 ÷ 12 = 3). Aprendemos también el concepto de TOTAL, AGRUPACIÓN y REPARTO de ganancias. Conocemos cómo en una empresa todo se planifica con divisiones y multiplicaciones. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'En grupos de 4-5, los estudiantes forman "mini-empresas del aula" y eligen un producto imaginario para vender (jugos, panes, galletas, manualidades). Para cada producto deciden: cantidad total a producir, precio unitario, número de "trabajadores", cómo repartir las ganancias. Resuelven 3 divisiones por grupo y las escriben en una cartulina como "Plan de mi empresa". Presentan al curso. La maestra los felicita con monedas didácticas de premio. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como empresarios: ¿Qué fue lo más difícil de planificar mi empresa? ¿Por qué necesitamos las matemáticas para emprender? ¿En qué situaciones de mi casa hay "empresa" (negocio, taller, tienda)? ¿Qué le contaré a mi familia sobre mi plan? Compartimos lo que aprendimos sobre planificación. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La empresa del aula',
          'Mini-empresas: producción, agrupación en bolsitas, reparto de ganancias entre trabajadores. Matemática aplicada al emprendimiento.',
          'productiva', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Fracciones simples
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 LÚDICA: La pizza fraccionada
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'La maestra trae círculos grandes de cartulina (uno por grupo) que serán "pizzas". Los estudiantes en grupos las recortan: una pizza en 2 partes iguales (medios), otra en 3 (tercios), otra en 4 (cuartos). Juegan a "vender pedazos": ¿quién quiere 1 medio? ¿quién 1 tercio? ¿quién 2 cuartos? Comparan tamaños: ¿qué pedazo es más grande, 1/2 o 1/4? Lo verifican visualmente. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que la FRACCIÓN es una PARTE de un TODO. Conocemos los términos: NUMERADOR (arriba, las partes que tomamos) y DENOMINADOR (abajo, en cuántas partes está dividido el todo). Las fracciones más usadas son: 1/2 (un medio), 1/3 (un tercio), 1/4 (un cuarto). Aprendemos a leerlas y a representarlas en círculos, cuadrados y barras. Comparamos: 1/2 > 1/3 > 1/4 (mientras más partes, más pequeño cada pedazo). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora "Mi álbum de fracciones": dibuja en su cuaderno 6 figuras (3 círculos, 3 cuadrados) y las divide en medios, tercios y cuartos, pintando con colores diferentes cada parte. Bajo cada figura escribe la fracción correspondiente. Después jugamos al "Bingo de fracciones": la maestra dice "tengo 3/4 de pizza", "tengo 1/2 manzana", y los estudiantes marcan en sus tarjetas. Quien complete su tarjeta gana un aplauso del curso. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Qué fracción me costó más entender? ¿Dónde veo fracciones en mi casa? (medio pan, un cuarto de queso, media hora). ¿Qué fracción uso más en la vida diaria? ¿Cómo voy a explicar a mi familia lo que aprendí? Compartimos un ejemplo de fracción de la vida real. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La pizza fraccionada',
          'Pizzas de cartulina, recortes en medios/tercios/cuartos, álbum de fracciones y Bingo de fracciones.',
          'ludica', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 PRODUCTIVA: La cocina del 3°
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Ayudas a cocinar en casa? ¿Has visto cómo se mide la harina, el arroz, el azúcar? La maestra trae una receta sencilla en papelógrafo: "Marraqueta del 3°: 2 tazas de harina, 1/2 taza de agua, 1/4 cucharadita de sal, 1/3 de cucharadita de levadura". Los estudiantes en grupos imaginan que van a preparar la receta y miden con cucharas, vasos y tazas. Conversamos: ¿qué pasa si ponemos 1 cucharadita en vez de 1/4? (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que las FRACCIONES son fundamentales en la cocina: las recetas usan medios, tercios, cuartos para medir ingredientes. Conocemos las EQUIVALENCIAS sencillas: 2/4 = 1/2, 4/4 = 1 entero, 2/2 = 1 entero. Aprendemos a SUMAR fracciones de igual denominador: 1/4 + 1/4 = 2/4 = 1/2. Repasamos el cálculo "cuánta harina necesito si quiero hacer el doble de la receta" (2 tazas × 2 = 4 tazas). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elige una receta de su casa o inventa una (jugo, ensalada, marraqueta, api, sopa) y elabora "Mi tarjeta de receta del 3°" con: nombre, ingredientes con fracciones, y dibujos. Después en grupos comparan recetas y resuelven 3 problemas matemáticos: "Si la receta es para 4 personas y somos 8, ¿cuánta harina necesito?" / "Si solo tengo 1/2 taza de azúcar, ¿alcanza para esta receta?". Armamos un "Recetario fraccionado del 3°". (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como pequeños cocineros: ¿Qué fracción uso más cuando ayudo a cocinar? ¿Por qué es importante medir bien? ¿Qué receta de la familia me trae mejores recuerdos? ¿Voy a ayudar más en casa a cocinar? Compartimos qué receta queremos hacer con nuestra familia este fin de semana. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La cocina del 3°',
          'Recetas reales con fracciones, equivalencias 2/4=1/2, ajustar receta para más comensales. Recetario colectivo.',
          'productiva', 4, 'mixto', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 CREATIVA: El mural de fracciones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Empezamos observando obras de arte (cuadros, mosaicos, banderas) donde haya divisiones del espacio en partes iguales. La maestra muestra ejemplos: la bandera boliviana dividida en 3 franjas iguales (cada una 1/3), un cuadro con 4 cuadrantes (cada uno 1/4), un mosaico con 2 mitades (1/2). Los estudiantes observan y conversan: ¿qué fracción ven en cada uno? ¿Pueden inventar su propia obra? (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a REPRESENTAR FRACCIONES con diferentes figuras geométricas: en CÍRCULO (más usado), en RECTÁNGULO/CUADRADO (común en arquitectura y diseño), en BARRAS (común en gráficas). Conocemos que en la naturaleza también hay fracciones: una manzana cortada por la mitad (1/2), una rebanada de pan (1/4 del pan total), las patas de un perro (4 de 4 partes iguales = 4/4 = 1 entero). Aprendemos a colorear fracciones de forma artística. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos "El mural de fracciones del 3°" en un papelógrafo grande pegado en la pared. Cada estudiante recibe un cuadrado o círculo en blanco y debe dividirlo creativamente en medios, tercios o cuartos, pintando cada parte de un color diferente con motivos libres (figuras geométricas, animalitos, paisajes pequeños). Bajo cada obra escribe la fracción que predomina. Pegamos todas las obras en el mural y firmamos como "artistas del 3°". (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como artistas-matemáticos: ¿Qué fracción usé en mi obra y por qué? ¿Qué obra de mis compañeros me gustó más? ¿Cómo se mezclan el arte y la matemática? ¿Veré las fracciones diferentes en mi entorno desde ahora? Compartimos un lugar de la escuela o la casa donde habrá fracciones que antes no veíamos. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El mural de fracciones',
          'Arte y matemática: representación creativa de fracciones en figuras geométricas. Mural colaborativo del aula.',
          'creativa', 4, 'mixto', 'bs_10_30', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Medidas de longitud y tiempo
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Los detectives de medidas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Nos transformamos en "Detectives de medidas" con regla y libreta. Conversamos: ¿cuánto crees que mide tu lápiz? ¿y tu mesa? ¿y el aula? Hacemos primero estimaciones con las manos extendidas. Después salimos a medir con reglas y cinta métrica todo lo que podamos: nuestro lápiz, el cuaderno, la mesa, la silla, la puerta, el ancho del aula. Anotamos las medidas y comparamos con nuestras estimaciones iniciales. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las unidades de LONGITUD: CENTÍMETRO (cm) para cosas pequeñas (el lápiz mide 15 cm), METRO (m) para cosas grandes (la puerta mide 2 m). Conocemos la equivalencia básica: 1 metro = 100 centímetros. Aprendemos a leer la regla (líneas pequeñas = mm, líneas grandes = cm) y a medir correctamente (poner el 0 en el inicio del objeto). Practicamos a convertir: 1 m = 100 cm, 1/2 m = 50 cm, 1/4 m = 25 cm. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos "El informe del detective de medidas": cada estudiante mide 10 objetos del aula y registra en una tabla con 3 columnas (objeto, mi estimación, medida real con la regla). Después en grupos compiten: ¿qué grupo midió con más precisión? ¿cuál hizo mejores estimaciones? Finalmente, cada grupo mide algo grande (largo del aula, alto de la pizarra) con la cinta métrica y registra los resultados. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como detectives: ¿Qué estimación me sorprendió más? ¿En qué fui más exacto? ¿En qué fallé más? ¿Para qué me sirve medir en la vida diaria? ¿Qué quiero medir en mi casa esta semana? Compartimos un objeto curioso que queremos medir en casa. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los detectives de medidas',
          'Estimación vs medición real con regla y cinta métrica. Informe del detective con tabla de comparaciones.',
          'investigativa', 4, 'mixto', 'bs_10_30', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El reloj viviente
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Salimos al patio y dibujamos con tiza un gran reloj en el suelo: un círculo grande con números del 1 al 12. Algunos estudiantes se ponen como números, 2 estudiantes son las manecillas (uno la corta = horas, otro la larga = minutos). Jugamos: la maestra dice una hora ("9 en punto", "12 y media") y las manecillas-niños se colocan correctamente. Después jugamos al "Reloj parlante": cada niño dice qué hace en su casa a esa hora. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las unidades de TIEMPO: SEGUNDO, MINUTO, HORA, DÍA, SEMANA, MES, AÑO. Conocemos las equivalencias: 1 minuto = 60 segundos, 1 hora = 60 minutos, 1 día = 24 horas, 1 semana = 7 días, 1 mes ≈ 30 días, 1 año = 12 meses. Aprendemos a leer el reloj de manecillas: hora en punto (10:00), media (10:30), y cuarto (10:15), tres cuartos (10:45). Conocemos también el reloj digital. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora "Mi día en el reloj": dibuja 6 relojes en su cuaderno y dibuja las manecillas marcando los momentos importantes de su día (despertarme: 6:30, llegar al colegio: 7:30, almuerzo: 12:00, hacer tareas: 16:00, cenar: 19:00, dormir: 21:00). Al lado de cada reloj escribe la actividad. Después armamos el "Calendario del 3°" en un papelógrafo grande del mes con días, semanas, fechas especiales (cumpleaños, feriados, pruebas). (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿En qué cosas me sirve saber leer la hora? ¿Cuánto tiempo dedico a estudiar al día? ¿Cuál es mi momento favorito del día? ¿Por qué el tiempo es valioso? ¿Voy a ser más puntual desde ahora? Cada estudiante comparte su "hora más feliz del día". (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El reloj viviente',
          'Reloj humano en el patio, mi día en relojes y Calendario del 3° con fechas especiales del mes.',
          'ludica', 4, 'basicos', 'bs_0_10', true, 'Patio o cancha para hacer el reloj gigante con tiza.', 7,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INTEGRADA: El cronómetro de la escuela
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Cuánto tiempo te toma llegar a la escuela? ¿Cuánto duran las clases? ¿Cuánto el recreo? Hoy vamos a cronometrar y medir todo en la escuela. La maestra trae cronómetros (o usa celulares) y los grupos miden: ¿cuánto demora alguien en correr de un extremo a otro del patio? ¿cuántos pasos hay desde el aula a la dirección? ¿cuánto mide el perímetro del patio caminando? Anotamos todo. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a INTEGRAR longitud y tiempo: la velocidad es "cuánto recorro en cuánto tiempo". Practicamos problemas combinados: "Si camino 100 metros en 2 minutos, ¿cuánto camino en 4 minutos?". Conocemos también que la jornada escolar dura aprox. 4 horas = 240 minutos. Calculamos: si cada clase es de 40 minutos, ¿cuántas clases hay? Hacemos también cuentas de planificación: "Tengo 30 minutos para hacer tareas, ¿cuántas tareas puedo hacer si cada una dura 10 min?". (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos "El gran informe de medidas del 3°" en grupos. Cada grupo recibe una tarea: 1) Medir el perímetro del patio. 2) Cronometrar cuánto tarda un compañero en correrlo. 3) Medir el largo del aula. 4) Calcular cuántos pasos hay del aula al baño y cuánto tarda ir. Cada grupo presenta sus resultados en un papelógrafo con tabla y dibujo. Cerramos comparando los datos de todos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Qué medida fue la más sorprendente? ¿Tardo más o menos de lo que pensaba en llegar a un lugar? ¿Cómo me organizo mejor con el tiempo? ¿Qué quiero medir/cronometrar en casa? Compartimos un compromiso de mejor uso del tiempo. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El cronómetro de la escuela',
          'Cronometrar y medir en patio/aula/pasillos. Combinación tiempo + longitud, planificación de jornada.',
          'integrada', 4, 'mixto', 'bs_10_30', true, 'Patio, pasillos, aula y dirección de la unidad educativa para mediciones reales.', 7,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;



-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Naturales · Primaria · 3° · Trimestre 2
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_lab uuid; v_rec_lupa uuid; v_rec_semillas uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2, 1,
     'Desarrollamos la comprensión del agua y sus estados, las partes y funciones de las plantas y la clasificación de los animales, mediante la observación, la experimentación sencilla y el cuidado de seres vivos, para fortalecer la conciencia ambiental y la convivencia armónica con la Madre Tierra.',
     1, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2, 1,
     'Identificamos los estados y el ciclo del agua, reconocemos las partes de la planta y su utilidad, y clasificamos a los animales según sus características, a través de experimentos, cultivos y observación de la fauna, valorando el cuidado de la naturaleza y los recursos de nuestra comunidad.',
     2, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SER',
     'Valora el agua y los seres vivos como parte de la Madre Tierra, demuestra responsabilidad en el cuidado de plantas y animales y muestra actitudes de respeto y solidaridad en el trabajo en equipo.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SABER',
     'Conoce los estados y el ciclo del agua, las partes de la planta y sus funciones, y los criterios de clasificación de los animales (vertebrados e invertebrados, hábitat y alimentación).',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'HACER',
     'Realiza experimentos sencillos sobre los estados del agua, cultiva y observa el crecimiento de una planta y elabora cuadros de clasificación de animales de su entorno.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Naturales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre el agua, las plantas y los animales.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Material para experimentos con agua',
     'Recipientes transparentes, agua, hielo, una olla o jarra caliente (con apoyo del docente), platos, plástico transparente, sal, colorante vegetal, vasos.') RETURNING id INTO v_rec_lab;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Lupas, cartulinas y material de observación',
     'Lupas sencillas, cartulinas, marcadores, lápices de colores, hojas para registro, cinta adhesiva, imágenes de animales y plantas.') RETURNING id INTO v_rec_lupa;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Semillas, vasos y tierra para cultivo',
     'Semillas de poroto o maíz, vasos descartables o botellas recortadas, algodón, tierra, agua, etiquetas para registrar el crecimiento.') RETURNING id INTO v_rec_semillas;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_lab, v_rec_lupa, v_rec_semillas];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2,
     'El agua: estados, ciclo y cuidado',
     'El agua en la naturaleza. Estados del agua: sólido, líquido y gaseoso. El ciclo del agua: evaporación, condensación y precipitación. La importancia del agua para la vida y su cuidado en la comunidad.',
     1, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2,
     'Las plantas: partes, funciones y utilidad',
     'Partes de la planta: raíz, tallo, hojas, flor y fruto. Funciones de cada parte. Lo que la planta necesita para vivir: agua, luz, aire y suelo. Utilidad de las plantas: alimento, medicina, oxígeno. Plantas de Bolivia.',
     2, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2,
     'Los animales: clasificación y hábitats',
     'Animales vertebrados e invertebrados. Clasificación por alimentación: herbívoros, carnívoros y omnívoros. Hábitats: terrestre, acuático y aéreo. Animales de las regiones de Bolivia: altiplano, valles y llanos. El cuidado de los animales.',
     3, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: El agua
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: Los estados del agua en vivo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos: ¿Dónde vemos agua en nuestra comunidad? ¿El agua siempre está líquida? ¿Han visto hielo, vapor, escarcha? La maestra muestra un cubo de hielo, agua en un vaso y el vapor de una jarra caliente. Los estudiantes observan y describen qué ven en cada caso. Anotamos sus ideas previas en la pizarra. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que el agua tiene 3 estados: SÓLIDO (hielo, nieve, granizo), LÍQUIDO (ríos, lluvia, agua del grifo) y GASEOSO (vapor, nubes). El agua cambia de estado con el calor y el frío: con calor se derrite y se evapora; con frío se congela. Relacionamos cada estado con ejemplos de Bolivia: la nieve del Illimani, los ríos de los llanos, el vapor de las ollas. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Realizamos experimentos por grupos. Experimento 1: ponemos hielo en un plato y observamos cómo se derrite (sólido → líquido). Experimento 2: la maestra calienta agua y observamos el vapor y cómo empaña un plato frío encima (líquido → gaseoso → condensación). Cada grupo registra en una ficha con dibujos qué observó y qué estado del agua vio. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo comparte su ficha de observación. Reflexionamos: ¿Qué hace que el agua cambie de estado? ¿Por qué es importante entender esto? Conversamos sobre el valor del agua: ¿de dónde viene el agua que tomamos? ¿cómo podemos cuidarla? Cada estudiante propone una acción para no desperdiciar agua en casa. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los estados del agua en vivo',
          'Experimentos de observación de los cambios de estado del agua (derretir y evaporar) con registro en ficha y reflexión sobre su cuidado.',
          'investigativa', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 LÚDICA: El viaje de la gotita
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra cuenta el cuento de "Gotita", una gota de agua que viaja por el mundo. Los estudiantes escuchan y luego responden: ¿Por dónde viajó Gotita? ¿Subió al cielo? ¿Volvió a bajar? Recogemos sus ideas sobre cómo el agua sube y baja en la naturaleza. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos el CICLO DEL AGUA con 3 pasos: EVAPORACIÓN (el sol calienta el agua de ríos y lagos y sube como vapor), CONDENSACIÓN (el vapor se enfría arriba y forma las nubes) y PRECIPITACIÓN (cae como lluvia, nieve o granizo). Dibujamos el ciclo en la pizarra con flechas. Relacionamos con el clima de nuestra región. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Jugamos a "El viaje de la gotita": el aula se divide en 3 estaciones (río, nube, lluvia) y los estudiantes, con un collar de gota, se mueven entre estaciones según una ruleta o un dado que indica el paso del ciclo. Después, cada estudiante elabora una rueda del ciclo del agua en cartulina con las 3 fases dibujadas y rotuladas. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada estudiante explica su rueda del ciclo del agua a un compañero usando las palabras evaporación, condensación y precipitación. Reflexionamos: ¿El agua se acaba o se recicla en la naturaleza? ¿Por qué entonces debemos cuidarla? Cerramos cantando o repitiendo el recorrido de la gotita. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El viaje de la gotita',
          'Juego de movimiento por estaciones para vivenciar el ciclo del agua, con elaboración de una rueda del ciclo en cartulina.',
          'ludica', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 PRODUCTIVA: Guardianes del agua
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos sobre el agua en nuestra escuela y casa: ¿De dónde viene? ¿Cómo llega? ¿Alguna vez faltó el agua? ¿Qué pasó? Los estudiantes comparten experiencias de cortes de agua o sequía. Hacemos una lista de todos los usos del agua en un día (beber, lavar, cocinar, regar, asearse). (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que el agua dulce es escasa y muy valiosa: solo una pequeña parte del agua del planeta sirve para beber. Conocemos problemas como la contaminación de ríos y el desperdicio. Aprendemos acciones de cuidado: cerrar el grifo, reparar fugas, no botar basura a los ríos, reutilizar el agua. Relacionamos con la idea de la Madre Tierra. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, los estudiantes elaboran afiches de campaña "Guardianes del agua" con un lema y dibujos de buenas prácticas. También diseñan un cartel para pegar junto a los grifos de la escuela ("Cierra la llave"). Si es posible, hacen un recorrido por la escuela para colocar los carteles y revisar si hay fugas. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su afiche y su lema. Asumimos compromisos como "Guardianes del agua" del 3°. Reflexionamos: ¿Qué cambio haré en mi casa desde hoy? ¿Cómo puedo enseñar a mi familia a cuidar el agua? Registramos los compromisos en un mural del aula. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Guardianes del agua',
          'Campaña de cuidado del agua con afiches y carteles para la escuela, partiendo de la realidad del agua en la comunidad.',
          'productiva', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Las plantas
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: El cultivo del 3°
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra muestra una planta completa con raíz, tallo, hojas y, si es posible, flor. Los estudiantes observan con lupa y describen las partes que ven. Conversamos: ¿Qué necesita una planta para crecer? ¿Las plantas comen, beben, respiran? Recogemos sus hipótesis antes de iniciar el cultivo. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes de la planta y su función: la RAÍZ sujeta y absorbe agua; el TALLO sostiene y transporta; las HOJAS capturan la luz y fabrican el alimento; la FLOR permite reproducirse; el FRUTO protege las semillas. Aprendemos qué necesita la planta para vivir: agua, luz, aire y suelo. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante siembra una semilla de poroto en un vaso con algodón húmedo o tierra y lo etiqueta con su nombre. Colocamos los vasos junto a la ventana. Creamos un "diario de la planta" donde, durante los días siguientes, cada estudiante dibujará y anotará el crecimiento (cuándo brota la raíz, el tallo, las hojas) y cuánta agua le dio. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Revisamos los primeros registros del diario de la planta. Reflexionamos: ¿Qué responsabilidad tengo con mi planta? ¿Qué pasa si me olvido de regarla? Relacionamos el cuidado de la planta con el cuidado de la Madre Tierra. Cada estudiante se compromete a cuidar su planta hasta que crezca. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El cultivo del 3°',
          'Siembra de una semilla con diario de observación del crecimiento, vinculando las partes de la planta y sus necesidades.',
          'investigativa', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CULTURAL: Las plantas de mi tierra
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos: ¿Qué plantas crecen cerca de tu casa? ¿Cuáles se comen? ¿Cuáles sirven de remedio? Los estudiantes nombran plantas que conocen (papa, maíz, quinua, coca, manzanilla, eucalipto). La maestra anota y agrupamos en alimenticias, medicinales y otras. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos la utilidad de las plantas: nos dan ALIMENTO (papa, maíz, frutas), MEDICINA (manzanilla, wira wira, eucalipto), OXÍGENO (todas, al respirar), y materiales (madera, fibras). Conocemos plantas propias de Bolivia y su uso en la cultura: la quinua como alimento ancestral, la coca en la tradición andina, plantas medicinales de los abuelos. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante investiga (preguntando en casa) sobre una planta útil de su comunidad y elabora una ficha ilustrada: nombre de la planta, para qué sirve, qué parte se usa y un dato que le contó su familia o abuelos. Reunimos todas las fichas en un "Herbario del 3°: las plantas de mi tierra". Si es posible, pegan una hoja seca real. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada estudiante presenta su planta y comparte el saber familiar que recogió. Reflexionamos: ¿Por qué es importante conocer las plantas de nuestra tierra? ¿Qué saberes nos enseñan los abuelos? Valoramos los conocimientos ancestrales sobre las plantas como parte de nuestra identidad cultural. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Las plantas de mi tierra',
          'Investigación familiar sobre plantas útiles de la comunidad y elaboración de un herbario con saberes ancestrales.',
          'cultural', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 CREATIVA: La planta gigante del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra propone un reto: "Vamos a construir una planta gigante para el aula, ¡pero tiene que tener todas sus partes correctas!" Recordamos juntos qué partes tiene una planta y conversamos cómo podríamos representarlas con materiales reciclados (cartón, papeles, botellas). (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Repasamos las partes de la planta y sus funciones con un esquema en la pizarra, asegurándonos de que todos sepan qué hace la raíz, el tallo, las hojas, la flor y el fruto. Asignamos a cada grupo una parte de la planta para que sea responsable de construirla y de explicar su función. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada grupo construye su parte con materiales reciclados: las raíces con cuerdas o tiras de papel café, el tallo con un tubo de cartón, las hojas con cartulina verde, la flor con papeles de colores y el fruto con papel arrugado. Armamos la planta gigante en una pared del aula y rotulamos cada parte con una tarjeta que dice su nombre y su función. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta la parte que construyó y explica su función ante la clase. Reflexionamos: ¿Qué pasaría si a la planta le faltara una parte? Comprobamos que todas las partes son necesarias y trabajan juntas, igual que nosotros en el equipo. Dejamos la planta gigante como decoración educativa del aula. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La planta gigante del aula',
          'Construcción colaborativa de una planta gigante con material reciclado, rotulando cada parte con su función.',
          'creativa', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Los animales
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Los clasificadores de animales
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra muestra imágenes de varios animales (vaca, pez, águila, lombriz, mariposa, llama, sapo). Los estudiantes los observan y proponen formas de agruparlos: ¿Por dónde viven? ¿Por lo que comen? ¿Por su tamaño? Recogemos las ideas de clasificación que surgen espontáneamente. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos a clasificar animales con varios criterios: por su esqueleto, VERTEBRADOS (tienen huesos, como la vaca y el pez) e INVERTEBRADOS (no tienen huesos, como la lombriz y la mariposa); por su alimentación, HERBÍVOROS, CARNÍVOROS y OMNÍVOROS; y por su hábitat, TERRESTRE, ACUÁTICO y AÉREO. Damos ejemplos de cada grupo. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, los estudiantes reciben tarjetas con imágenes de animales y un cuadro de clasificación de doble entrada. Ubican cada animal según los criterios aprendidos (vertebrado/invertebrado, qué come, dónde vive). Luego cada grupo elige un animal y elabora una ficha completa con su clasificación y un dibujo. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su cuadro de clasificación y su ficha. Verificamos juntos si las clasificaciones son correctas y corregimos los casos dudosos. Reflexionamos: ¿Por qué es útil clasificar a los animales? ¿Qué aprendimos de observar bien antes de agrupar? (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los clasificadores de animales',
          'Clasificación de animales por esqueleto, alimentación y hábitat usando un cuadro de doble entrada y fichas.',
          'investigativa', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 CULTURAL: La fauna de mi Bolivia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos sobre los animales de Bolivia: ¿Qué animales conocen del altiplano? ¿De los valles? ¿De los llanos o la selva? Los estudiantes mencionan la llama, la vicuña, el cóndor, el jucumari (oso andino), el jaguar, el bufeo. La maestra ubica en un mapa de Bolivia las tres grandes regiones. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que cada región de Bolivia tiene su fauna adaptada al clima: en el ALTIPLANO viven la llama, la alpaca, la vicuña y el cóndor; en los VALLES, el jucumari y aves diversas; en los LLANOS y la AMAZONÍA, el jaguar, el bufeo, el caimán y muchas aves. Conocemos que algunos animales están en peligro y debemos protegerlos. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Elaboramos entre todos un gran mapa de Bolivia con sus 3 regiones. Cada estudiante elige un animal boliviano, lo dibuja o recorta y escribe una mini-ficha (nombre, región donde vive, qué come). Pegamos cada animal en su región correspondiente del mapa, creando el "Mapa vivo de la fauna boliviana". (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Recorremos el mapa vivo y cada estudiante presenta su animal y su región. Reflexionamos: ¿Por qué Bolivia tiene tantos animales diferentes? ¿Qué animal me gustaría proteger y por qué? Valoramos la biodiversidad de nuestro país como una riqueza que debemos cuidar. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La fauna de mi Bolivia',
          'Estudio de la fauna de las regiones de Bolivia con un mapa vivo y reflexión sobre la biodiversidad y su cuidado.',
          'cultural', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 LÚDICA: El gran juego de los animales
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Empezamos con el juego "¿Qué animal soy?": un estudiante imita los movimientos y sonidos de un animal y los demás adivinan. Tras varias rondas, conversamos: ¿Cómo supimos qué animal era? ¿Por sus movimientos, su sonido, dónde vive? Esto activa lo que ya saben sobre las características de los animales. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Repasamos las características que distinguen a los animales: si tienen o no huesos (vertebrado/invertebrado), qué comen (herbívoro/carnívoro/omnívoro), cómo se desplazan (caminan, nadan, vuelan, reptan) y dónde viven. Preparamos juntos las "tarjetas pista" con estas características para el juego siguiente. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Jugamos al "Gran juego de los animales" por equipos: cada equipo recibe un animal secreto y debe dar 3 pistas usando las características científicas (ej. "soy vertebrado, vuelo y soy carnívoro") para que los otros equipos adivinen. Cada acierto suma un punto. También jugamos a una lotería de animales con sus clasificaciones. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Sumamos los puntos y felicitamos a todos los equipos. Reflexionamos: ¿Qué características nos ayudaron más a adivinar? ¿Aprendimos a usar las palabras científicas para describir animales? Cada estudiante dice un animal y su clasificación completa antes de cerrar. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El gran juego de los animales',
          'Juegos de adivinanza y lotería para aplicar la clasificación de animales usando vocabulario científico.',
          'ludica', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Sociales · Primaria · 3° · Trimestre 2
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_mapa uuid; v_rec_imagenes uuid; v_rec_papeles uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 2, 1,
     'Reconocemos y valoramos el pasado de nuestra comunidad, las regiones geográficas de Bolivia y la diversidad de sus tradiciones culturales, mediante la indagación con la familia, la observación de mapas y la participación en expresiones culturales, para fortalecer la identidad y el respeto a la diversidad plurinacional.',
     1, ARRAY['Educación intracultural, intercultural y plurilingüe']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 2, 1,
     'Indagamos la historia de nuestra comunidad, identificamos las regiones del Estado Plurinacional de Bolivia y reconocemos sus fiestas, danzas y costumbres, a través del diálogo intergeneracional y el trabajo cooperativo, valorando la riqueza cultural de nuestro país.',
     2, ARRAY['Educación para la convivencia con valores sociocomunitarios']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SER',
     'Valora la historia y las tradiciones de su comunidad y país, respeta la diversidad cultural de las regiones de Bolivia y demuestra actitudes de identidad y orgullo por su origen.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SABER',
     'Reconoce el pasado y los cambios de su comunidad, identifica las regiones geográficas de Bolivia (altiplano, valles y llanos) y conoce las principales fiestas, danzas y costumbres del país.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'HACER',
     'Recoge testimonios de su familia sobre el pasado, ubica las regiones de Bolivia en un mapa y representa una tradición cultural de su comunidad o país.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Sociales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre historia local, geografía de Bolivia y cultura.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Mapa de las regiones de Bolivia',
     'Mapa físico de Bolivia que muestra el altiplano, los valles y los llanos, con ríos, montañas y principales ciudades. Versión de pared y/o imprimible A3.') RETURNING id INTO v_rec_mapa;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Imágenes de fiestas, danzas y vestimentas',
     'Imágenes de danzas y fiestas bolivianas (Carnaval de Oruro, Gran Poder, Pujllay, Chutillos, Anata), trajes típicos de las distintas regiones e instrumentos musicales.') RETURNING id INTO v_rec_imagenes;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Cartulinas, marcadores y fotos antiguas',
     'Cartulinas de colores, marcadores, lápices de colores, papelógrafos y fotos antiguas que los estudiantes traen de casa para reconstruir el pasado de su comunidad.') RETURNING id INTO v_rec_papeles;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_mapa, v_rec_imagenes, v_rec_papeles];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 2,
     'El pasado de mi comunidad',
     'El paso del tiempo: pasado, presente y futuro. Cómo era antes mi comunidad y cómo es ahora. Los antepasados y sus relatos. Fuentes de la historia: fotos, objetos antiguos, testimonios de los abuelos. La línea de tiempo personal y comunitaria.',
     1, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 2,
     'Las regiones de Bolivia: altiplano, valles y llanos',
     'Las tres grandes regiones geográficas de Bolivia. Características del altiplano, los valles y los llanos: clima, paisaje, productos y formas de vida. Ubicación en el mapa. La relación entre el lugar donde vivimos y nuestras costumbres.',
     2, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 2,
     'Fiestas, danzas y tradiciones de Bolivia',
     'Las fiestas y danzas de Bolivia: Carnaval de Oruro, Gran Poder, Pujllay, Anata, Chutillos. Trajes típicos y música. Las tradiciones de mi comunidad. El respeto y la valoración de la diversidad cultural plurinacional.',
     3, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: El pasado de mi comunidad
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: Detectives del pasado
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Cómo era tu comunidad cuando tus papás o abuelos eran niños? ¿Había las mismas calles, casas, autos? Mostramos una foto antigua del lugar (o de una ciudad boliviana) y la comparamos con una actual. Los estudiantes señalan qué cambió y qué sigue igual. Despertamos la curiosidad por el pasado. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que el tiempo tiene PASADO (lo que ya ocurrió), PRESENTE (lo que vivimos hoy) y FUTURO (lo que vendrá). Para conocer el pasado usamos FUENTES: fotos antiguas, objetos viejos y, sobre todo, los testimonios de las personas mayores. Aprendemos qué es una entrevista y cómo se hace una pregunta respetuosa a un abuelo o vecino. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante prepara 3 preguntas para entrevistar en casa a un familiar mayor (¿Cómo era el barrio antes? ¿A qué jugaban? ¿Qué ha cambiado?). Como tarea, hacen la entrevista. En la siguiente clase, cada uno comparte un dato que descubrió y, entre todos, armamos un mural "Así era antes nuestra comunidad" con dibujos y datos. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué fue lo que más me sorprendió del pasado de mi comunidad? ¿Por qué es importante escuchar a los mayores? ¿Qué quiero que se conserve para el futuro? Valoramos a los abuelos como guardianes de la memoria de la comunidad y agradecemos lo que nos contaron. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Detectives del pasado',
          'Entrevista a familiares mayores para reconstruir el pasado de la comunidad y mural comparativo antes/ahora.',
          'investigativa', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CULTURAL: Mi línea de tiempo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre nuestra propia historia: ¿Qué recuerdan de cuando eran bebés? ¿Cuándo aprendieron a caminar, a hablar, a ir a la escuela? Cada estudiante comparte un momento importante de su vida. La maestra introduce la idea de ordenar los hechos según cuándo ocurrieron. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué es una LÍNEA DE TIEMPO: una línea donde marcamos los hechos en el orden en que sucedieron, de los más antiguos a los más recientes. Vemos un ejemplo sencillo en la pizarra (nacimiento → primer diente → caminar → primer día de escuela → hoy). Aprendemos a usar palabras de tiempo: antes, después, primero, luego, ahora. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante elabora su propia línea de tiempo personal en una tira de cartulina, con al menos 5 momentos importantes de su vida, cada uno con un dibujo y el orden correcto. Si tienen fotos de distintas edades, las pegan. Compartimos las líneas de tiempo en una galería del aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada estudiante presenta su línea de tiempo a un compañero, usando las palabras de tiempo aprendidas. Reflexionamos: ¿Cómo he cambiado desde que nací? ¿Qué logros me hacen sentir orgulloso? ¿Cómo me imagino en el futuro? Valoramos nuestro propio camino de crecimiento. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Mi línea de tiempo',
          'Elaboración de una línea de tiempo personal con momentos importantes, introduciendo la noción de orden temporal.',
          'cultural', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: El museo de objetos antiguos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'La maestra trae (o muestra imágenes de) objetos antiguos: una plancha a carbón, una radio vieja, una moneda antigua, una herramienta de campo. Los estudiantes adivinan en un juego: ¿Para qué servía esto? ¿Quién lo usaba? Despertamos la curiosidad sobre cómo vivían las personas antes. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que los OBJETOS también cuentan la historia: nos dicen cómo trabajaban, cómo se vestían y cómo se divertían las personas del pasado. Comparamos un objeto antiguo con su versión actual (la plancha a carbón vs. la eléctrica, la radio antigua vs. el celular). Vemos que las cosas cambian con el tiempo gracias a los inventos. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Organizamos el "Museo del 3°": cada estudiante trae de casa (con permiso) un objeto antiguo o un dibujo de uno, y prepara una tarjeta que diga qué es, para qué servía y de quién era. Montamos el museo en el aula con los objetos exhibidos y sus tarjetas. Por turnos, unos son "guías del museo" y otros "visitantes". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Recorremos el museo y comentamos los objetos más interesantes. Reflexionamos: ¿Qué objeto me gustaría guardar para que en el futuro sepan cómo vivimos hoy? ¿Por qué es valioso conservar las cosas del pasado? Valoramos la memoria familiar y comunitaria que guardan los objetos. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El museo de objetos antiguos',
          'Montaje de un museo de aula con objetos antiguos y sus tarjetas, comparando el pasado y el presente.',
          'ludica', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Las regiones de Bolivia
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Exploradores de las 3 regiones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Mostramos en el mapa de Bolivia las tres regiones. Conversamos: ¿En qué región vivimos nosotros? ¿Conocen otras regiones? ¿Cómo es el clima donde viven, frío o caluroso? Los estudiantes describen el paisaje de su región (montañas, valles, llanuras) a partir de lo que observan a diario. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos las 3 regiones de Bolivia: el ALTIPLANO (frío, alto, donde se cultiva papa y quinua y se cría llamas), los VALLES (clima templado, frutas y maíz, ciudades como Cochabamba y Sucre) y los LLANOS (cálido, selvas y ganadería, ciudades como Santa Cruz y Trinidad). Cada región tiene su clima, sus productos y su forma de vida. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Dividimos la clase en 3 equipos, uno por región. Cada equipo investiga (en el texto y con la maestra) y elabora un cartel de su región con: clima, paisaje, 3 productos típicos, 1 ciudad importante y 1 dibujo. Presentamos los 3 carteles juntos formando el "Mapa de las regiones de Bolivia" en la pared. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada equipo presenta su región. Reflexionamos: ¿En qué se parecen y en qué se diferencian las regiones? ¿Por qué Bolivia es un país tan diverso? ¿Qué región me gustaría visitar y por qué? Valoramos que vivir en regiones distintas nos hace un país rico y variado. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Exploradores de las 3 regiones',
          'Investigación por equipos de las regiones de Bolivia (clima, productos, ciudades) y construcción de un mapa mural.',
          'investigativa', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 PRODUCTIVA: La feria de productos de Bolivia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Qué alimentos comemos que vienen del campo? ¿De dónde vienen la papa, el arroz, las frutas, la carne? Los estudiantes nombran productos y la maestra los va relacionando con las regiones. Despertamos la idea de que cada región nos da diferentes alimentos. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué produce cada región: el ALTIPLANO da papa, quinua, chuño y carne de llama; los VALLES dan maíz, trigo, frutas y verduras; los LLANOS dan arroz, soya, plátano, yuca y ganado. Aprendemos que los productos viajan de una región a otra para que todos podamos alimentarnos: esto es el intercambio. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Organizamos una "Feria de productos de Bolivia": cada grupo representa una región y arma un puesto con dibujos o réplicas de sus productos típicos (hechos en cartulina o traídos de casa). Preparan un pequeño cartel con el nombre de la región y sus productos. Recorremos la feria comprando con "billetes" de juguete e intercambiando productos entre regiones. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Después de la feria reflexionamos: ¿Qué productos de otras regiones probamos hoy en la feria? ¿Por qué necesitamos los productos de todas las regiones? Valoramos el trabajo de los agricultores y ganaderos de Bolivia y entendemos que las regiones se complementan y se necesitan unas a otras. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La feria de productos de Bolivia',
          'Feria simulada donde cada región ofrece sus productos típicos, mostrando el intercambio y la complementariedad regional.',
          'productiva', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 LÚDICA: El gran viaje por Bolivia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Proponemos un juego: "Vamos a viajar por toda Bolivia sin salir del aula." Mostramos el mapa y preguntamos: ¿Por dónde empezamos? ¿Qué nos pondríamos para ir al altiplano frío? ¿Y para los llanos calurosos? Activamos lo que saben sobre el clima y el paisaje de cada región. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Repasamos las características de cada región (clima, paisaje, productos, animales, ropa adecuada) y las ciudades principales. Preparamos juntos las "estaciones" del viaje: una para el altiplano, una para los valles y una para los llanos, con las pistas y características de cada una. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Jugamos "El gran viaje por Bolivia": el aula se organiza en 3 estaciones (regiones). Por grupos, los estudiantes "viajan" con un pasaporte y en cada estación deben resolver un reto (identificar productos de esa región, vestir un muñeco según el clima, ordenar tarjetas). Cada reto superado les da un sello en el pasaporte. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Al terminar el viaje, los grupos muestran sus pasaportes sellados. Reflexionamos: ¿Qué región me gustó más conocer? ¿Qué aprendí de cada una? ¿Por qué es lindo que Bolivia tenga tantos paisajes diferentes? Cerramos valorando la diversidad geográfica de nuestro país. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El gran viaje por Bolivia',
          'Juego de estaciones por las 3 regiones con retos y pasaporte, para afianzar sus características geográficas.',
          'ludica', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Fiestas, danzas y tradiciones
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 CULTURAL: El carnaval de las danzas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Mostramos imágenes o un video corto de danzas bolivianas (Caporales, Morenada, Tinku, Pujllay). Los estudiantes observan los trajes, los colores y los movimientos. Conversamos: ¿Han visto estas danzas? ¿En qué fiesta? ¿Alguien de tu familia ha bailado? Recogemos sus experiencias con las fiestas. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos sobre las grandes fiestas de Bolivia y sus danzas: el Carnaval de Oruro (Obra Maestra de la Humanidad) con la Diablada y la Morenada; la Fiesta del Gran Poder en La Paz; el Pujllay de Tarabuco; el Anata andino; los Chutillos de Potosí. Cada danza cuenta una historia y expresa la fe y la alegría de su pueblo. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante elige una danza boliviana y elabora una ficha ilustrada: nombre de la danza, de qué región o fiesta es, cómo es el traje y qué representa. Coloreamos los trajes con sus colores típicos. Reunimos las fichas en un "Álbum de danzas de Bolivia". Si es posible, aprendemos algunos pasos de una danza sencilla. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada estudiante presenta su danza. Reflexionamos: ¿Por qué son importantes las fiestas y danzas para los bolivianos? ¿Qué siente la gente al bailar? Valoramos las danzas como parte de nuestra identidad y como un patrimonio que debemos conocer y respetar. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El carnaval de las danzas',
          'Estudio de las danzas y fiestas de Bolivia con un álbum ilustrado de danzas y valoración del patrimonio cultural.',
          'cultural', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: La fiesta de mi comunidad
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre las fiestas de nuestra propia comunidad: ¿Qué fiestas se celebran en tu barrio o pueblo? ¿La fiesta del santo patrono, el aniversario, alguna feria? ¿Qué se come, qué se baila, qué se hace? Cada estudiante comparte una fiesta que conoce y disfruta. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que las TRADICIONES son las costumbres que se transmiten de generación en generación: las fiestas, las comidas típicas, la música, los juegos. Cada comunidad tiene sus propias tradiciones que la hacen única. Aprendemos que cuidar nuestras tradiciones es cuidar nuestra identidad y nuestras raíces. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Preparamos una pequeña "Fiesta de mi comunidad" en el aula. Los estudiantes, en grupos, organizan distintos aspectos: un grupo dibuja la decoración típica, otro prepara un cartel con las comidas tradicionales, otro investiga la música y otro representa una costumbre. Montamos un rincón festivo y, si se puede, compartimos una comida o dulce típico traído de casa. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Disfrutamos juntos del rincón festivo y reflexionamos: ¿Por qué son importantes las fiestas de nuestra comunidad? ¿Qué tradición quiero que nunca se pierda? ¿Cómo puedo participar para mantenerla viva? Valoramos nuestras propias tradiciones con orgullo y compromiso. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La fiesta de mi comunidad',
          'Recreación de una fiesta tradicional de la comunidad para valorar las costumbres locales como parte de la identidad.',
          'productiva', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: El mural de la diversidad
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre la diversidad de Bolivia: ¿Todos hablamos igual? ¿Todos nos vestimos igual? ¿Conocen idiomas como el quechua, el aymara o el guaraní? Los estudiantes comparten palabras, comidas o costumbres de distintos pueblos. Reconocemos que Bolivia tiene muchas culturas conviviendo. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que Bolivia es un Estado PLURINACIONAL: conviven muchos pueblos indígena originario campesinos con sus idiomas, vestimentas y costumbres (quechuas, aymaras, guaraníes y muchos más). Esta diversidad es una riqueza. Aprendemos el valor del RESPETO: aunque seamos diferentes, todos merecemos el mismo trato y todos somos bolivianos. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Elaboramos entre todos un gran "Mural de la diversidad de Bolivia": cada estudiante aporta un elemento (una persona con traje típico, un instrumento, una comida, una palabra en idioma originario, una bandera o wiphala). Pegamos todos los elementos en un papelógrafo grande creando una imagen colectiva de la Bolivia diversa y unida. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Contemplamos el mural terminado. Reflexionamos: ¿Qué nos une a todos los bolivianos a pesar de ser diferentes? ¿Por qué debemos respetar a quienes hablan otro idioma o tienen otras costumbres? Cada estudiante dice una frase de respeto a la diversidad. Dejamos el mural como símbolo de unidad del aula. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El mural de la diversidad',
          'Construcción colectiva de un mural de la diversidad plurinacional de Bolivia, valorando el respeto y la unidad.',
          'creativa', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 3 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 2;

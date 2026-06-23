-- ════════════════════════════════════════════════════════════════════
-- BUNDLE: Primaria · Trimestre 2 (1°-6°)
-- Generado automáticamente. EJECUTAR UNA SOLA VEZ en el SQL Editor de Supabase.
-- PRERREQUISITO: las tablas del catálogo ya existen (schema-v2.sql aplicado).
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-2g-primaria-3grado-trim2.sql ───────────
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


-- ─────────── iteracion-2h-primaria-3grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2H · CATÁLOGO SEP · PRIMARIA 3° · TRIMESTRE 3
-- Consolidado de 4 áreas core: Comunicación y Lenguajes, Matemática,
-- Ciencias Naturales y Ciencias Sociales.
-- 4 áreas × 3 contenidos × 3 secuencias = 36 secuencias + 144 momentos
-- Alineado a RM N°0001/2026. Patrón DO $seed$ (pool compartido por área).
-- Ejecutar DESPUÉS de schema-v2.sql.
-- Consolidado desde scripts/ (mismo enfoque que iteracion-2c/2g).
-- Cs. Sociales T3 generado desde cero (no existía script previo).
-- ════════════════════════════════════════════════════════════════════

-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Comunicación y Lenguajes · Primaria · 3° · Trimestre 3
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
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3, 1,
     'Desarrollamos el uso correcto de la ortografía y los signos de puntuación, el disfrute y la creación de poesía y textos líricos, y el reconocimiento de palabras de nuestras lenguas originarias, mediante la escritura cuidada, la expresión artística y el diálogo intercultural, para fortalecer la comunicación y la identidad plurilingüe.',
     1, ARRAY['Educación intracultural, intercultural y plurilingüe']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3, 1,
     'Aplicamos reglas básicas de ortografía y los signos de puntuación, creamos poemas, rimas y adivinanzas, y valoramos las lenguas originarias de Bolivia incorporando palabras de uso cotidiano, a través de juegos, recitales y producción escrita, fortaleciendo la riqueza expresiva de la comunicación.',
     2, ARRAY['Educación para la producción']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'SER',
     'Valora la escritura cuidada como muestra de respeto al lector, disfruta de la expresión poética y aprecia las lenguas originarias como parte de la identidad plurinacional.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'SABER',
     'Conoce reglas básicas de ortografía y el uso de los signos de puntuación, las características del texto poético (rima, verso) y palabras de uso común en una lengua originaria de Bolivia.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'HACER',
     'Escribe textos aplicando ortografía y signos de puntuación, crea poemas, rimas y adivinanzas, y emplea palabras de una lengua originaria en situaciones comunicativas sencillas.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Texto de aprendizaje de Comunicación y Lenguajes - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos de ortografía, poesía y lenguas originarias.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'material',
     'Materiales para escritura y recitales',
     'Hojas, cartulinas, marcadores de colores, tarjetas, un micrófono de juguete o de cartón para el recital, masking tape para exponer los poemas.') RETURNING id INTO v_rec_papel;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Comunicación y Lenguajes', 'Primaria', 'material',
     'Poemas, rimas y palabras en lenguas originarias',
     'Selección de poemas y rimas infantiles, adivinanzas bolivianas, y un listado de palabras de uso cotidiano en quechua, aymara o guaraní según la región.') RETURNING id INTO v_rec_libros;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_papel, v_rec_libros];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3,
     'Ortografía y signos de puntuación',
     'Uso de mayúsculas. El punto, la coma y los signos de interrogación y exclamación. Reglas básicas: uso de la "r" y "rr", "c" y "qu", "g" y "j". La separación en sílabas. La escritura cuidada como respeto al lector.',
     1, 4, 'Educación para la producción') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3,
     'Poesía: rimas, versos y adivinanzas',
     'El texto poético: verso y estrofa. La rima: palabras que terminan con sonido parecido. Poemas, canciones, rimas y adivinanzas. La expresión de sentimientos a través de la poesía. Recitación con expresión.',
     2, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Comunicación y Lenguajes', '3°', 3,
     'Nuestras lenguas originarias',
     'Las lenguas originarias de Bolivia: quechua, aymara, guaraní y otras. Palabras de uso cotidiano: saludos, números, nombres de alimentos y animales. El valor de hablar más de una lengua. El respeto a la diversidad lingüística plurinacional.',
     3, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Ortografía y signos de puntuación
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: Los superhéroes de la ortografía
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra escribe en la pizarra una oración con errores divertidos (sin mayúscula, sin punto, con r y rr mal usadas). Los estudiantes, como "detectives ortográficos", encuentran los errores. Conversamos: ¿Por qué nos costó leerla? ¿Para qué sirven las reglas al escribir? (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos reglas básicas: la MAYÚSCULA va al inicio de la oración, en nombres propios y después del punto; el PUNTO cierra una idea. Aprendemos el uso de "r" suave (cara) y "rr" fuerte (carro), y de "c"/"qu" (casa, queso). Cada regla tiene su "superpoder" para escribir bien. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante crea su "carnet de superhéroe ortográfico" con un poder (ej. "El Capitán Mayúscula"). Luego corrigen un texto con errores aplicando las reglas y escriben 3 oraciones propias correctas usando mayúsculas, punto y las reglas de r/rr. Jugamos a un dictado divertido por equipos. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Compartimos las correcciones y verificamos juntos. Reflexionamos: ¿Por qué escribir bien es una forma de respetar a quien nos lee? ¿Qué regla me resultó más útil? Cada estudiante se compromete a cuidar una regla ortográfica en sus próximos escritos. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los superhéroes de la ortografía',
          'Juego de detectives y superhéroes para aplicar mayúsculas, punto y reglas de r/rr y c/qu en la escritura.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 INVESTIGATIVA: El misterio de los signos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra lee una misma oración de dos formas: como pregunta y como afirmación ("Vienes" / "¿Vienes?"). Los estudiantes notan que el tono cambia. Mostramos textos con y sin signos y vemos cuál se entiende mejor. Despertamos la curiosidad por para qué sirven los signos. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos los signos: la COMA (,) marca una pausa breve y separa elementos de una lista; los signos de INTERROGACIÓN (¿?) encierran las preguntas; los de EXCLAMACIÓN (¡!) expresan emoción o sorpresa. En español los signos de pregunta y exclamación se abren y se cierran. Practicamos leyendo con la entonación correcta. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada pareja recibe un texto corto sin signos de puntuación y debe "resolver el misterio" colocando comas, signos de interrogación y exclamación donde corresponda. Luego escriben un diálogo breve entre dos personajes usando preguntas, exclamaciones y una lista separada por comas. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Algunas parejas leen su diálogo con la entonación que marcan los signos. Reflexionamos: ¿Cómo cambian los signos lo que queremos decir? ¿Por qué ayudan a que el lector entienda nuestro mensaje? Valoramos los signos como guías de la lectura y la expresión. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El misterio de los signos',
          'Indagación sobre el uso de coma, interrogación y exclamación puntuando textos y creando diálogos expresivos.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 PRODUCTIVA: El libro de reglas del 3°
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Conversamos: ¿Qué reglas de escritura hemos aprendido este trimestre? Los estudiantes recuerdan las mayúsculas, el punto, la coma, las r/rr. Proponemos un reto productivo: "Vamos a crear nuestro propio libro de reglas para consultarlo siempre que escribamos." (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Repasamos y organizamos todas las reglas ortográficas vistas: mayúsculas, punto, coma, signos de interrogación y exclamación, r/rr, c/qu, g/j. Para cada regla acordamos un ejemplo claro y una forma fácil de recordarla. Distribuimos las reglas entre los grupos para que cada uno elabore una página del libro. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada grupo elabora su página del "Libro de reglas del 3°": escribe la regla con sus palabras, da 2 ejemplos correctos, dibuja una ilustración que ayude a recordarla y crea un ejercicio para los compañeros. Encuadernamos todas las páginas formando un libro de consulta que queda en el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Cada grupo presenta su página y propone su ejercicio al resto. Reflexionamos: ¿Nos servirá este libro para escribir mejor? ¿Qué regla nos costó más? Acordamos consultar el libro cuando tengamos dudas. Valoramos el trabajo colectivo que beneficia a todos. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El libro de reglas del 3°',
          'Elaboración colaborativa de un libro de consulta con las reglas ortográficas aprendidas, con ejemplos y ejercicios.',
          'productiva', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Poesía
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 LÚDICA: La fábrica de rimas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Empezamos con un juego de rimas: la maestra dice una palabra (gato) y los estudiantes buscan palabras que rimen (pato, zapato, rato). Hacemos varias rondas. Conversamos: ¿Qué tienen en común esas palabras? ¿Por qué suenan parecido al final? Activamos el oído para la rima. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos qué es la RIMA: cuando dos palabras terminan con un sonido parecido. Conocemos el VERSO (cada línea del poema) y la ESTROFA (un grupo de versos). Leemos un poema infantil sencillo e identificamos sus rimas y versos. Vemos que la poesía juega con los sonidos y las palabras. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'En la "fábrica de rimas", los estudiantes primero hacen una lista de palabras que riman por familias (-ato, -ón, -illa). Luego, en parejas, crean un poema corto de 4 versos con rima sobre un tema que elijan (un animal, la lluvia, su mamá). Lo escriben en una tarjeta decorada. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Las parejas leen sus poemas en voz alta. El grupo identifica las rimas. Reflexionamos: ¿Fue divertido jugar con las palabras? ¿Qué poema nos gustó por su sonido? Valoramos la poesía como una forma alegre y creativa de usar el lenguaje. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La fábrica de rimas',
          'Juegos de rima y creación de un poema breve, reconociendo verso, estrofa y rima.',
          'ludica', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CREATIVA: El recital de poesía
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra recita un poema con mucha expresión (gestos, pausas, tono). Luego lo lee de forma plana y aburrida. Los estudiantes comparan: ¿Cuál nos gustó más? ¿Por qué? Conversamos sobre cómo la forma de recitar le da vida al poema. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos a RECITAR con expresión: respetar las pausas (donde hay coma o final de verso), cambiar el tono según el sentimiento, usar gestos y mirar al público. Aprendemos que la poesía expresa SENTIMIENTOS (alegría, cariño, asombro). Practicamos recitar juntos un poema marcando las pausas y la entonación. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante elige un poema (uno conocido o el que escribió en la actividad anterior) y lo prepara para recitar: practica las pausas, los gestos y la entonación. Decoramos el aula como un escenario y organizamos el "Recital de poesía del 3°", donde cada uno recita su poema ante los compañeros con un micrófono de juguete. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Aplaudimos a cada participante del recital. Reflexionamos: ¿Cómo me sentí al recitar frente a mis compañeros? ¿Qué recitación me emocionó? Valoramos la valentía de expresarse en público y la belleza de compartir poesía. Felicitamos el esfuerzo de todos. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El recital de poesía',
          'Preparación y presentación de un recital de poesía con expresión, pausas y entonación.',
          'creativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INVESTIGATIVA: Las adivinanzas de mi tierra
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra plantea 3 adivinanzas bolivianas y los estudiantes las resuelven. Conversamos: ¿Quién les enseñó adivinanzas? ¿Conocen alguna que les contaron sus abuelos? Despertamos el interés por estas formas tradicionales de jugar con el lenguaje. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos que la ADIVINANZA es un texto breve, muchas veces con rima, que describe algo de forma escondida para que lo adivinemos. Analizamos cómo está hecha: da pistas sin decir el nombre. También conocemos los trabalenguas y las rondas como parte de la tradición oral. Aprendemos que estas formas se transmiten de boca en boca. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante investiga en casa una adivinanza, trabalenguas o ronda que conozca su familia y la trae escrita. Además, crean su propia adivinanza con rima sobre un objeto o animal. Reunimos todo en un "Libro de adivinanzas y juegos de palabras de nuestra tierra" ilustrado por los estudiantes. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Jugamos con las adivinanzas recopiladas: cada estudiante propone la suya y los demás adivinan. Reflexionamos: ¿De dónde vienen estas adivinanzas? ¿Por qué es importante no perder estos juegos de palabras? Valoramos la tradición oral como un tesoro cultural de nuestras familias. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Las adivinanzas de mi tierra',
          'Recopilación familiar y creación de adivinanzas con rima, valorando la tradición oral boliviana.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Nuestras lenguas originarias
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 CULTURAL: Saludos en mi lengua originaria
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'La maestra saluda en una lengua originaria de la región (¡Kamisaraki! en aymara, o ¡Imaynalla! en quechua). Conversamos: ¿Saben qué idiomas se hablan en Bolivia además del castellano? ¿Alguien en su familia habla otra lengua? Recogemos lo que conocen sobre las lenguas originarias. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos que en Bolivia se hablan muchas lenguas originarias: quechua, aymara, guaraní y más de 30 idiomas reconocidos. Aprendemos saludos y palabras de uso cotidiano en la lengua de nuestra región: saludar, dar las gracias, decir sí y no. Valoramos que hablar más de una lengua es una gran riqueza. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Cada estudiante elabora una "tarjeta de saludos" con al menos 4 palabras o frases en la lengua originaria de la región (saludo, gracias, sí, no) escritas y con su significado en castellano, ilustradas. Practicamos los saludos en parejas. Creamos un "rincón de la lengua originaria" en el aula con las tarjetas. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Nos saludamos entre todos usando la lengua originaria aprendida. Reflexionamos: ¿Por qué es importante conocer las lenguas de nuestros pueblos? ¿Cómo se sentiría una persona si valoramos su idioma? Valoramos las lenguas originarias como parte de nuestra identidad plurinacional. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Saludos en mi lengua originaria',
          'Aprendizaje de saludos y palabras cotidianas en la lengua originaria de la región con un rincón de tarjetas.',
          'cultural', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El memorama bilingüe
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Recordamos las palabras en lengua originaria que aprendimos. La maestra muestra imágenes de animales y alimentos y pregunta si saben cómo se dicen en quechua, aymara o guaraní (ej. uma = agua, jamp''atu = sapo). Jugamos a repetir las palabras nuevas. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Aprendemos un grupo de palabras de uso cotidiano en la lengua originaria de la región: nombres de alimentos (papa, agua, maíz), animales (perro, gato, llama) y números del 1 al 5. Las practicamos en voz alta cuidando la pronunciación. Vemos cómo algunas palabras del castellano boliviano vienen de estas lenguas. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Elaboramos un "memorama bilingüe": cada estudiante hace pares de tarjetas, una con el dibujo y la palabra en castellano y otra con la palabra en la lengua originaria. Jugamos en grupos al memorama: hay que encontrar la pareja (dibujo + palabra originaria) y decirla en voz alta para ganar el par. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Cada grupo dice cuántas palabras nuevas aprendió en la lengua originaria. Reflexionamos: ¿Fue divertido aprender otra lengua jugando? ¿Qué palabra me gustó más? Valoramos el aprendizaje de las lenguas de nuestros pueblos como algo alegre y enriquecedor. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El memorama bilingüe',
          'Juego de memorama con palabras en castellano y en la lengua originaria para aprender vocabulario cotidiano.',
          'ludica', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INTEGRADA: La fiesta de las lenguas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Práctica',
     'Proponemos cerrar el año con una "Fiesta de las lenguas" que reúna todo lo aprendido. Conversamos: ¿Qué podríamos presentar? Recogemos ideas: recitar un poema, saludar en lengua originaria, mostrar adivinanzas, cantar una canción. Planificamos juntos la celebración. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Teoría',
     'Repasamos e integramos lo aprendido en el trimestre: la escritura cuidada, la poesía y rimas, y las palabras en lengua originaria. Organizamos los números artísticos de la fiesta y asignamos roles. Recordamos la importancia de expresarnos bien y de valorar todas las lenguas de Bolivia. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Producción',
     'Realizamos la "Fiesta de las lenguas": por grupos o individualmente, los estudiantes presentan un poema recitado, una adivinanza, saludos y palabras en lengua originaria, y una canción o ronda. Exhibimos el libro de reglas, el libro de adivinanzas y el rincón de la lengua originaria elaborados durante el trimestre. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Comunicación y Lenguajes', 'Valoración',
     'Cerramos la fiesta y reflexionamos sobre todo el año: ¿Qué fue lo que más disfruté aprendiendo a comunicarme? ¿Cómo puedo seguir cuidando mi forma de hablar y escribir? Cada estudiante comparte un aprendizaje del que se siente orgulloso. Celebramos juntos la riqueza de las lenguas de Bolivia. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La fiesta de las lenguas',
          'Celebración integradora de cierre con poesía, adivinanzas y lenguas originarias, articulando lo aprendido en el trimestre.',
          'integrada', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Matemática · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_concreto uuid; v_rec_geo uuid; v_rec_dinero uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 3, 1,
     'Desarrollamos el pensamiento lógico-matemático mediante el aprendizaje de la multiplicación, el reconocimiento de figuras y cuerpos geométricos y el manejo del dinero en situaciones cotidianas, aplicándolos a la resolución de problemas y a proyectos productivos, para fortalecer la convivencia y la economía comunitaria.',
     1, ARRAY['Educación productiva y comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 3, 1,
     'Aplicamos la multiplicación como suma abreviada, identificamos figuras planas y cuerpos geométricos en nuestro entorno y utilizamos el dinero boliviano en compras y ventas simuladas, mediante juegos, construcciones y ferias, fortaleciendo la resolución de problemas de la vida cotidiana.',
     2, ARRAY['Educación productiva', 'Educación matemática para la vida']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SER',
     'Demuestra perseverancia en la resolución de problemas, comparte estrategias con sus compañeros y valora el uso responsable del dinero y de los recursos en la vida comunitaria.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SABER',
     'Comprende la multiplicación como suma abreviada y las tablas hasta el 10, reconoce las figuras planas y los cuerpos geométricos, e identifica las monedas y billetes del sistema monetario boliviano.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'HACER',
     'Resuelve multiplicaciones sencillas, identifica y construye figuras y cuerpos geométricos, y realiza compras, ventas y cálculos de vuelto con dinero en situaciones simuladas.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Texto de aprendizaje de Matemática - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos de multiplicación, geometría y dinero.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Material concreto para multiplicar',
     'Semillas grandes (porotos, maíz), tapitas, palitos, hueveras o cajas para formar grupos iguales, tablero de multiplicar, tarjetas con las tablas.') RETURNING id INTO v_rec_concreto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Material geométrico',
     'Figuras de cartulina (cuadrado, triángulo, círculo, rectángulo), cuerpos geométricos (cajas, latas, pelotas, conos de papel), palitos y plastilina para construir, regla.') RETURNING id INTO v_rec_geo;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Dinero didáctico boliviano',
     'Réplicas de monedas (Bs 1, 2, 5) y billetes (Bs 10, 20, 50, 100) en cartulina, etiquetas de precios, productos de juguete o envases vacíos para la tienda del aula.') RETURNING id INTO v_rec_dinero;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_concreto, v_rec_geo, v_rec_dinero];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'La multiplicación como suma abreviada',
     'Concepto de multiplicación: suma de sumandos iguales. Las tablas de multiplicar hasta el 10. Multiplicación por una cifra. Resolución de problemas cotidianos con multiplicación.',
     1, 4, 'Educación productiva') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'Figuras planas y cuerpos geométricos',
     'Figuras planas: cuadrado, rectángulo, triángulo, círculo. Sus lados y vértices. Cuerpos geométricos: cubo, esfera, cilindro, cono. Identificación de formas geométricas en objetos del entorno.',
     2, 4, 'Educación productiva') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'El dinero y las operaciones',
     'Monedas y billetes de Bolivia. Valor del dinero. Compras y ventas: cálculo del total y del vuelto. Operaciones combinadas con dinero. El ahorro y el uso responsable del dinero.',
     3, 4, 'Educación productiva') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: La multiplicación
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: Los grupos saltarines
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Empezamos con un juego de agrupar: la maestra pide "fórmense en grupos de 2", luego "de 3", "de 5", y contamos cuántos hay en total. Conversamos: ¿Es más rápido contar de uno en uno o de grupo en grupo? Saltamos contando de 2 en 2 y de 5 en 5. Activamos la idea de sumar grupos iguales. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que MULTIPLICAR es sumar grupos iguales de forma abreviada: 3 grupos de 4 es 4+4+4 = 12, y se escribe 3 × 4 = 12. Conocemos los signos × (por) e = (igual) y las partes (factores y producto). Construimos juntos la tabla del 2 y del 5 saltando en la recta numérica. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Con material concreto (porotos en tapitas), cada estudiante representa multiplicaciones: forma los grupos, los suma y escribe la multiplicación correspondiente. Resolvemos en parejas tarjetas de "grupos iguales" (ej. 4 cajas con 3 huevos = 4×3). Jugamos al bingo de las tablas del 2 y del 5. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Por qué multiplicar es más rápido que sumar muchas veces? ¿Dónde usamos esto en la vida (comprar 3 panes a 2 Bs)? Cada estudiante dice una multiplicación que aprendió hoy. Valoramos el esfuerzo y la práctica para aprender las tablas. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los grupos saltarines',
          'La multiplicación como suma de grupos iguales, con material concreto, conteo saltado y bingo de tablas del 2 y del 5.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: La huerta multiplicadora
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos sobre cómo se siembra en filas: ¿Han visto un huerto o un sembradío? Las plantas se ordenan en filas y columnas. Mostramos una imagen de un huerto con plantas en filas iguales y preguntamos: ¿Cómo contamos cuántas plantas hay sin contar una por una? (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos la multiplicación con la idea de FILAS y COLUMNAS (arreglo rectangular): 4 filas de 3 plantas = 4 × 3 = 12 plantas. Vemos que da igual contar por filas o por columnas (propiedad conmutativa: 4×3 = 3×4). Construimos las tablas del 3 y del 4 con arreglos dibujados. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada grupo diseña en una cartulina su "huerta multiplicadora": dibuja un sembradío con filas y columnas de plantas (semillas pegadas o dibujadas) y escribe la multiplicación que representa cuántas plantas tiene en total. Crean al menos 3 huertas distintas con diferentes multiplicaciones y las resuelven. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada grupo presenta su huerta y la multiplicación que la representa. Reflexionamos: ¿Cómo nos ayuda la multiplicación a contar cosas ordenadas en filas? ¿Dónde más vemos arreglos así (azulejos, cajas de huevos, sillas del aula)? Valoramos la utilidad de la multiplicación en el trabajo productivo. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La huerta multiplicadora',
          'La multiplicación como arreglo rectangular (filas y columnas) mediante el diseño de huertas, con tablas del 3 y del 4.',
          'productiva', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 INVESTIGATIVA: Los descubridores de patrones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'La maestra muestra una tabla de multiplicar completa (cuadro de doble entrada) y propone el reto: "Esta tabla esconde muchos secretos, ¿podemos descubrirlos?" Los estudiantes observan y comentan lo que notan: números que se repiten, filas que crecen. Despertamos la curiosidad por los patrones. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Investigamos patrones de las tablas: la del 2 da números pares; la del 5 termina en 0 o 5; la del 10 solo agrega un cero; multiplicar por 1 deja el mismo número; multiplicar por 0 da 0. Aprendemos estos "trucos" para memorizar más fácil y completamos las tablas del 6 al 10 apoyándonos en lo que ya sabemos. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada pareja recibe una tabla pitagórica (cuadro de multiplicar) y la colorea buscando patrones: pintan de un color los números pares, de otro los múltiplos de 5, etc. Anotan en una ficha 3 patrones que descubrieron. Luego se ponen a prueba resolviendo multiplicaciones usando los trucos hallados. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada pareja comparte un patrón que descubrió. Reflexionamos: ¿Qué truco me ayuda más a recordar las tablas? ¿Por qué las matemáticas tienen patrones tan ordenados? Valoramos el descubrimiento propio como una forma poderosa de aprender. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los descubridores de patrones',
          'Exploración de patrones en la tabla pitagórica para aprender trucos de memorización y completar las tablas del 6 al 10.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Figuras planas y cuerpos geométricos
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Cazadores de formas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Proponemos una "cacería de formas" por el aula: los estudiantes buscan objetos con forma de cuadrado, círculo, triángulo y rectángulo (ventana, reloj, escuadra, puerta). Cada uno señala lo que encontró. Recogemos los hallazgos y los agrupamos por forma en la pizarra. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las FIGURAS PLANAS y sus características: el CUADRADO (4 lados iguales), el RECTÁNGULO (4 lados, 2 largos y 2 cortos), el TRIÁNGULO (3 lados) y el CÍRCULO (sin lados, redondo). Aprendemos qué son los LADOS y los VÉRTICES (las esquinas) y contamos cuántos tiene cada figura. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante completa una ficha de investigación: dibuja cada figura plana, escribe cuántos lados y vértices tiene y anota 2 objetos del aula o de su casa que tengan esa forma. Luego, con palitos y plastilina, construyen las figuras (el círculo con una cuerda o tapa). Exponemos las figuras construidas. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada estudiante muestra sus figuras y dice sus lados y vértices. Reflexionamos: ¿Qué forma es la más común en el aula? ¿Por qué muchas cosas son rectangulares (puertas, hojas, ventanas)? Valoramos la presencia de la geometría en todo lo que nos rodea. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Cazadores de formas',
          'Identificación de figuras planas en el entorno, estudio de lados y vértices y construcción de figuras con palitos.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CREATIVA: El cuadro geométrico
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Mostramos obras de arte o tejidos bolivianos (aguayos) hechos con figuras geométricas. Conversamos: ¿Qué figuras ven en este tejido? ¿Se puede hacer un dibujo bonito solo con cuadrados, triángulos y círculos? Animamos la creatividad con formas. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Repasamos las figuras planas y observamos cómo se combinan: dos triángulos forman un cuadrado, varios cuadrados forman un rectángulo grande. Aprendemos que con figuras simples podemos componer figuras y dibujos más complejos. Vemos cómo el aguayo usa la simetría y la repetición de figuras. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante crea un "cuadro geométrico": recorta figuras planas de cartulina de colores (cuadrados, triángulos, círculos, rectángulos) y las combina pegándolas para formar un dibujo (una casa, un animal, un robot, un paisaje). Debajo, cuenta y anota cuántas figuras de cada tipo usó. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Montamos una galería con los cuadros geométricos. Cada estudiante presenta su obra y dice qué figuras usó y cuántas. Reflexionamos: ¿Cómo nos ayudaron las figuras para crear arte? ¿Qué figura fue la más útil? Valoramos la unión de las matemáticas con la creatividad y el arte. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El cuadro geométrico',
          'Composición artística con figuras planas recortadas, inspirada en los tejidos bolivianos, contando las figuras usadas.',
          'creativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 PRODUCTIVA: Constructores de cuerpos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'La maestra muestra objetos reales: una caja (cubo), una pelota (esfera), una lata (cilindro) y un cono de helado o sombrero de fiesta (cono). Los estudiantes los tocan y describen: ¿rueda o no rueda? ¿tiene esquinas? ¿tiene caras planas? Exploramos las diferencias con los cuerpos en la mano. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos los CUERPOS GEOMÉTRICOS: el CUBO (6 caras cuadradas, como un dado), el CILINDRO (rueda y tiene 2 caras circulares, como una lata), la ESFERA (rueda en todas direcciones, como una pelota) y el CONO (una punta y una base circular). Diferenciamos los que ruedan de los que no, y relacionamos cada cuerpo con objetos cotidianos. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Por grupos, los estudiantes construyen cuerpos geométricos con material reciclado: arman un cubo con cartulina (plantilla), forman un cilindro enrollando papel, hacen un cono y usan una bola de papel como esfera. Con sus cuerpos construyen una "maqueta de la ciudad geométrica" (edificios cúbicos, tanques cilíndricos, etc.). (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada grupo presenta su ciudad geométrica e identifica los cuerpos usados. Reflexionamos: ¿Qué cuerpo fue más fácil de construir? ¿Por qué los tanques de agua son cilíndricos y las cajas son cúbicas? Valoramos cómo la geometría sirve para construir y diseñar cosas reales. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Constructores de cuerpos',
          'Construcción de cuerpos geométricos con material reciclado y una maqueta de "ciudad geométrica" que los integra.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: El dinero y las operaciones
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 PRODUCTIVA: La tienda del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Han ido a comprar a la tienda? ¿Qué monedas y billetes conocen? La maestra muestra réplicas del dinero boliviano (monedas de 1, 2, 5 Bs y billetes de 10, 20, 50, 100). Los estudiantes los reconocen y los ordenan de menor a mayor valor. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos el valor de cada moneda y billete boliviano y cómo combinarlos para formar una cantidad (ej. 7 Bs = 5 + 2, o 2+2+2+1). Aprendemos a calcular el TOTAL de una compra sumando los precios, y el VUELTO restando del dinero entregado. Practicamos con ejemplos sencillos en la pizarra. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Montamos la "Tienda del aula": exhibimos productos (envases vacíos, frutas de juguete) con etiquetas de precio. Por turnos, unos estudiantes son vendedores y otros compradores con el dinero didáctico. Realizan compras reales: calculan el total, pagan y cobran o reciben el vuelto correctamente. Anotan sus operaciones en una hoja de "caja". (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cerramos la tienda y revisamos las hojas de caja. Reflexionamos: ¿Fue fácil calcular el vuelto? ¿Por qué es importante saber manejar el dinero? Conversamos sobre el ahorro y el uso responsable del dinero en la familia. Cada estudiante dice para qué le gustaría ahorrar. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La tienda del aula',
          'Tienda simulada con dinero didáctico boliviano para calcular totales y vueltos, reflexionando sobre el ahorro.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El mercado de las multiplicaciones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Planteamos situaciones del mercado: "Si una naranja cuesta 2 Bs, ¿cuánto cuestan 4 naranjas?" Los estudiantes resuelven oralmente y notamos que aquí usamos la multiplicación junto con el dinero. Activamos las dos ideas: precios y cantidades. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a resolver problemas de compra con multiplicación: cuando compramos varias unidades del mismo producto, multiplicamos el precio por la cantidad (3 panes a 2 Bs = 3 × 2 = 6 Bs). Combinamos multiplicación y suma para compras de varios productos. Practicamos leyendo bien el problema antes de calcular. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Jugamos al "Mercado de las multiplicaciones" por equipos: cada equipo recibe una lista de compras (ej. 4 panes a 2 Bs, 3 jugos a 5 Bs) y, con dinero didáctico, debe calcular cuánto pagar en total usando multiplicación y suma. Resuelven varias tarjetas de problemas y ganan puntos por respuestas correctas y bien explicadas. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Comparamos las soluciones de los equipos y vemos distintas formas de llegar al resultado. Reflexionamos: ¿La multiplicación nos hizo más rápido el cálculo de las compras? ¿Dónde usaré esto cuando ayude a comprar en casa? Valoramos la matemática como herramienta para la vida diaria. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El mercado de las multiplicaciones',
          'Resolución de problemas de compra que combinan multiplicación y suma con dinero didáctico, por equipos.',
          'ludica', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INVESTIGATIVA: El proyecto de ahorro
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos sobre el ahorro: ¿Alguna vez ahorraron para comprar algo? ¿Cómo lo hicieron? Planteamos un reto: "¿Cuánto tiempo nos tomaría ahorrar para comprar algo si guardamos un poco cada día?" Despertamos el interés por planificar el dinero. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos qué es AHORRAR: guardar parte del dinero para una meta futura. Vemos cómo calcular un ahorro acumulado usando suma o multiplicación (si guardo 2 Bs por día, en 5 días tengo 2×5 = 10 Bs). Aprendemos a planificar: definir una meta, cuánto cuesta y cuánto ahorrar cada día o semana. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora su "plan de ahorro": elige una meta imaginaria (un juguete de 30 Bs, un libro de 20 Bs), decide cuánto ahorrará por día o semana y calcula en una tabla cuántos días o semanas necesitará para juntar el dinero. Investigan también, preguntando en casa, cómo ahorra su familia. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada estudiante presenta su plan de ahorro. Reflexionamos: ¿Es difícil ahorrar? ¿Vale la pena esperar para conseguir lo que queremos? ¿Cómo ahorra mi familia? Valoramos el ahorro y el uso responsable del dinero como un hábito importante para la vida y la economía de la familia. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El proyecto de ahorro',
          'Elaboración de un plan de ahorro personal con cálculos de acumulación, vinculando matemática y educación financiera.',
          'investigativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Naturales · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_cuerpo uuid; v_rec_exp uuid; v_rec_recic uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3, 1,
     'Desarrollamos el conocimiento del cuerpo humano y sus cuidados, las características de la materia y sus cambios, y el cuidado del medio ambiente, mediante la observación, la experimentación y acciones de conservación, para fortalecer la salud integral y la convivencia armónica con la Madre Tierra.',
     1, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3, 1,
     'Identificamos las partes y funciones del cuerpo humano y su cuidado, reconocemos los estados y cambios de la materia, y practicamos acciones de cuidado del medio ambiente, a través de experimentos, hábitos saludables y proyectos de reciclaje, valorando la vida y la naturaleza.',
     2, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SER',
     'Valora su cuerpo y su salud, demuestra responsabilidad en el cuidado del medio ambiente y muestra actitudes de higiene, alimentación sana y respeto por la naturaleza.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SABER',
     'Conoce las principales partes y funciones del cuerpo humano y sus cuidados, los estados y cambios de la materia, y las acciones para el cuidado del medio ambiente.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'HACER',
     'Identifica y representa las partes del cuerpo humano, realiza experimentos sencillos sobre los cambios de la materia y participa en acciones de reciclaje y cuidado ambiental.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Naturales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre el cuerpo humano, la materia y el medio ambiente.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Material sobre el cuerpo humano',
     'Láminas del cuerpo humano, papelógrafos, siluetas de cuerpo en papel kraft, marcadores, alimentos reales o de juguete para el plato saludable, espejo.') RETURNING id INTO v_rec_cuerpo;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Material para experimentos con la materia',
     'Agua, hielo, sal, azúcar, vasos transparentes, globos, objetos sólidos, líquidos y gaseosos para clasificar, cucharas, recipientes.') RETURNING id INTO v_rec_exp;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Materiales reciclables y para clasificar',
     'Envases plásticos, papeles, cartones, latas limpias, cajas rotuladas para separar residuos, materiales para manualidades con reciclaje.') RETURNING id INTO v_rec_recic;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_cuerpo, v_rec_exp, v_rec_recic];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'El cuerpo humano y su cuidado',
     'Partes del cuerpo humano. Los sentidos. Órganos principales y sus funciones básicas (corazón, pulmones, estómago). La alimentación saludable. La higiene personal. El cuidado del cuerpo y la prevención de enfermedades.',
     1, 4, 'Educación en convivencia con la naturaleza y salud comunitaria') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'La materia y sus cambios',
     'La materia: todo lo que ocupa un lugar. Estados de la materia: sólido, líquido y gaseoso. Características de cada estado. Cambios de la materia por el calor y el frío. Mezclas sencillas en la vida cotidiana.',
     2, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'El cuidado del medio ambiente',
     'El medio ambiente y la Madre Tierra. La contaminación: causas y consecuencias. Las 3R: reducir, reutilizar y reciclar. La separación de residuos. Acciones para cuidar la naturaleza en la escuela y la comunidad.',
     3, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: El cuerpo humano y su cuidado
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: El mapa de mi cuerpo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Jugamos a "Simón dice" señalando partes del cuerpo (cabeza, hombros, rodillas). Conversamos: ¿Qué partes del cuerpo conocemos por fuera? ¿Y por dentro? ¿Saben qué hay dentro de nuestro pecho y nuestra barriga? Recogemos sus ideas sobre el interior del cuerpo. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes externas (cabeza, tronco, extremidades) y algunos órganos internos importantes y su función: el CORAZÓN bombea la sangre, los PULMONES nos permiten respirar, el ESTÓMAGO digiere los alimentos, el CEREBRO piensa y dirige el cuerpo. Vemos que todos los órganos trabajan juntos para mantenernos vivos y sanos. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, dibujan la silueta de un compañero en papel kraft grande. Luego ubican y dibujan dentro los órganos principales (corazón, pulmones, estómago, cerebro) y los rotulan con su función. Creamos el "Mapa de nuestro cuerpo" que exhibimos en el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su mapa del cuerpo y explica un órgano. Reflexionamos: ¿Por qué es importante conocer nuestro cuerpo? ¿Cómo podemos cuidar el corazón y los pulmones? Valoramos nuestro cuerpo como algo maravilloso que debemos cuidar. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El mapa de mi cuerpo',
          'Construcción de una silueta corporal con los órganos principales y sus funciones rotuladas.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: El plato saludable
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos sobre lo que comemos: ¿Qué desayunaste hoy? ¿Qué comidas te gustan? ¿Cuáles crees que son sanas y cuáles no? Cada estudiante comparte su comida favorita y la maestra las anota agrupando en "más sanas" y "menos sanas". (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre la ALIMENTACIÓN SALUDABLE: necesitamos comer variado: frutas y verduras (vitaminas), cereales y tubérculos como la papa y el arroz (energía), carnes, huevos y legumbres (para crecer fuertes), y tomar mucha agua. Aprendemos a preferir alimentos naturales de nuestra tierra frente a las golosinas y gaseosas. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora su "Plato saludable": en un plato de cartulina dibuja o pega recortes de una comida equilibrada con frutas, verduras, cereales y proteínas de la región. Diseñan también un menú saludable para un día. Exponemos los platos en una "Feria de la buena alimentación". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Recorremos la feria y comentamos los platos. Reflexionamos: ¿Mi alimentación es saludable? ¿Qué podría mejorar? ¿Qué alimento sano de mi región voy a comer más? Cada estudiante asume un compromiso de alimentación saludable. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El plato saludable',
          'Diseño de un plato y menú saludable con alimentos de la región, valorando la buena alimentación.',
          'productiva', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: Los detectives de los sentidos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Jugamos a explorar con los sentidos: con los ojos cerrados, los estudiantes adivinan un sonido, un olor (una fruta), una textura (algodón, lija) y un sabor seguro. Conversamos: ¿Cómo supimos qué era sin ver? ¿Qué partes del cuerpo usamos? Activamos la idea de los 5 sentidos. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos los 5 SENTIDOS y sus órganos: la VISTA (ojos), el OÍDO (oídos), el OLFATO (nariz), el GUSTO (lengua) y el TACTO (piel). Cada sentido nos da información del mundo y nos ayuda a cuidarnos del peligro. Aprendemos a cuidar nuestros sentidos (no gritar al oído, proteger los ojos del sol, lavarnos las manos). (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Montamos 5 estaciones, una por sentido, con retos: en "vista" identifican colores y formas; en "oído" adivinan sonidos; en "olfato" reconocen olores; en "gusto" prueban sabores (dulce, salado, ácido); en "tacto" adivinan texturas. Cada estudiante registra en una ficha qué sentido usó en cada estación y qué descubrió. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Comentamos la experiencia de las estaciones. Reflexionamos: ¿Qué sentido me pareció más sorprendente? ¿Cómo viviría una persona que no puede ver u oír? ¿Cómo cuido mis sentidos? Valoramos los sentidos como regalos que nos conectan con el mundo y aprendemos a respetar a quienes tienen alguna discapacidad. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los detectives de los sentidos',
          'Estaciones de exploración de los 5 sentidos con retos sensoriales y reflexión sobre su cuidado.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: La materia y sus cambios
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Sólido, líquido o gas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra muestra varios objetos y sustancias: una piedra, agua en un vaso, aire en un globo. Conversamos: ¿En qué se parecen y en qué se diferencian? ¿Cuál tiene forma fija? ¿Cuál toma la forma del recipiente? ¿El aire es algo? Recogemos sus ideas sobre la materia. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que la MATERIA es todo lo que ocupa un lugar y tiene peso. Tiene 3 estados: SÓLIDO (forma fija, como la piedra y la madera), LÍQUIDO (toma la forma del recipiente y se puede verter, como el agua) y GASEOSO (no tiene forma y llena todo el espacio, como el aire). Damos ejemplos de cada estado de nuestro entorno. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, los estudiantes reciben varios objetos y sustancias y los clasifican en una tabla de 3 columnas: SÓLIDO, LÍQUIDO, GASEOSO. Hacen experimentos: vierten agua en distintos recipientes para ver que cambia de forma, inflan un globo para "atrapar" aire. Registran sus observaciones con dibujos en una ficha. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo comparte su clasificación. Reflexionamos: ¿Cómo distinguimos un sólido de un líquido? ¿El aire es materia aunque no lo veamos? ¿Dónde vemos los 3 estados en la cocina de casa? Valoramos la observación cuidadosa como herramienta de la ciencia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Sólido, líquido o gas',
          'Clasificación experimental de objetos y sustancias según su estado, comprobando la forma de cada uno.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 LÚDICA: El laboratorio de los cambios
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Mostramos un cubo de hielo y preguntamos: ¿Qué le pasará si lo dejamos al sol? ¿Y si calentamos agua? ¿La materia puede cambiar? Los estudiantes predicen qué ocurrirá. Anotamos las predicciones para comprobarlas luego en el "laboratorio". (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que la materia puede CAMBIAR DE ESTADO con el calor y el frío: el hielo se DERRITE y se vuelve agua (sólido a líquido); el agua se EVAPORA y se vuelve vapor (líquido a gas); el vapor frío se vuelve agua (gas a líquido); el agua en el congelador se vuelve hielo (líquido a sólido). El calor y el frío son los responsables de estos cambios. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En el "laboratorio de los cambios" realizamos experimentos guiados: derretimos hielo y medimos cuánto tarda; observamos cómo el agua caliente produce vapor; disolvemos sal y azúcar en agua (mezclas). Cada estudiante completa una "bitácora del científico" anotando qué hizo, qué predijo y qué ocurrió realmente. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Comparamos las predicciones con los resultados. Reflexionamos: ¿Acertamos en nuestras predicciones? ¿Qué hace que la materia cambie de estado? ¿Dónde vemos estos cambios al cocinar o al hacer dulces? Valoramos el método de predecir, observar y comprobar como forma de hacer ciencia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El laboratorio de los cambios',
          'Experimentos de cambios de estado (derretir, evaporar, disolver) con predicción y bitácora científica.',
          'ludica', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 PRODUCTIVA: Pequeños cocineros científicos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos: ¿Han visto cómo cambian los alimentos al cocinarlos? ¿Qué le pasa al huevo cuando se fríe? ¿Y a la gelatina cuando se enfría? Los estudiantes comparten cambios que han observado en la cocina de casa. Notamos que cocinar es pura ciencia. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que al preparar alimentos también ocurren cambios de la materia: el agua que hierve se evapora, la gelatina líquida se vuelve sólida al enfriar, el azúcar se disuelve en el agua formando una mezcla. Diferenciamos los cambios que se pueden revertir (derretir/congelar) de los que no (cocinar un huevo). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Preparamos una receta sencilla y segura que muestre cambios de la materia (por ejemplo, una limonada donde se disuelve azúcar, o gelatina si hay condiciones). Los estudiantes observan y registran cada cambio en una "ficha de cocina científica": qué estado tenía el ingrediente antes y después, y qué provocó el cambio (mezclar, enfriar). (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Disfrutamos del resultado y reflexionamos: ¿Qué cambios de la materia vimos al preparar nuestra receta? ¿Cuáles se pueden deshacer y cuáles no? Valoramos que la ciencia está presente en la cocina de nuestras casas y en el trabajo diario de nuestras familias. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Pequeños cocineros científicos',
          'Preparación de una receta sencilla para observar los cambios de la materia, distinguiendo los reversibles de los irreversibles.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: El cuidado del medio ambiente
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Los guardianes de la Madre Tierra
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Salimos a observar (o miramos imágenes de) nuestro entorno: ¿Hay basura en la calle o el patio? ¿El aire está limpio? ¿Los ríos están sanos? Los estudiantes identifican problemas ambientales de su comunidad y conversamos sobre cómo los hacemos las personas. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos qué es la CONTAMINACIÓN: cuando ensuciamos el aire, el agua o la tierra y dañamos la naturaleza. Conocemos sus causas (basura, humo, quema) y consecuencias (enfermedades, animales que mueren, ríos sucios). Aprendemos que la Madre Tierra (Pachamama) nos da todo y debemos cuidarla y devolverle el respeto. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada grupo investiga un problema ambiental de su comunidad y elabora un cartel-diagnóstico: cuál es el problema, qué lo causa, a qué afecta y una solución que proponen. Realizamos una pequeña acción concreta: una limpieza del patio o aula separando lo que recogemos. Documentamos la acción con dibujos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su diagnóstico y su solución. Reflexionamos: ¿Qué problema ambiental me preocupa más? ¿Qué puedo hacer yo, aunque sea pequeño? Nos comprometemos como "Guardianes de la Madre Tierra" del 3°. Valoramos el cuidado del ambiente como una responsabilidad de todos. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los guardianes de la Madre Tierra',
          'Diagnóstico de un problema ambiental de la comunidad con propuesta de solución y una acción concreta de limpieza.',
          'investigativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: La estación de reciclaje
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Mostramos una bolsa con residuos limpios variados (papel, plástico, lata, cáscara). Preguntamos: ¿Toda la basura es igual? ¿Se puede aprovechar algo de esto? Los estudiantes opinan sobre qué se puede volver a usar. Despertamos la idea de separar y aprovechar los residuos. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las 3R: REDUCIR (usar menos y no desperdiciar), REUTILIZAR (volver a usar las cosas, como un frasco) y RECICLAR (transformar materiales en cosas nuevas, como el papel). Aprendemos a separar los residuos: papel, plástico, orgánico (restos de comida). Cada tipo va a un lugar distinto para poder aprovecharlo. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Montamos la "Estación de reciclaje del aula": decoramos y rotulamos cajas para separar papel, plástico y orgánico. Además, cada estudiante reutiliza un material reciclable para crear algo útil (un portalápices con una lata, un florero con una botella). Exponemos las creaciones recicladas. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Presentamos las creaciones recicladas y la estación de reciclaje. Reflexionamos: ¿Es difícil separar la basura? ¿Qué cosa reutilizable hice? ¿Cómo enseño a mi familia a reciclar? Nos comprometemos a usar la estación de reciclaje todos los días. Valoramos el reciclaje como una forma de cuidar la Madre Tierra. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La estación de reciclaje',
          'Montaje de una estación de separación de residuos y creación de objetos útiles con material reutilizado, aplicando las 3R.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: El mural verde de mi escuela
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Imaginamos juntos: ¿Cómo sería nuestra comunidad si todos cuidáramos la naturaleza? Los estudiantes describen una comunidad limpia, con árboles, aire puro y animales sanos. Proponemos crear un gran mural que muestre ese sueño y nos inspire a cuidarla. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Repasamos e integramos todo lo aprendido sobre el cuidado del ambiente: no contaminar, aplicar las 3R, cuidar el agua, las plantas y los animales, respetar la Madre Tierra. Acordamos los mensajes y elementos que tendrá el mural para transmitir estas ideas a toda la escuela. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Elaboramos entre todos el "Mural verde de mi escuela" en un papelógrafo grande: cada estudiante aporta un elemento (un árbol, un río limpio, un cartel con un mensaje ecológico, un animal, una acción de reciclaje). Usamos material reciclado en el mural. Lo colocamos en un lugar visible de la escuela. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Contemplamos el mural terminado y cada estudiante explica su aporte. Reflexionamos sobre todo el año: ¿Qué aprendí sobre cuidar la naturaleza y mi cuerpo? ¿Qué hábito nuevo tengo? Cada estudiante dice un compromiso final con la Madre Tierra. Valoramos nuestro papel como cuidadores de la vida. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El mural verde de mi escuela',
          'Creación colectiva de un mural ecológico con material reciclado que integra los aprendizajes del cuidado ambiental del año.',
          'creativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Sociales · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_derechos uuid; v_rec_oficios uuid; v_rec_demo uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3, 1,
     'Reconocemos y ejercemos nuestros derechos y deberes como niños y niñas, valoramos el trabajo de las personas de nuestra comunidad y practicamos la convivencia democrática, mediante el diálogo, la participación y la toma de decisiones en grupo, para fortalecer una ciudadanía responsable y la convivencia armónica con valores sociocomunitarios.',
     1, ARRAY['Educación para la convivencia con valores sociocomunitarios']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3, 1,
     'Identificamos los derechos y deberes de la niñez, reconocemos los oficios y el valor del trabajo en nuestra comunidad y aplicamos normas y acuerdos de convivencia democrática, a través de juegos de roles, ferias y decisiones colectivas, valorando la responsabilidad ciudadana y el bien común.',
     2, ARRAY['Educación para la producción']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SER',
     'Valora sus derechos y los de los demás, respeta el trabajo de todas las personas y demuestra actitudes de responsabilidad, solidaridad y participación democrática en la convivencia del aula y la comunidad.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SABER',
     'Reconoce los principales derechos y deberes de la niñez, identifica los oficios y profesiones de su comunidad y el valor del trabajo, y conoce las normas y formas de decisión democrática para la convivencia.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'HACER',
     'Representa sus derechos y deberes, investiga los oficios de su comunidad y participa en la elaboración de normas y en decisiones colectivas mediante el diálogo y el voto.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Sociales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre derechos de la niñez, el trabajo y la convivencia ciudadana.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Láminas de los derechos de la niñez',
     'Láminas e imágenes de los derechos del niño (educación, salud, juego, identidad, protección, familia), cartillas de la Convención sobre los Derechos del Niño adaptadas, cartulinas y marcadores.') RETURNING id INTO v_rec_derechos;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Imágenes de oficios y monedas didácticas',
     'Imágenes de oficios y profesiones (panadero, albañil, médica, agricultor, maestra, comerciante, mecánica), herramientas de juguete o dibujadas, monedas y billetes didácticos para el mercado del aula.') RETURNING id INTO v_rec_oficios;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Urna, papeletas y cartel de normas',
     'Una caja decorada como urna de votación, papeletas, cartulinas para escribir las normas del aula, fichas de acuerdos y un buzón de sugerencias para la convivencia.') RETURNING id INTO v_rec_demo;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_derechos, v_rec_oficios, v_rec_demo];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'Mis derechos y deberes como niño y niña',
     'Los derechos de la niñez: a un nombre e identidad, a la educación, a la salud, al juego y la recreación, a la familia y a la protección. Los deberes que acompañan a cada derecho. El buen trato y el rechazo a toda forma de maltrato. El Código Niña, Niño y Adolescente.',
     1, 4, 'Educación para la convivencia con valores sociocomunitarios') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'El trabajo en mi comunidad',
     'Los oficios y profesiones de la comunidad. El valor y la dignidad de todo trabajo. Las herramientas y los servicios. La economía familiar: ingresos, gastos y ahorro. El comercio local y el intercambio justo.',
     2, 4, 'Educación para la producción') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'Vivimos en democracia',
     'Las normas y acuerdos para convivir. La toma de decisiones en grupo: el diálogo, el consenso y el voto. El cuidado de los bienes y espacios públicos. La resolución pacífica de conflictos. La participación como ejercicio de ciudadanía.',
     3, 4, 'Educación para la convivencia con valores sociocomunitarios') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Mis derechos y deberes como niño y niña
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: Detectives de mis derechos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Qué cosas necesitan los niños para vivir bien y felices? Los estudiantes mencionan ir a la escuela, jugar, comer, tener una familia, ser cuidados. La maestra anota todas las ideas en la pizarra. Despertamos la noción de que estas necesidades son derechos que todo niño tiene. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que todos los niños y niñas tienen DERECHOS reconocidos en el Código Niña, Niño y Adolescente de Bolivia: a un NOMBRE e identidad, a la EDUCACIÓN, a la SALUD, al JUEGO y la recreación, a una FAMILIA y a la PROTECCIÓN contra el maltrato. Aprendemos que cada derecho viene con un DEBER (si tengo derecho a la educación, tengo el deber de estudiar y respetar a mis compañeros). (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'En grupos, cada equipo investiga un derecho de la niñez con las láminas y el texto, y elabora una ficha: cuál es el derecho, por qué es importante, qué deber lo acompaña y un dibujo que lo represente. Reunimos todas las fichas en el "Libro de los derechos del 3°" que exponemos en el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada grupo presenta su derecho. Reflexionamos sobre lo aprendido: ¿Qué aprendí hoy sobre mis derechos? ¿Cómo lo aprendí? ¿Qué derecho siento que es más importante para mí y por qué? ¿Qué deber voy a cumplir mejor desde ahora? Valoramos nuestros derechos y los de los demás niños. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Detectives de mis derechos',
          'Investigación por equipos de los derechos de la niñez y sus deberes, con un libro colectivo de derechos del aula.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CREATIVA: El árbol de los derechos y deberes
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Observamos un árbol (real o dibujado) y conversamos: el árbol tiene raíces que lo sostienen y frutos que da. Proponemos la idea de que nuestros derechos son como los frutos y nuestros deberes como las raíces que los sostienen. Los estudiantes opinan sobre esta comparación. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Repasamos los derechos de la niñez y los relacionamos con sus deberes: derecho a la educación → deber de estudiar; derecho a la salud → deber de cuidar mi cuerpo; derecho al juego → deber de respetar el turno de los demás; derecho a la familia → deber de ayudar en casa. Aprendemos que derechos y deberes van siempre juntos para una buena convivencia. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Construimos entre todos "El árbol de los derechos y deberes" en un papelógrafo grande: en las RAÍCES escribimos y dibujamos los deberes, y en los FRUTOS los derechos correspondientes. Cada estudiante aporta al menos una hoja o un fruto. Decoramos el árbol y lo colocamos en un lugar visible del aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Contemplamos el árbol terminado. Reflexionamos: ¿Qué aprendí sobre la relación entre derechos y deberes? ¿Cómo me sentí construyendo el árbol con mis compañeros? ¿Qué deber me comprometo a cuidar como una raíz fuerte? Valoramos que cumplir nuestros deberes hace posibles los derechos de todos. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El árbol de los derechos y deberes',
          'Construcción colectiva de un árbol que relaciona cada derecho de la niñez con su deber correspondiente.',
          'creativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: El juego del buen trato
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Representamos pequeñas escenas: una donde un niño es tratado con respeto y otra donde es excluido o tratado mal. Los estudiantes observan y comentan: ¿Cómo se sintió cada niño? ¿Qué estuvo bien y qué estuvo mal? Recogemos sus emociones e ideas sobre el buen y el mal trato. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué es el BUEN TRATO: tratar a todos con respeto, sin golpes, insultos ni burlas. Reconocemos que ningún niño debe sufrir maltrato y que, si algo así ocurre, debe contarlo a un adulto de confianza (sus padres, su maestra). Aprendemos que en Bolivia los niños están protegidos por la ley y que pedir ayuda es un acto de valentía, no de debilidad. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Jugamos "El juego del buen trato": en grupos, los estudiantes reciben tarjetas con situaciones y deben decidir si son buen trato o mal trato y, en este último caso, representar cómo transformarlo en buen trato. Cada acierto y cada buena solución suma puntos. Luego elaboran juntos un "Cartel de acuerdos de buen trato del 3°". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Leemos juntos el cartel de acuerdos de buen trato. Reflexionamos: ¿Qué aprendí sobre el buen trato? ¿Cómo lo aprendí jugando? ¿Qué haré si veo que tratan mal a un compañero? Cada estudiante asume un compromiso de buen trato. Valoramos el respeto como base de la convivencia. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El juego del buen trato',
          'Juego de situaciones para distinguir el buen del mal trato y construir acuerdos de respeto y protección de la niñez.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: El trabajo en mi comunidad
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Exploradores de oficios
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿En qué trabajan tus papás, tus tíos, tus vecinos? ¿Qué oficios y profesiones conoces en tu comunidad? Los estudiantes nombran trabajos (panadero, albañil, médica, agricultor, comerciante, maestra) y la maestra los anota. Notamos cuántos trabajos diferentes hacen funcionar a la comunidad. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos la diferencia entre OFICIOS (se aprenden con la práctica, como el carpintero o la tejedora) y PROFESIONES (se estudian, como el médico o el ingeniero). Aprendemos que TODO trabajo es digno e importante: cada uno aporta algo a la comunidad. Conocemos las herramientas y los servicios que brinda cada trabajo y por qué nos necesitamos unos a otros. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante investiga (preguntando en casa) un oficio o profesión de su comunidad y elabora una ficha: nombre del trabajo, qué hace, qué herramientas usa, qué servicio brinda y un dibujo. Reunimos las fichas en el "Catálogo de oficios de mi comunidad". Identificamos juntos cuáles son más comunes en nuestra zona. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada estudiante presenta el oficio que investigó. Reflexionamos: ¿Qué aprendí sobre los trabajos de mi comunidad? ¿Cómo lo aprendí? ¿Qué trabajo me gustaría hacer cuando sea grande y por qué? Valoramos el trabajo de todas las personas como un aporte necesario para vivir bien. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Exploradores de oficios',
          'Investigación familiar de los oficios y profesiones de la comunidad con un catálogo de trabajos del aula.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 PRODUCTIVA: El mercado del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre el dinero y el comercio: ¿Has acompañado a comprar al mercado? ¿Cómo se hace una compra? ¿Qué es pagar, dar el vuelto, regatear? Los estudiantes comparten experiencias de ir al mercado o la tienda. Despertamos la idea del intercambio y el valor del dinero. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos sobre la ECONOMÍA FAMILIAR: la familia recibe INGRESOS por el trabajo, tiene GASTOS para vivir (comida, ropa, servicios) y puede AHORRAR para el futuro. Aprendemos qué es comprar, vender y dar el vuelto, y la importancia de un intercambio JUSTO donde nadie engaña a nadie. Conocemos el valor de no gastar en cosas innecesarias. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Organizamos "El mercado del aula": en grupos, montan puestos con productos (dibujados o de juguete) y les ponen precios. Con monedas didácticas, por turnos unos son vendedores y otros compradores, practicando comprar, pagar y dar el vuelto correctamente. Cada estudiante anota una compra que hizo y cuánto le sobró de su dinero. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cerramos el mercado y reflexionamos: ¿Qué aprendí sobre el dinero y el comercio? ¿Cómo lo aprendí en el mercado del aula? ¿Por qué es importante ahorrar y no malgastar? ¿Cómo ayudo en la economía de mi casa? Valoramos el esfuerzo de nuestras familias para conseguir lo que tenemos. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El mercado del aula',
          'Mercado simulado con monedas didácticas para practicar compra, vuelto e intercambio justo, y la economía familiar.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 CULTURAL: Los oficios de mis abuelos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Sabes en qué trabajaban tus abuelos? ¿Existen trabajos de antes que ya casi no se ven? Los estudiantes comparten lo que saben de los oficios de sus mayores (tejedora, alfarero, herrero, agricultor con yunta). Despertamos el interés por los saberes y trabajos tradicionales. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que muchos oficios tradicionales de Bolivia guardan saberes ancestrales: el tejido en telar, la cerámica, la agricultura con saberes del calendario andino, la medicina natural. Aprendemos que estos trabajos son parte de nuestra cultura y que algunos se están perdiendo. Valoramos a quienes los mantienen vivos como guardianes de nuestra identidad. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante, con ayuda de su familia, recoge la historia de un oficio tradicional de sus abuelos o de su comunidad y elabora una ficha ilustrada: qué oficio es, cómo se hace, qué herramientas usa y un saber o consejo que le compartieron. Reunimos las fichas en el "Álbum de oficios de nuestros abuelos". (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada estudiante comparte el oficio tradicional que investigó. Reflexionamos: ¿Qué aprendí de los trabajos de antes? ¿Cómo lo aprendí conversando con mi familia? ¿Por qué es importante no perder estos saberes? Valoramos los oficios tradicionales como un tesoro cultural de Bolivia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Los oficios de mis abuelos',
          'Investigación familiar de oficios tradicionales con un álbum que rescata los saberes ancestrales del trabajo en Bolivia.',
          'cultural', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Vivimos en democracia
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 LÚDICA: Las reglas del juego justo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Jugamos un juego sencillo primero SIN reglas claras y observamos qué pasa (desorden, discusiones). Luego conversamos: ¿Por qué se armó lío? ¿Qué necesitábamos para jugar bien? Los estudiantes descubren que sin reglas la convivencia se vuelve difícil. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que las NORMAS y los ACUERDOS sirven para convivir mejor y que todos seamos tratados con justicia. Conocemos que las normas se cumplen mejor cuando se construyen entre todos y se aceptan libremente. Relacionamos las reglas del aula con las leyes del país, que ordenan la vida de toda la comunidad. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Entre todos elaboramos las "Normas de convivencia del 3°": cada estudiante propone una norma, las dialogamos y elegimos las más importantes para escribirlas en un cartel que todos firmamos. Acordamos también qué pasa si no se cumplen. Colocamos el cartel de normas en un lugar visible del aula. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Leemos juntos nuestras normas firmadas. Reflexionamos: ¿Qué aprendí sobre la importancia de las normas? ¿Cómo lo aprendí jugando? ¿Qué norma me comprometo a cumplir mejor? Valoramos los acuerdos construidos entre todos como base de una convivencia justa y democrática. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Las reglas del juego justo',
          'Vivencia de la necesidad de normas y construcción participativa de los acuerdos de convivencia del aula.',
          'ludica', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: La elección del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Planteamos una decisión real del curso (por ejemplo, elegir el nombre del aula, un proyecto o a un representante). Preguntamos: ¿Cómo decidimos cuando todos opinamos distinto? Los estudiantes proponen formas de decidir y descubrimos que necesitamos un modo justo para que todos participen. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos cómo se toman decisiones en DEMOCRACIA: el DIÁLOGO para escucharnos, el CONSENSO cuando llegamos a un acuerdo común y el VOTO cuando elegimos por mayoría respetando a la minoría. Aprendemos que en Bolivia las autoridades se eligen por voto y que votar es un derecho y una responsabilidad de la ciudadanía. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Realizamos "La elección del aula": los estudiantes proponen candidatos o propuestas, hacen una breve campaña, y luego votamos con papeletas y urna de forma secreta. Contamos los votos juntos, de manera transparente, y proclamamos el resultado. Cada estudiante vive el proceso completo de una elección democrática. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos sobre la elección: ¿Qué aprendí sobre votar y decidir en grupo? ¿Cómo lo aprendí? ¿Cómo me sentí al respetar el resultado, aunque no ganara mi opción? Valoramos el voto y el diálogo como formas justas de decidir y aprendemos a respetar las decisiones de la mayoría. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La elección del aula',
          'Simulacro de elección democrática con campaña, voto secreto y conteo transparente para vivenciar la toma de decisiones.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: Guardianes de lo nuestro
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre los espacios y bienes que compartimos todos: la plaza, el parque, la escuela, los pupitres, la posta, las calles. Preguntamos: ¿De quién son? ¿Qué pasa cuando alguien los ensucia o los rompe? Los estudiantes reconocen que los bienes públicos son de toda la comunidad. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué son los BIENES y ESPACIOS PÚBLICOS: pertenecen a todos y todos debemos cuidarlos (la plaza, la escuela, los parques, las calles). Aprendemos que cuidar lo público es un deber ciudadano y que también debemos resolver nuestros conflictos de forma PACÍFICA, dialogando en lugar de pelear. Cuidar lo de todos es construir el bien común. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Elaboramos entre todos el "Mural de los Guardianes de lo nuestro": cada estudiante aporta un dibujo o mensaje sobre cómo cuidar un bien público y cómo resolver un conflicto en paz. Definimos compromisos concretos para cuidar nuestra escuela y nuestra comunidad. Colocamos el mural en un lugar visible de la escuela. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Contemplamos el mural y repasamos todo el año. Reflexionamos: ¿Qué aprendí sobre cuidar lo que es de todos y convivir en paz? ¿Cómo lo aprendí? ¿Qué tipo de ciudadano quiero ser? Cada estudiante dice un compromiso final de ciudadanía. Valoramos nuestro papel como guardianes del bien común y de la convivencia democrática. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Guardianes de lo nuestro',
          'Mural colectivo sobre el cuidado de los bienes públicos y la resolución pacífica de conflictos, cerrando el año con compromisos de ciudadanía.',
          'creativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;


-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 3 T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 3;


-- ─────────── iteracion-2i-primaria-4grado-trim2.sql ───────────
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


-- ─────────── iteracion-2j-primaria-5grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2j — Primaria · 5° Grado · Trimestre 2 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 5° T1: poesía/teatro/ortografía · operaciones con
--   fracciones y decimales, geometría y medidas · materia-química,
--   energía-electricidad y Tierra-universo · Guerra del Pacífico,
--   Guerra del Chaco/Revolución 1952 y dictaduras-democracia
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
('Primaria','Comunicación y Lenguajes','5°',2,1,
 'Lee, disfruta y produce textos literarios —poesía y teatro— reconociendo sus recursos expresivos, y aplica las normas de acentuación y el análisis de la oración para escribir con corrección, fortaleciendo la sensibilidad estética y la comunicación cuidada en la vida escolar y comunitaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en creación literaria y corrección lingüística. Verbo: Lee, disfruta y produce.'),
('Primaria','Comunicación y Lenguajes','5°',2,1,
 'Analiza los recursos de la poesía y la estructura del texto teatral, dramatiza y crea textos literarios propios, y aplica la acentuación y el análisis morfosintáctico de la oración, valorando la lengua como medio de expresión artística e identidad cultural boliviana.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis literario y reflexión gramatical. Verbo: Analiza y crea.'),

-- MATEMÁTICA
('Primaria','Matemática','5°',2,1,
 'Resuelve operaciones con fracciones y números decimales, calcula el perímetro y el área de figuras planas y maneja el sistema métrico decimal con sus conversiones, aplicándolos a situaciones de la vida productiva y comunitaria, para fortalecer el razonamiento matemático y la resolución de problemas.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en operaciones, geometría y medida aplicadas. Verbo: Resuelve y calcula.'),
('Primaria','Matemática','5°',2,1,
 'Aplica las operaciones con fracciones y decimales, las propiedades de las figuras planas y las unidades del sistema métrico decimal en la resolución de problemas del entorno, desarrollando el cálculo, la estimación y la autonomía matemática con sentido productivo.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación y resolución de problemas geométricos y de medida. Verbo: Aplica.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',2,1,
 'Investiga las propiedades y los cambios físicos y químicos de la materia, las formas y transformaciones de la energía incluyendo la electricidad, y la estructura del sistema solar y los movimientos de la Tierra, para comprender los fenómenos naturales y usar responsablemente los recursos.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en materia, energía y astronomía. Verbo: Investiga y comprende.'),
('Primaria','Ciencias Naturales','5°',2,1,
 'Experimenta con los cambios de la materia y los circuitos eléctricos, explica las transformaciones de la energía y los movimientos de la Tierra en el sistema solar, relacionando la ciencia con el cuidado del ambiente y el uso eficiente de la energía en la comunidad.',
 2, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y en aplicación tecnológica y ambiental. Verbo: Experimenta y explica.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',2,1,
 'Comprende los hechos de la historia republicana de Bolivia —la Guerra del Pacífico, la Guerra del Chaco, la Revolución de 1952 y el retorno a la democracia—, para valorar las luchas del pueblo boliviano y fortalecer una identidad crítica y comprometida con la patria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en proceso histórico republicano siglo XIX-XX. Verbo: Comprende y valora.'),
('Primaria','Ciencias Sociales','5°',2,1,
 'Investiga y analiza las guerras y transformaciones de la Bolivia republicana, desde la pérdida del litoral hasta la recuperación de la democracia, vinculando el pasado con el presente para construir una memoria histórica crítica y una ciudadanía responsable.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación histórica y memoria colectiva. Verbo: Investiga y analiza.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','5°',2,
 'El texto literario: la poesía y sus recursos',
 'La poesía como expresión literaria. El verso y la estrofa. La rima (consonante y asonante) y el ritmo. Las figuras literarias: metáfora, símil o comparación, personificación, hipérbole y repetición. El lenguaje connotativo (sentido figurado) frente al denotativo (literal). Lectura expresiva en voz alta. Poesía boliviana y popular (coplas, rondas). Creación de poemas propios sobre la naturaleza, la patria y los sentimientos.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','5°',2,
 'El texto teatral y la dramatización',
 'El texto dramático: escrito para ser representado. Estructura: actos y escenas. Los personajes y el diálogo teatral. Las acotaciones (indicaciones del autor en cursiva o entre paréntesis). El narrador en el teatro. Elementos de la representación: voz, gesto, movimiento, vestuario y escenografía sencilla. El guion teatral. Adaptación de un cuento o leyenda boliviana a obra de teatro y su dramatización en grupo.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','5°',2,
 'Ortografía y análisis de la oración',
 'La sílaba tónica y la acentuación: palabras agudas, graves (llanas) y esdrújulas, y sus reglas de tilde. El hiato y el diptongo. Uso de la tilde diacrítica básica (él/el, tú/tu, sí/si). Reglas ortográficas frecuentes: uso de B/V, C/S/Z, G/J, H. El análisis de la oración: sujeto y predicado, núcleo del sujeto y núcleo del predicado. Signos de puntuación: coma, punto y coma, dos puntos. La corrección como cuidado de la comunicación escrita.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','5°',2,
 'Operaciones con fracciones y números decimales',
 'Suma y resta de fracciones con distinto denominador (mínimo común múltiplo). Multiplicación de fracciones. Fracción de una cantidad (2/3 de 30). Operaciones con números decimales: suma y resta alineando la coma, multiplicación de decimales, y división de un decimal entre un número natural. Relación entre fracciones y decimales (3/4 = 0,75). Resolución de problemas de la vida productiva: recetas, precios, medidas, reparto y producción.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','5°',2,
 'Geometría: figuras planas, perímetro y área',
 'Rectas: paralelas, perpendiculares y secantes. Los ángulos: recto, agudo, obtuso y llano; medición con transportador. Los polígonos: triángulos (según lados y ángulos) y cuadriláteros (cuadrado, rectángulo, rombo, trapecio). El círculo y la circunferencia (radio, diámetro). Perímetro de polígonos. Área del cuadrado, el rectángulo y el triángulo (base × altura ÷ 2). Resolución de problemas de medición de terrenos, aulas y objetos de la comunidad.',
 3, 4, 'Educación productiva', ''),
('Primaria','Matemática','5°',2,
 'El sistema métrico decimal: medidas y conversiones',
 'El sistema métrico decimal. Unidades de LONGITUD (km, m, cm, mm), de MASA (kg, g, t) y de CAPACIDAD (l, ml). Múltiplos y submúltiplos. Conversiones entre unidades (1 m = 100 cm; 1 kg = 1.000 g; 1 l = 1.000 ml). Unidades de SUPERFICIE (m², cm²). Unidades de TIEMPO y su cálculo (horas, minutos, segundos). Estimación y medición real con instrumentos. Resolución de problemas con conversiones del comercio, la construcción y la cocina.',
 5, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',2,
 'La materia: propiedades y cambios físicos y químicos',
 'La materia y sus propiedades (masa, volumen, densidad). Estados de la materia y los cambios de estado. Mezclas homogéneas y heterogéneas; métodos de separación (filtración, decantación, evaporación, imantación). Introducción a átomos y elementos: la materia está formada por partículas muy pequeñas. Cambios FÍSICOS (no cambian la sustancia: romper, derretir, mezclar) y cambios QUÍMICOS (forman una nueva sustancia: oxidación, combustión, fermentación). Ejemplos de la vida cotidiana boliviana.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','5°',2,
 'La energía: electricidad, magnetismo y fuentes',
 'La energía: capacidad de producir cambios. Formas de energía y sus transformaciones. La energía eléctrica: el circuito eléctrico simple (pila, cables, foco, interruptor); conductores y aislantes. El magnetismo: los imanes, polos y la brújula. La relación electricidad-magnetismo. Fuentes de energía renovables (solar, eólica, hídrica) y no renovables (gas, petróleo) en Bolivia. El uso eficiente y responsable de la energía y el ahorro en el hogar y la escuela.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','5°',2,
 'La Tierra y el universo',
 'El universo, las galaxias y las estrellas. El sistema solar: el Sol y los ocho planetas; los planetas rocosos y gaseosos. La Tierra: sus capas (corteza, manto, núcleo) y la atmósfera. Los movimientos de la Tierra: ROTACIÓN (día y noche, 24 horas) y TRASLACIÓN (el año y las estaciones, 365 días). La Luna: sus fases (nueva, creciente, llena, menguante) y los eclipses. La observación del cielo en la cosmovisión andina (la Chakana, las Pléyades/Qutu).',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',2,
 'La Guerra del Pacífico y la pérdida del mar',
 'La Bolivia republicana del siglo XIX: caudillos y dificultades. La Guerra del Pacífico (1879-1884): causas (el salitre y el impuesto de los 10 centavos), la defensa de Calama y Eduardo Abaroa, la pérdida del Litoral y la salida al mar. Consecuencias para Bolivia: país sin costa. El reclamo histórico marítimo y su sentido para los bolivianos. El 23 de marzo, Día del Mar.',
 1, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','5°',2,
 'La Guerra del Chaco y la Revolución de 1952',
 'La Guerra del Chaco (1932-1935) entre Bolivia y Paraguay: causas (territorio y supuesto petróleo), el sufrimiento de los combatientes, las consecuencias y la pérdida territorial. El despertar social tras la guerra. La Revolución Nacional del 9 de abril de 1952: el voto universal (incluido el de mujeres e indígenas), la Reforma Agraria de 1953 (la tierra para quien la trabaja), la nacionalización de las minas (COMIBOL) y la reforma educativa. El protagonismo de obreros, campesinos y mineros.',
 3, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','5°',2,
 'De las dictaduras a la democracia',
 'El periodo de las dictaduras militares en Bolivia (décadas de 1960-1970): la falta de libertades y la resistencia del pueblo. El retorno a la democracia el 10 de octubre de 1982. La recuperación de los derechos ciudadanos y las elecciones libres. Los grandes cambios hacia el Estado Plurinacional: la Asamblea Constituyente y la Constitución de 2009. La importancia de defender la democracia, la libertad y los derechos humanos.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El taller de poesía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='El texto literario: la poesía y sus recursos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra lee con expresividad dos o tres poemas breves (de la naturaleza, de la patria, coplas bolivianas). Los estudiantes escuchan y comparten qué sintieron y qué imágenes les vinieron a la mente. Conversamos: ¿En qué se diferencia un poema de un cuento? ¿Por qué algunas frases "no se entienden de forma literal"? Recogemos sus impresiones sobre el lenguaje poético. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los elementos de la POESÍA: el VERSO (cada línea) y la ESTROFA (grupo de versos), la RIMA (consonante o asonante) y el RITMO. Conocemos las FIGURAS LITERARIAS: la METÁFORA (decir una cosa por otra: "tus ojos son dos luceros"), el SÍMIL o comparación ("blanco como la nieve"), la PERSONIFICACIÓN (dar vida a lo inanimado: "el viento susurra"), la HIPÉRBOLE (exageración) y la REPETICIÓN. Diferenciamos el lenguaje connotativo (figurado) del denotativo (literal). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En el "Taller de poesía", cada estudiante crea un poema propio de al menos dos estrofas sobre un tema que elija (su pueblo, la naturaleza, un sentimiento), usando al menos dos figuras literarias y cuidando la rima o el ritmo. Primero hacen una lluvia de imágenes y comparaciones, luego el borrador y la revisión. Compartimos los poemas en un recital del aula y armamos el "Poemario del 5°". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Tras el recital reflexionamos: ¿Qué aprendí sobre la poesía y sus recursos? ¿Cómo lo aprendí al crear mi poema? ¿Qué figura literaria me gustó más usar? ¿Cómo me sentí al leer mi poema en voz alta? Valoramos la poesía como una forma bella de expresar lo que sentimos y como parte de nuestra cultura boliviana. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de la poesía como expresión estética, valora la creación literaria propia y de sus compañeros y aprecia la poesía boliviana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce el verso, la estrofa y la rima e identifica las principales figuras literarias y el lenguaje connotativo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Crea un poema propio con estrofas, rima o ritmo y al menos dos figuras literarias, y lo lee de forma expresiva.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de poesía',
    'Lectura y creación de poemas con figuras literarias y rima, cerrando con un recital y un poemario del aula.',
    'creativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Las tablas del 5°"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='El texto teatral y la dramatización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra un fragmento de un guion teatral y lo compara con un cuento del mismo tema. Los estudiantes observan las diferencias: los nombres de los personajes antes de cada parlamento, las acotaciones, la ausencia de narrador. Leemos en voz alta el diálogo repartiendo personajes. Conversamos: ¿Cómo se cuenta una historia en el teatro? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que el TEXTO DRAMÁTICO se escribe para ser representado. Conocemos su estructura: ACTOS y ESCENAS, los PERSONAJES y el DIÁLOGO teatral, y las ACOTACIONES (las indicaciones del autor sobre gestos, tono y escenografía, que van entre paréntesis o en cursiva). Aprendemos los elementos de la representación: voz, gesto, movimiento, vestuario y escenografía. Vemos cómo se adapta un cuento o leyenda a un guion teatral. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes eligen una leyenda o cuento boliviano y lo adaptan a un breve guion teatral con personajes, diálogos y acotaciones. Reparten los papeles, ensayan cuidando la voz, el gesto y el movimiento, y preparan vestuario y escenografía sencillos con material reciclado. Cada grupo representa su obra en "Las tablas del 5°" ante la clase. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Tras las representaciones reflexionamos: ¿Qué aprendí sobre el texto teatral? ¿Cómo lo aprendí al dramatizar? ¿Qué fue lo más difícil: escribir el guion o actuar? ¿Cómo trabajamos en equipo? Valoramos el teatro como arte colectivo que nos ayuda a expresarnos y a conocer nuestras historias. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Participa con entusiasmo en el trabajo teatral en equipo, respeta los turnos y aportes de todos y valora la dramatización como expresión cultural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce la estructura del texto dramático (actos, escenas, diálogo, acotaciones) y los elementos de la representación teatral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Adapta un relato a un guion teatral con diálogos y acotaciones y participa en su dramatización ante el grupo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las tablas del 5°',
    'Adaptación de una leyenda boliviana a guion teatral y su dramatización en grupo con vestuario y escenografía sencillos.',
    'ludica', 4, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Detectives de la ortografía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='Ortografía y análisis de la oración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra escribe en la pizarra un texto breve con errores de tildes y de B/V, C/S/Z. Los estudiantes, como "detectives", buscan los errores y proponen correcciones. Conversamos: ¿Por qué unas palabras llevan tilde y otras no? ¿Cómo sabemos qué letra usar? Despertamos la necesidad de conocer las reglas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos a separar SÍLABAS e identificar la SÍLABA TÓNICA. Clasificamos las palabras en AGUDAS (tilde si terminan en n, s o vocal), GRAVES o llanas (tilde si NO terminan en n, s o vocal) y ESDRÚJULAS (siempre llevan tilde). Conocemos el diptongo y el hiato, y la tilde diacrítica (él/el, tú/tu, sí/si). Repasamos reglas de B/V, C/S/Z, G/J, H. Aprendemos el ANÁLISIS de la oración: sujeto y predicado con sus núcleos, y el uso de la coma, el punto y coma y los dos puntos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos a los "Detectives de la ortografía": en grupos clasifican palabras en agudas, graves y esdrújulas y colocan las tildes, y corrigen un texto con errores. Luego cada estudiante escribe un párrafo propio sobre un tema libre, lo revisa aplicando las reglas de acentuación y ortografía, y analiza la oración principal separando sujeto y predicado con sus núcleos. Intercambian para una corrección entre pares. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la acentuación y el análisis de la oración? ¿Cómo lo aprendí? ¿Qué regla me cuesta más recordar y cómo puedo practicarla? ¿Por qué escribir correctamente ayuda a que me entiendan mejor? Valoramos la ortografía como una forma de cuidar y respetar nuestra comunicación. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la corrección ortográfica como cuidado de la comunicación y muestra perseverancia al revisar y mejorar sus textos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Clasifica las palabras por su acentuación, conoce las reglas de tilde y ortográficas frecuentes, e identifica sujeto y predicado con sus núcleos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Aplica las reglas de acentuación y ortografía al escribir y revisar un texto propio y analiza la oración separando sujeto y predicado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Detectives de la ortografía',
    'Juego de corrección ortográfica y acentuación con producción y revisión de un texto propio y análisis de la oración.',
    'investigativa', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "La cocina de las fracciones y decimales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='Operaciones con fracciones y números decimales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Planteamos un problema real de cocina: "Una receta necesita 1/2 taza de azúcar y 1/4 de taza de harina. ¿Cuánto es en total?" y "Si quiero hacer la mitad de la receta, ¿cuánto uso?". Los estudiantes exploran con tazas y fracciones de papel. Surge la pregunta: ¿cómo sumamos fracciones con distinto denominador? Recogemos sus estrategias. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a SUMAR y RESTAR fracciones con DISTINTO DENOMINADOR buscando el mínimo común múltiplo para igualar denominadores. Aprendemos a MULTIPLICAR fracciones (numerador × numerador, denominador × denominador) y a calcular la FRACCIÓN DE UNA CANTIDAD (2/3 de 30 = 20). Trabajamos las OPERACIONES CON DECIMALES: suma y resta alineando la coma, multiplicación de decimales y división de un decimal entre un natural. Relacionamos fracción y decimal (3/4 = 0,75). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "La cocina de las fracciones y decimales", cada grupo resuelve problemas de recetas, precios y medidas que requieren sumar, restar y multiplicar fracciones y decimales (ajustar una receta, calcular el costo de varios productos con decimales, repartir). Cada estudiante crea y resuelve un problema propio del mercado o la cocina y verifica el resultado con un compañero. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre operar con fracciones y decimales? ¿Cómo lo aprendí? ¿Por qué necesito igualar denominadores para sumar fracciones? ¿Dónde uso estas operaciones en la vida de mi familia? Compartimos el problema más útil que resolvimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Demuestra orden y perseverancia en el cálculo, comparte estrategias y valora la utilidad de las fracciones y decimales en la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la suma, resta y multiplicación de fracciones con distinto denominador y las operaciones con números decimales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve operaciones y problemas con fracciones y decimales del contexto productivo y verifica sus resultados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La cocina de las fracciones y decimales',
    'Resolución de problemas de recetas y precios con suma, resta y multiplicación de fracciones y operaciones con decimales.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "Arquitectos del 5°"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='Geometría: figuras planas, perímetro y área';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Observamos las formas geométricas del aula y la escuela: las baldosas, las ventanas, la cancha, los ladrillos. Los estudiantes identifican figuras (cuadrados, rectángulos, triángulos) y tipos de líneas (paralelas, que se cruzan). Preguntamos: ¿Cómo sabemos cuánto mide el borde de la cancha? ¿Y cuánta superficie ocupa? Despertamos la noción de perímetro y área. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las RECTAS (paralelas, perpendiculares, secantes) y los ÁNGULOS (recto, agudo, obtuso, llano) y su medición con transportador. Conocemos los POLÍGONOS: triángulos (según lados y ángulos) y cuadriláteros (cuadrado, rectángulo, rombo, trapecio), y el círculo (radio y diámetro). Aprendemos a calcular el PERÍMETRO (suma de los lados) y el ÁREA del cuadrado y el rectángulo (lado × lado, base × altura) y del triángulo (base × altura ÷ 2). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Como "Arquitectos del 5°", cada grupo mide con regla o cinta espacios y objetos reales (el aula, una mesa, la cancha, un terreno dibujado) y calcula su perímetro y su área. Luego diseñan en papel cuadriculado el plano de un espacio (su casa ideal, un huerto escolar) con figuras geométricas, calculando el perímetro y el área de cada parte. Presentan su diseño con los cálculos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las figuras planas, el perímetro y el área? ¿Cómo lo aprendí midiendo y diseñando? ¿En qué se diferencian el perímetro y el área? ¿Para qué sirve esto en la construcción o la agricultura de mi comunidad? Compartimos el diseño que más nos gustó. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con precisión y orden en la medición y el diseño, colabora con su grupo y valora la geometría en la vida productiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce rectas, ángulos y polígonos, y comprende cómo se calcula el perímetro y el área del cuadrado, el rectángulo y el triángulo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Mide figuras reales, calcula su perímetro y área y diseña un plano con figuras geométricas y sus cálculos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Arquitectos del 5°',
    'Medición de espacios reales y diseño de un plano calculando perímetros y áreas de figuras planas.',
    'creativa', 4, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Los maestros de la medida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='El sistema métrico decimal: medidas y conversiones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos al aula productos con sus etiquetas: una bolsa de azúcar (1 kg), una botella (2 litros), una cinta métrica. Los estudiantes leen las medidas y conversamos: ¿Cuántos gramos hay en un kilo? ¿Cuántos mililitros en un litro? ¿Por qué a veces medimos en metros y a veces en centímetros? Despertamos la necesidad de convertir unidades. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos el SISTEMA MÉTRICO DECIMAL: unidades de LONGITUD (km, m, cm, mm), de MASA (kg, g, t) y de CAPACIDAD (l, ml), con sus múltiplos y submúltiplos. Aprendemos las CONVERSIONES (1 m = 100 cm; 1 km = 1.000 m; 1 kg = 1.000 g; 1 l = 1.000 ml): multiplicar al pasar a unidad menor, dividir al pasar a unidad mayor. Conocemos las unidades de SUPERFICIE (m², cm²) y de TIEMPO (h, min, s). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Como "Maestros de la medida", cada grupo realiza mediciones reales (longitudes con cinta, masa con balanza si hay, capacidad con recipientes) y registra los datos. Luego resuelven una tabla de conversiones y problemas del contexto: cuántos vasos de 250 ml llenan una jarra de 2 l, cuántos gramos hay en 3,5 kg, cuántos metros mide un terreno en cm. Cada estudiante crea un problema de conversión de su entorno. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema métrico y las conversiones? ¿Cómo lo aprendí midiendo? ¿Cuándo paso de una unidad mayor a una menor multiplico o divido? ¿Dónde uso las medidas en mi casa, la chacra o el mercado? Compartimos una medición que nos sorprendió. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Mide con cuidado y honestidad, valora la precisión y reconoce la utilidad del sistema métrico en la vida productiva y cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Conoce las unidades de longitud, masa, capacidad, superficie y tiempo y comprende las conversiones entre ellas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Mide magnitudes reales, realiza conversiones de unidades y resuelve problemas de medida del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los maestros de la medida',
    'Medición real y conversiones del sistema métrico decimal resolviendo problemas de longitud, masa y capacidad.',
    'investigativa', 4, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "El laboratorio de la materia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=2 AND titulo='La materia: propiedades y cambios físicos y químicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos situaciones cotidianas: un papel que se rompe, un hielo que se derrite, una manzana que se oxida, leña que se quema. Los estudiantes observan y predicen: ¿En cuáles se puede recuperar lo de antes y en cuáles no? ¿Aparece algo nuevo? Recogemos sus ideas previas sobre los cambios de la materia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las PROPIEDADES de la materia (masa, volumen, densidad) y repasamos los estados y mezclas (homogéneas y heterogéneas) y su SEPARACIÓN (filtración, decantación, evaporación, imantación). Aprendemos que la materia está formada por partículas muy pequeñas (ÁTOMOS y ELEMENTOS). Distinguimos el CAMBIO FÍSICO (no cambia la sustancia: romper, derretir, mezclar) del CAMBIO QUÍMICO (se forma una sustancia nueva: oxidación, combustión, fermentación). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En "El laboratorio de la materia" realizamos experimentos seguros: separar una mezcla de agua, arena y sal (filtración y evaporación); observar la oxidación de un clavo; mezclar bicarbonato con vinagre (cambio químico con gas). Cada grupo registra en una bitácora qué tipo de cambio observó y por qué. Clasificamos los cambios observados en físicos y químicos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cambios físicos y químicos de la materia? ¿Cómo lo aprendí experimentando? ¿Cómo distingo un cambio físico de uno químico? ¿Qué cambios químicos veo al cocinar o al oxidarse las cosas en casa? Valoramos la observación cuidadosa y el método científico. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra curiosidad científica, trabaja con cuidado y seguridad en los experimentos y valora la observación rigurosa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende las propiedades de la materia, los métodos de separación de mezclas y la diferencia entre cambios físicos y químicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza experimentos de separación de mezclas y cambios de la materia y clasifica los cambios en físicos y químicos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El laboratorio de la materia',
    'Experimentos de separación de mezclas y cambios de la materia para distinguir cambios físicos de químicos.',
    'investigativa', 4, 'mixto', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Encendemos el circuito"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=2 AND titulo='La energía: electricidad, magnetismo y fuentes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Qué pasaría un día sin electricidad? ¿Qué aparatos usan energía eléctrica en casa? Mostramos una pila, un foquito y cables, y preguntamos: ¿cómo haremos para que el foco se encienda? Los estudiantes proponen ideas. Mostramos también imanes y observamos qué objetos atraen. Despertamos la curiosidad por la electricidad y el magnetismo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la ENERGÍA se transforma de una forma a otra. Conocemos el CIRCUITO ELÉCTRICO simple: pila (fuente), cables, foco (receptor) e interruptor; y los materiales CONDUCTORES (metales) y AISLANTES (plástico, madera). Aprendemos el MAGNETISMO: los imanes tienen polos norte y sur, atraen el hierro y orientan la brújula. Conocemos las FUENTES de energía renovables (solar, eólica, hídrica) y no renovables (gas, petróleo) de Bolivia, y la importancia del ahorro de energía. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En "Encendemos el circuito", cada grupo arma un circuito eléctrico simple con pila, cables y foquito, y prueba el interruptor; luego comprueban qué materiales conducen la electricidad. Otro reto: fabricar una brújula sencilla con una aguja imantada. Cada estudiante dibuja su circuito rotulando las partes y elabora una lista de acciones para ahorrar energía en casa y la escuela. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electricidad y el magnetismo? ¿Cómo lo aprendí armando el circuito? ¿Por qué es importante ahorrar energía? ¿Qué energía renovable podría aprovechar más mi comunidad? Asumimos compromisos de uso responsable de la energía. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el uso responsable y el ahorro de la energía, trabaja con cuidado en los montajes y aprecia las energías limpias de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende el circuito eléctrico simple, los conductores y aislantes, el magnetismo y las fuentes de energía renovables y no renovables.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Arma un circuito eléctrico simple, identifica conductores y aislantes y propone acciones de ahorro de energía.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Encendemos el circuito',
    'Montaje de un circuito eléctrico simple y una brújula, con identificación de conductores y compromisos de ahorro de energía.',
    'productiva', 4, 'mixto', 'bs_10_30', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Viajeros del sistema solar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=2 AND titulo='La Tierra y el universo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos mirando imágenes del cielo: ¿Por qué hay día y noche? ¿Por qué cambian las estaciones? ¿Qué es lo que vemos de noche: estrellas, planetas, la Luna? Los estudiantes comparten lo que saben y sus preguntas sobre el cielo. Recordamos que nuestros abuelos también leían el cielo (las Pléyades, la Chakana) para sembrar. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos sobre el UNIVERSO, las galaxias y las estrellas, y el SISTEMA SOLAR: el Sol y los ocho planetas (rocosos y gaseosos). Conocemos la TIERRA: sus capas (corteza, manto, núcleo) y la atmósfera. Aprendemos sus MOVIMIENTOS: la ROTACIÓN (gira sobre sí misma en 24 horas: día y noche) y la TRASLACIÓN (gira alrededor del Sol en 365 días: el año y las estaciones). Conocemos las FASES DE LA LUNA y los eclipses, y la observación del cielo en la cosmovisión andina. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Viajeros del sistema solar", cada grupo construye una maqueta o un cartel del sistema solar con los planetas en orden y a escala sencilla, usando material reciclado. Otros representan con una linterna y dos pelotas los movimientos de rotación y traslación, y las fases de la Luna. Cada estudiante elabora una ficha de un planeta o de las fases lunares con sus datos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Tierra y el universo? ¿Cómo lo aprendí con las maquetas? ¿Cómo explico ahora el día, la noche y las estaciones? ¿Qué me asombra del universo? Valoramos la observación del cielo como ciencia y como saber ancestral de nuestros pueblos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra asombro y curiosidad por el universo y valora tanto la ciencia astronómica como los saberes ancestrales sobre el cielo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Conoce el sistema solar, las capas de la Tierra y explica los movimientos de rotación y traslación y las fases de la Luna.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye una maqueta del sistema solar y representa los movimientos de la Tierra y las fases de la Luna.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Viajeros del sistema solar',
    'Construcción de una maqueta del sistema solar y representación de los movimientos de la Tierra y las fases de la Luna.',
    'creativa', 4, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "La defensa del mar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La Guerra del Pacífico y la pérdida del mar';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos un mapa antiguo de Bolivia CON costa y el actual SIN costa. Los estudiantes comparan y reaccionan: ¿Bolivia tenía mar? ¿Qué pasó? Conversamos sobre el 23 de marzo, el Día del Mar, y por qué los bolivianos seguimos reclamando una salida al océano. Recogemos lo que saben y sienten sobre el tema. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre la GUERRA DEL PACÍFICO (1879-1884): sus causas (la riqueza del salitre y el impuesto de los 10 centavos), la defensa heroica de Calama por EDUARDO ABAROA ("¿Rendirme yo? ¡Que se rinda su abuela!") y la pérdida del Litoral, que dejó a Bolivia sin salida al mar. Conocemos las consecuencias económicas y sociales de quedar sin costa, y el sentido del reclamo marítimo histórico para los bolivianos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un aspecto de la Guerra del Pacífico (las causas, Eduardo Abaroa, el territorio perdido, el reclamo actual) y elaboran un afiche informativo. Construimos juntos un mapa comparativo del territorio antes y después. Cada estudiante escribe un texto breve explicando por qué Bolivia recuerda el Día del Mar. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Guerra del Pacífico y la pérdida del mar? ¿Cómo lo aprendí? ¿Qué siento al conocer la historia de Eduardo Abaroa? ¿Por qué es importante recordar nuestra historia territorial? Valoramos la defensa de la patria y la memoria histórica. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la memoria histórica de la Guerra del Pacífico, honra la defensa de la patria y reflexiona sobre el reclamo marítimo con sentido crítico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende las causas, hechos y consecuencias de la Guerra del Pacífico y el significado del Día del Mar.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga y presenta un aspecto de la Guerra del Pacífico y elabora un mapa comparativo del territorio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La defensa del mar',
    'Estudio de la Guerra del Pacífico con afiches, mapa comparativo del territorio y reflexión sobre el Día del Mar.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "El pueblo cambia la historia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La Guerra del Chaco y la Revolución de 1952';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿Sabías que antes muchas personas no podían votar? ¿Que muchos campesinos no eran dueños de la tierra que trabajaban? Mostramos imágenes de la Guerra del Chaco y de la Revolución de 1952. Los estudiantes comparten lo que han oído de sus abuelos sobre esos tiempos. Despertamos el interés por las grandes transformaciones del país. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre la GUERRA DEL CHACO (1932-1935) entre Bolivia y Paraguay: sus causas, el sufrimiento de los soldados y la pérdida territorial, y cómo despertó la conciencia social del país. Conocemos la REVOLUCIÓN NACIONAL del 9 de abril de 1952 y sus grandes conquistas: el VOTO UNIVERSAL (también para mujeres e indígenas), la REFORMA AGRARIA de 1953 (la tierra para quien la trabaja) y la NACIONALIZACIÓN DE LAS MINAS. Valoramos el protagonismo de obreros, campesinos y mineros. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran una línea de tiempo del periodo (Guerra del Chaco 1932 → Revolución 1952 → Reforma Agraria 1953) y un cuadro de "antes y después" de la Revolución (quién votaba, quién tenía la tierra y las minas). Cada estudiante entrevista a un familiar mayor sobre cómo era la vida antes y comparte lo que descubrió. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Guerra del Chaco y la Revolución de 1952? ¿Cómo lo aprendí? ¿Por qué fue importante el voto universal y la reforma agraria? ¿Qué derechos disfruto hoy gracias a esas luchas? Valoramos las conquistas sociales del pueblo boliviano. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora las conquistas sociales del pueblo boliviano (voto universal, reforma agraria) y reconoce el protagonismo de obreros, campesinos e indígenas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende las causas y consecuencias de la Guerra del Chaco y las transformaciones de la Revolución Nacional de 1952.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo y un cuadro de cambios del periodo y recoge un testimonio familiar sobre la época.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El pueblo cambia la historia',
    'Estudio de la Guerra del Chaco y la Revolución de 1952 con línea de tiempo, cuadro de cambios y testimonio familiar.',
    'cultural', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "El regreso de la democracia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='De las dictaduras a la democracia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿Qué es la democracia? ¿Qué pasaría si no pudiéramos elegir a nuestras autoridades ni opinar libremente? Presentamos que hubo una época en Bolivia con dictaduras militares, sin libertades. Los estudiantes reflexionan sobre el valor de vivir en democracia y poder expresarse. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre el periodo de las DICTADURAS MILITARES en Bolivia (décadas de 1960-1970): la falta de libertades, la persecución y la resistencia del pueblo que luchó por sus derechos. Conocemos el RETORNO A LA DEMOCRACIA el 10 de octubre de 1982, con elecciones libres y la recuperación de los derechos ciudadanos. Aprendemos cómo el país avanzó hasta la Asamblea Constituyente y la Constitución de 2009, y por qué debemos defender siempre la democracia y los derechos humanos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un mural o cartel sobre "Los valores de la democracia" (libertad, participación, respeto, elecciones libres, derechos humanos), contrastándolos con lo que ocurría en una dictadura. Construyen una línea de tiempo desde 1982 hasta hoy. Cada estudiante escribe un compromiso para defender la democracia en su vida diaria. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerrando el recorrido histórico, reflexionamos: ¿Qué aprendí sobre las dictaduras y el regreso de la democracia? ¿Cómo lo aprendí? ¿Por qué debo cuidar y defender la democracia? ¿Cómo puedo practicar valores democráticos en mi aula y comunidad? Valoramos la democracia y los derechos humanos como una conquista que debemos proteger. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la democracia, la libertad y los derechos humanos como conquistas del pueblo y asume el compromiso de defenderlos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende el contraste entre dictadura y democracia y conoce el proceso del retorno democrático de Bolivia desde 1982.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora un mural sobre los valores democráticos y una línea de tiempo del periodo democrático y formula compromisos ciudadanos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El regreso de la democracia',
    'Estudio del paso de las dictaduras a la democracia con mural de valores democráticos, línea de tiempo y compromisos ciudadanos.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 5 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '5°' AND c.trimestre = 2;


-- ─────────── iteracion-2k-primaria-6grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2k — Primaria · 6° Grado · Trimestre 2 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 6° T1 (cierre de primaria, mirada al mundo):
--   gramática/medios/lenguas de Bolivia · geometría 3D, estadística y
--   números enteros · cuerpo y defensas, fuerzas y máquinas, biodiversidad ·
--   geografía mundial, diversidad cultural y ciudadanía global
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
('Primaria','Comunicación y Lenguajes','6°',2,1,
 'Reflexiona sobre la lengua analizando la oración y sus clases de palabras, lee críticamente los mensajes de los medios de comunicación y valora la diversidad lingüística de Bolivia, para fortalecer la comunicación consciente, el pensamiento crítico y la identidad plurilingüe.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en reflexión gramatical, lectura crítica de medios y plurilingüismo. Verbo: Reflexiona y valora.'),
('Primaria','Comunicación y Lenguajes','6°',2,1,
 'Analiza la estructura de la oración, interpreta de manera crítica la información y la publicidad de los medios, e investiga las lenguas y variedades del Estado Plurinacional, asumiendo una actitud crítica ante la información y de respeto hacia la diversidad lingüística y cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis lingüístico y consumo crítico de medios. Verbo: Analiza e interpreta.'),

-- MATEMÁTICA
('Primaria','Matemática','6°',2,1,
 'Reconoce los cuerpos geométricos y calcula volúmenes, organiza e interpreta datos estadísticos y probabilidades, y opera con números enteros iniciándose en el álgebra, aplicándolos a situaciones de la vida productiva y social, para fortalecer el razonamiento matemático y la preparación a la secundaria.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en geometría del espacio, estadística y números enteros. Verbo: Reconoce y opera.'),
('Primaria','Matemática','6°',2,1,
 'Aplica el cálculo de volúmenes de cuerpos geométricos, la representación e interpretación de datos y la probabilidad, y las operaciones con números enteros y expresiones algebraicas sencillas en la resolución de problemas, desarrollando el pensamiento lógico y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación, análisis de datos e iniciación algebraica. Verbo: Aplica y resuelve.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',2,1,
 'Comprende los sistemas de coordinación y defensa del cuerpo humano y el cuidado de la salud integral, explica las fuerzas, el movimiento y las máquinas simples, y valora la biodiversidad y las áreas protegidas de Bolivia, para promover la salud, la ciencia y la conservación de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante A: énfasis en salud integral, física de fuerzas y conservación. Verbo: Comprende y valora.'),
('Primaria','Ciencias Naturales','6°',2,1,
 'Investiga el funcionamiento del cuerpo y su defensa, experimenta con las fuerzas y las máquinas simples, y analiza la biodiversidad y la conservación de las áreas protegidas de Bolivia, relacionando la ciencia con la salud, la tecnología y el cuidado del ambiente.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis experimental y en conservación de la biodiversidad. Verbo: Investiga y analiza.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',2,1,
 'Reconoce los continentes, océanos y la diversidad cultural del mundo, y comprende los grandes problemas globales y el papel de los organismos internacionales, para asumir una ciudadanía global solidaria, respetuosa de la diversidad y comprometida con la paz y el cuidado del planeta.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en geografía mundial, diversidad cultural y ciudadanía global. Verbo: Reconoce y comprende.'),
('Primaria','Ciencias Sociales','6°',2,1,
 'Investiga la geografía y las culturas del mundo, y analiza los problemas globales y la acción de los organismos internacionales, vinculando lo local con lo global para construir una identidad abierta, crítica y solidaria con la humanidad y el planeta.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación global y pensamiento crítico planetario. Verbo: Investiga y analiza.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','6°',2,
 'Gramática: la oración y la oración compuesta',
 'Repaso de las clases de palabras (sustantivo, adjetivo, verbo, adverbio, artículo, pronombre, preposición, conjunción). La oración simple: sujeto y predicado con sus núcleos; complementos básicos (directo e indirecto, nociones). La oración compuesta por coordinación: copulativas (y), adversativas (pero), disyuntivas (o). Los conectores y nexos. La concordancia y el orden de las palabras. La gramática como herramienta para escribir con claridad y precisión.',
 1, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','6°',2,
 'La comunicación, los medios y el pensamiento crítico',
 'Los medios de comunicación: prensa, radio, televisión e internet/redes sociales. El propósito de los mensajes: informar, entretener, persuadir. La publicidad y sus estrategias (eslogan, imagen, emoción). La información veraz frente a las noticias falsas (fake news): cómo verificar una fuente. El uso responsable de internet y las redes sociales. La diferencia entre hecho y opinión en los medios. Lectura e interpretación crítica de mensajes.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','6°',2,
 'Las lenguas de Bolivia y la diversidad lingüística',
 'Bolivia plurilingüe: el castellano y los 36 idiomas oficiales de las naciones y pueblos indígena originario campesinos (CPE 2009, Art. 5). Las lenguas más habladas: quechua, aymara y guaraní. Préstamos lingüísticos entre el castellano y las lenguas originarias (palabras como cancha, poncho, chuño). Las variedades del castellano boliviano. El valor de hablar más de una lengua. El respeto y la revitalización de las lenguas originarias como patrimonio cultural.',
 5, 4, 'Educación intracultural, intercultural y plurilingüe', ''),

-- MATEMÁTICA
('Primaria','Matemática','6°',2,
 'Geometría del espacio: cuerpos geométricos y volumen',
 'Cuerpos geométricos: poliedros (prismas y pirámides) y cuerpos redondos (cilindro, cono, esfera). Elementos: caras, aristas y vértices. Desarrollo plano de un cuerpo (la plantilla para armarlo). El volumen como espacio que ocupa un cuerpo. Unidades de volumen (cm³, m³) y su relación con la capacidad (1 l = 1.000 cm³). Volumen del cubo (arista³) y del prisma o caja (largo × ancho × alto). Resolución de problemas de volumen en envases, cajas y construcciones.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',2,
 'Estadística y probabilidad',
 'La estadística: recolección y organización de datos. La encuesta y la muestra. Tablas de frecuencia. Gráficos estadísticos: de barras, de líneas y circular (de sectores). Interpretación y construcción de gráficos. Medidas: la media o promedio, la moda y el valor máximo y mínimo. Introducción a la PROBABILIDAD: sucesos seguro, posible e imposible; más probable y menos probable. Experimentos sencillos (dado, moneda). Uso de datos para tomar decisiones en la vida de la comunidad.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',2,
 'Números enteros e iniciación al álgebra',
 'Los números enteros: positivos y negativos. La recta numérica. Situaciones cotidianas: temperaturas bajo cero, altitudes y profundidades, deudas y ganancias, pisos sobre y bajo el suelo. Comparación y orden de enteros. Suma y resta sencilla de enteros. Las potencias y la raíz cuadrada exacta (introducción). Patrones numéricos y la incógnita: las ecuaciones simples (x + 3 = 8). El lenguaje algebraico básico como preparación para la secundaria.',
 5, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',2,
 'El cuerpo humano: coordinación, defensa y salud integral',
 'Los sistemas de coordinación: el sistema NERVIOSO (repaso) y el sistema ENDOCRINO (las hormonas regulan el cuerpo: crecimiento, ánimo). El sistema EXCRETOR: los riñones y la eliminación de desechos. El sistema INMUNOLÓGICO: las defensas del cuerpo contra microbios; la importancia de las vacunas. La salud integral: alimentación equilibrada, higiene, actividad física, descanso y salud emocional. Prevención de enfermedades comunes. Nociones de primeros auxilios básicos.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','6°',2,
 'Fuerzas, movimiento y máquinas simples',
 'La fuerza: empujar, jalar, su efecto sobre los objetos (movimiento, deformación). La gravedad. El movimiento: rápido y lento, trayectoria. La fricción o rozamiento. Las MÁQUINAS SIMPLES que facilitan el trabajo: la palanca, la polea, el plano inclinado, la rueda y el tornillo. Cómo las máquinas simples multiplican o cambian la dirección de la fuerza. Máquinas simples en la vida cotidiana y en el trabajo de la comunidad. La tecnología al servicio de las personas.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','6°',2,
 'Biodiversidad y áreas protegidas de Bolivia',
 'La BIODIVERSIDAD: Bolivia entre los países más megadiversos del mundo. Diversidad de ecosistemas, especies y genes. Especies endémicas y emblemáticas (cóndor, jucumari, vicuña, bufeo, paraba). Especies en peligro de extinción y sus causas (caza, tráfico, pérdida de hábitat). Las ÁREAS PROTEGIDAS de Bolivia: parques nacionales (Madidi, Noel Kempff Mercado, Sajama, Amboró). La conservación: por qué y cómo proteger la biodiversidad. El rol de las comunidades en el cuidado de la naturaleza.',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',2,
 'Los continentes y océanos: geografía del mundo',
 'El planeta Tierra: los continentes (América, Europa, África, Asia, Oceanía y la Antártida) y los océanos (Pacífico, Atlántico, Índico, Ártico y Antártico). Líneas imaginarias: ecuador, meridianos y paralelos; los hemisferios. Los husos horarios. Características generales de cada continente: relieve, clima y población. La ubicación de Bolivia y América del Sur en el mundo. El uso del mapamundi, el globo terráqueo y las coordenadas geográficas básicas.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','6°',2,
 'La diversidad cultural del mundo y el patrimonio de la humanidad',
 'La diversidad de culturas, pueblos y religiones del mundo. Las lenguas y tradiciones de distintos continentes. El respeto y la convivencia entre culturas (interculturalidad a escala global). El PATRIMONIO DE LA HUMANIDAD (UNESCO): patrimonio cultural y natural. Sitios de Bolivia reconocidos por la UNESCO (Tiwanaku, ciudad de Potosí, misiones jesuíticas de Chiquitos, Carnaval de Oruro, Sucre). La importancia de conocer y respetar otras culturas sin perder la propia identidad.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','6°',2,
 'Ciudadanía global: problemas mundiales y organismos internacionales',
 'Los grandes problemas globales: la pobreza y la desigualdad, el hambre, las guerras y conflictos, las migraciones, la contaminación y el cambio climático. La interdependencia entre los países. Los ORGANISMOS INTERNACIONALES: la ONU (Organización de las Naciones Unidas) y sus agencias (UNICEF por la niñez, UNESCO por la educación y cultura, OMS por la salud). Los Objetivos de Desarrollo Sostenible (ODS, Agenda 2030). La ciudadanía global: pensar globalmente y actuar localmente por la paz, la justicia y el planeta.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El taller de la oración compuesta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='Gramática: la oración y la oración compuesta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra escribe en la pizarra oraciones simples y otras unidas por nexos ("Llovió. Salió el sol." / "Llovió y salió el sol." / "Estudié, pero no aprobé."). Los estudiantes notan la diferencia y proponen cómo unir dos ideas en una sola oración. Conversamos: ¿Qué palabras nos sirven para enlazar ideas? Recogemos sus ideas sobre los nexos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Repasamos las CLASES DE PALABRAS (sustantivo, adjetivo, verbo, adverbio, artículo, pronombre, preposición, conjunción) y la ORACIÓN SIMPLE con sujeto y predicado y sus núcleos. Aprendemos la ORACIÓN COMPUESTA por coordinación: COPULATIVA (une con "y"), ADVERSATIVA (contrapone con "pero") y DISYUNTIVA (da opción con "o"). Reconocemos los NEXOS o conectores y cómo cambian el sentido de lo que decimos. Practicamos uniendo oraciones simples en compuestas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En el "Taller de la oración compuesta", cada grupo recibe pares de oraciones simples y las une con distintos nexos, observando cómo cambia el significado. Luego cada estudiante escribe un párrafo propio de al menos 5 oraciones, usando al menos dos oraciones compuestas (copulativa, adversativa o disyuntiva), subraya los nexos e identifica sujeto y predicado en dos de ellas. Intercambian para revisión entre pares. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración compuesta y los nexos? ¿Cómo lo aprendí? ¿Cómo me ayuda a escribir mejor unir ideas con conectores? ¿Qué nexo uso más y cuál quiero usar más seguido? Valoramos la gramática como una herramienta para expresar ideas con claridad y precisión. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la reflexión sobre la lengua como medio para comunicarse con claridad y muestra cuidado al escribir y revisar sus textos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce las clases de palabras, la oración simple con sus núcleos y la oración compuesta por coordinación y sus nexos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Construye oraciones compuestas con distintos nexos y produce un texto aplicando la coordinación y el análisis de la oración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de la oración compuesta',
    'Unión de oraciones simples en compuestas con distintos nexos y producción de un texto con análisis de la oración.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Lectores críticos de los medios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='La comunicación, los medios y el pensamiento crítico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra distintos mensajes: una noticia, un anuncio publicitario y un mensaje de redes sociales. Los estudiantes responden: ¿Cuál informa? ¿Cuál quiere venderme algo? ¿Cuál busca emocionarme? Conversamos sobre cuántos mensajes recibimos cada día y si todos dicen la verdad. Despertamos la mirada crítica. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos sobre los MEDIOS DE COMUNICACIÓN (prensa, radio, TV, internet y redes) y los propósitos de los mensajes: INFORMAR, ENTRETENER y PERSUADIR. Analizamos la PUBLICIDAD y sus estrategias (eslogan, imágenes atractivas, apelar a emociones). Aprendemos a distinguir la información VERAZ de las NOTICIAS FALSAS (fake news) y cómo VERIFICAR una fuente (¿quién lo dice?, ¿hay pruebas?, ¿otras fuentes lo confirman?). Reflexionamos sobre el uso responsable de internet y las redes. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Como "Lectores críticos de los medios", cada grupo analiza un mensaje real (noticia, anuncio o publicación) usando una guía: ¿Quién lo emite? ¿Cuál es su propósito? ¿Es hecho u opinión? ¿Es confiable? Luego, cada grupo crea su propio mensaje responsable (un afiche informativo o una campaña sobre el buen uso de las redes) aplicando lo aprendido. Presentamos los análisis y campañas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y el pensamiento crítico? ¿Cómo lo aprendí? ¿Cómo voy a reaccionar la próxima vez que vea una noticia dudosa o un anuncio? ¿Uso las redes de forma responsable? Valoramos el pensamiento crítico como una herramienta para no dejarnos engañar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Asume una actitud crítica y responsable frente a los mensajes de los medios y el uso de internet y las redes sociales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce los medios y los propósitos de los mensajes, las estrategias de la publicidad y cómo verificar la veracidad de la información.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente un mensaje de los medios y crea un mensaje propio responsable e informativo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lectores críticos de los medios',
    'Análisis crítico de mensajes de los medios y la publicidad y creación de un mensaje propio responsable.',
    'productiva', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "El mapa de nuestras lenguas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='Las lenguas de Bolivia y la diversidad lingüística';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Conversamos: ¿Qué lenguas se hablan en tu familia o comunidad además del castellano? ¿Conoces palabras en quechua, aymara o guaraní? Los estudiantes comparten palabras y saludos en lenguas originarias (kamisaraki, imaynalla). Anotamos las lenguas que conocemos. Despertamos el orgullo por la riqueza lingüística de Bolivia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que Bolivia es un país PLURILINGÜE: la CPE 2009 reconoce el castellano y 36 IDIOMAS OFICIALES de las naciones y pueblos indígena originario campesinos. Las lenguas originarias más habladas son el QUECHUA, el AYMARA y el GUARANÍ. Conocemos los PRÉSTAMOS lingüísticos: palabras que pasaron de las lenguas originarias al castellano (cancha, poncho, chuño, palta) y viceversa. Valoramos hablar más de una lengua y la importancia de mantener vivas las lenguas originarias. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Elaboramos "El mapa de nuestras lenguas": en un mapa de Bolivia, ubicamos las principales lenguas originarias por región. Cada estudiante, con ayuda de su familia, recoge al menos 5 palabras o una frase corta en una lengua originaria con su significado, y arma una mini-ficha ilustrada. Reunimos un "Diccionario plurilingüe del 6°" con saludos y palabras en varias lenguas de Bolivia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Compartimos las palabras recogidas. Reflexionamos: ¿Qué aprendí sobre las lenguas de Bolivia? ¿Cómo lo aprendí con mi familia? ¿Por qué es importante que no se pierdan las lenguas originarias? ¿Qué lengua me gustaría aprender? Valoramos la diversidad lingüística como un tesoro de la identidad plurinacional. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la diversidad lingüística de Bolivia como patrimonio cultural y muestra respeto y orgullo por las lenguas originarias.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce el carácter plurilingüe de Bolivia, las principales lenguas originarias y los préstamos lingüísticos con el castellano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Investiga palabras en una lengua originaria y participa en la elaboración de un mapa y un diccionario plurilingüe.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mapa de nuestras lenguas',
    'Investigación familiar de las lenguas de Bolivia con un mapa lingüístico y un diccionario plurilingüe del aula.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Constructores en 3D"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='Geometría del espacio: cuerpos geométricos y volumen';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos cajas, latas, pelotas y conos del entorno. Los estudiantes los agrupan por su forma y describen sus diferencias con las figuras planas: "estos tienen volumen, ocupan espacio". Preguntamos: ¿Cuánto cabe en esta caja? ¿Cómo lo calculamos? Despertamos la noción de cuerpo geométrico y volumen. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos los CUERPOS GEOMÉTRICOS: poliedros (PRISMAS y PIRÁMIDES) y cuerpos redondos (CILINDRO, CONO, ESFERA). Identificamos sus elementos: CARAS, ARISTAS y VÉRTICES, y el DESARROLLO PLANO (la plantilla para armarlos). Aprendemos el VOLUMEN como el espacio que ocupa un cuerpo, sus unidades (cm³, m³) y la relación con la capacidad (1 l = 1.000 cm³). Calculamos el volumen del CUBO (arista³) y del PRISMA o caja (largo × ancho × alto). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Como "Constructores en 3D", cada grupo arma cuerpos geométricos a partir de su desarrollo plano (plantillas en cartulina) e identifica sus caras, aristas y vértices. Luego miden cajas reales y calculan su volumen con la fórmula. Resuelven problemas: ¿cuántas cajitas caben en una caja grande?, ¿cuánta agua cabe en un recipiente? Cada estudiante crea un cuerpo y calcula su volumen. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cuerpos geométricos y el volumen? ¿Cómo lo aprendí construyendo? ¿En qué se diferencia el área del volumen? ¿Dónde calculo volúmenes en la vida real (envases, depósitos, construcción)? Compartimos el cuerpo que más nos costó armar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con precisión y orden en la construcción y el cálculo, colabora con su grupo y valora la geometría en la vida productiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce los cuerpos geométricos y sus elementos y comprende el concepto y el cálculo del volumen del cubo y el prisma.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Arma cuerpos geométricos desde su desarrollo plano y calcula el volumen de cajas y recipientes reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Constructores en 3D',
    'Armado de cuerpos geométricos desde su desarrollo plano y cálculo del volumen de cajas y recipientes reales.',
    'creativa', 4, 'mixto', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "El laboratorio de datos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='Estadística y probabilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Planteamos una pregunta de interés del curso: "¿Cuál es el deporte favorito del 6°?" o "¿Cómo vienen los estudiantes a la escuela?". Hacemos una votación rápida y anotamos los resultados en la pizarra de forma desordenada. Conversamos: ¿Cómo organizamos estos datos para entenderlos mejor? Despertamos la necesidad de la estadística. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos la ESTADÍSTICA: recolectar datos (encuesta, muestra) y organizarlos en TABLAS DE FRECUENCIA. Conocemos los GRÁFICOS: de BARRAS, de LÍNEAS y CIRCULAR (de sectores), y cuándo usar cada uno. Aprendemos a calcular la MEDIA o promedio (sumar y dividir entre la cantidad), la MODA (el dato que más se repite) y el máximo y el mínimo. Introducimos la PROBABILIDAD: sucesos SEGURO, POSIBLE e IMPOSIBLE, y más o menos probable (dado, moneda). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El laboratorio de datos", cada grupo realiza una encuesta corta a sus compañeros sobre un tema, organiza los datos en una tabla de frecuencia y construye un gráfico (de barras o circular). Calculan la moda y el promedio. Además, realizan un experimento de probabilidad (lanzar un dado o moneda varias veces) y registran los resultados. Presentan sus conclusiones al curso. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estadística y la probabilidad? ¿Cómo lo aprendí con la encuesta? ¿Para qué sirven los gráficos y el promedio en la vida real? ¿Dónde veo estadísticas (deportes, salud, noticias)? Valoramos los datos como una forma de conocer la realidad y tomar buenas decisiones. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con honestidad en la recolección de datos, colabora en el equipo y valora la estadística para comprender la realidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la organización de datos en tablas y gráficos, las medidas de media y moda y las nociones básicas de probabilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Realiza una encuesta, organiza los datos en tabla y gráfico, calcula media y moda y experimenta con la probabilidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El laboratorio de datos',
    'Encuesta, organización de datos en tablas y gráficos, cálculo de media y moda y experimentos de probabilidad.',
    'investigativa', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El mundo de los enteros"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='Números enteros e iniciación al álgebra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Conversamos sobre situaciones de la vida con "menos que cero": la temperatura bajo cero en el altiplano en invierno, las profundidades del lago, los pisos de un sótano, una deuda. Los estudiantes proponen ejemplos. Preguntamos: ¿Cómo escribimos "5 grados bajo cero"? Despertamos la idea de los números negativos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos los NÚMEROS ENTEROS: positivos (+) y negativos (−), y el cero, ubicados en la RECTA NUMÉRICA. Los relacionamos con la vida: temperaturas, altitudes y profundidades, deudas y ganancias. Aprendemos a COMPARAR y ORDENAR enteros y a SUMAR y RESTAR enteros sencillos. Conocemos las POTENCIAS y la RAÍZ CUADRADA exacta (introducción). Iniciamos el ÁLGEBRA: los patrones numéricos y la incógnita en ecuaciones simples (x + 3 = 8), como preparación para la secundaria. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El mundo de los enteros", cada grupo trabaja con una recta numérica gigante en el piso y se desplaza según operaciones con enteros (avanzar = positivo, retroceder = negativo). Resuelven problemas con temperaturas, altitudes y deudas. Luego cada estudiante resuelve ecuaciones simples (hallar la incógnita) y crea un problema con números enteros de su entorno. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números enteros y las ecuaciones? ¿Cómo lo aprendí en la recta numérica? ¿Dónde uso los números negativos en la vida diaria? ¿Cómo me preparo para las matemáticas de la secundaria? Compartimos un ejemplo de número negativo de nuestro entorno. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra perseverancia ante los nuevos conceptos, comparte estrategias y valora la utilidad de los números enteros en la vida real.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende los números enteros y su orden en la recta, la suma y resta sencilla de enteros y la noción de incógnita en ecuaciones simples.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Ubica y opera con números enteros, resuelve ecuaciones simples y plantea problemas con números negativos del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de los enteros',
    'Trabajo con números enteros en la recta numérica y resolución de ecuaciones simples como preparación a la secundaria.',
    'ludica', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Las defensas de mi cuerpo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=2 AND titulo='El cuerpo humano: coordinación, defensa y salud integral';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Por qué nos enfermamos a veces y otras no? ¿Qué hace el cuerpo cuando entra un microbio? ¿Para qué sirven las vacunas? Los estudiantes comparten experiencias de enfermedades comunes y cómo se cuidaron. Despertamos el interés por las defensas del cuerpo y la salud integral. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los sistemas de COORDINACIÓN: el NERVIOSO (repaso) y el ENDOCRINO (las hormonas regulan el crecimiento y el ánimo). Conocemos el sistema EXCRETOR (los riñones eliminan desechos) y el sistema INMUNOLÓGICO (las defensas contra los microbios y el papel de las VACUNAS). Aprendemos la SALUD INTEGRAL: alimentación equilibrada, higiene, actividad física, descanso y salud emocional, y la prevención de enfermedades comunes. Conocemos primeros auxilios básicos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Defensores de la salud", cada grupo elabora un cartel o esquema sobre un tema: cómo nos defienden las vacunas, cómo cuidar los riñones, o los hábitos de la salud integral. Crean también una "guía de primeros auxilios básicos" para el aula (qué hacer ante una herida pequeña, un golpe, una hemorragia nasal). Cada estudiante diseña su plan personal de vida saludable. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las defensas del cuerpo y la salud integral? ¿Cómo lo aprendí? ¿Por qué son importantes las vacunas y los buenos hábitos? ¿Qué hábito voy a mejorar en mi vida? Valoramos nuestro cuerpo y asumimos el compromiso de cuidar nuestra salud integral. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el cuidado de su cuerpo y su salud integral y asume hábitos saludables y de prevención con responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende los sistemas de coordinación, excreción y defensa del cuerpo, el papel de las vacunas y los pilares de la salud integral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora material sobre la defensa del cuerpo y la salud integral y una guía de primeros auxilios básicos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las defensas de mi cuerpo',
    'Estudio de los sistemas de defensa y la salud integral con carteles y una guía de primeros auxilios del aula.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Inventores de máquinas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=2 AND titulo='Fuerzas, movimiento y máquinas simples';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Proponemos un reto: levantar un objeto pesado o subir una carga. Los estudiantes prueban con sus manos y luego con una tabla inclinada o un palo como palanca. Conversamos: ¿Por qué con la tabla o el palo cuesta menos? ¿Qué herramientas usamos en casa para hacer fuerza más fácil? Despertamos la idea de las máquinas simples. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos qué es una FUERZA (empujar o jalar) y sus efectos (mover o deformar). Conocemos la GRAVEDAD, el MOVIMIENTO y la FRICCIÓN o rozamiento. Aprendemos las MÁQUINAS SIMPLES que facilitan el trabajo: la PALANCA, la POLEA, el PLANO INCLINADO, la RUEDA y el TORNILLO, y cómo multiplican o cambian la dirección de la fuerza. Identificamos máquinas simples en herramientas cotidianas (tijera, carretilla, rampa, sacapuntas) y en el trabajo de la comunidad. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Inventores de máquinas", cada grupo construye una máquina simple con material reciclado (una palanca con una regla, una polea con un carrete, un plano inclinado) y comprueba cómo facilita el trabajo. Identifican máquinas simples escondidas en objetos cotidianos. Cada estudiante diseña en papel una máquina que combine al menos dos máquinas simples para resolver un problema real. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fuerzas y las máquinas simples? ¿Cómo lo aprendí construyendo? ¿Cómo nos ayudan las máquinas en el trabajo diario? ¿Qué máquina simple es la más útil en mi comunidad? Valoramos la tecnología y el ingenio humano al servicio del trabajo. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra curiosidad e ingenio, trabaja en equipo con cuidado y valora la tecnología al servicio del trabajo de la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende la fuerza y sus efectos, el movimiento y la fricción, y las máquinas simples y cómo facilitan el trabajo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye una máquina simple con material reciclado y diseña una máquina que combina máquinas simples para un problema real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Inventores de máquinas',
    'Construcción de máquinas simples con material reciclado y diseño de una máquina compuesta para un problema real.',
    'productiva', 4, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Guardianes de la biodiversidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=2 AND titulo='Biodiversidad y áreas protegidas de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos imágenes de animales y plantas únicos de Bolivia (cóndor, jucumari, vicuña, bufeo, paraba, puya raimondi). Conversamos: ¿Conoces estos seres? ¿Sabías que muchos solo viven en Bolivia? ¿Cuáles están en peligro? Los estudiantes comparten lo que saben. Despertamos el orgullo y la preocupación por la biodiversidad del país. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que Bolivia es uno de los países MEGADIVERSOS del mundo: gran diversidad de ecosistemas, especies y genes. Conocemos especies ENDÉMICAS y emblemáticas y las que están en PELIGRO DE EXTINCIÓN por la caza, el tráfico y la pérdida de hábitat. Aprendemos sobre las ÁREAS PROTEGIDAS de Bolivia (parques nacionales Madidi, Noel Kempff Mercado, Sajama, Amboró) y por qué la CONSERVACIÓN es importante. Reconocemos el rol de las comunidades en cuidar la naturaleza. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Guardianes de la biodiversidad", cada grupo investiga un área protegida o una especie en peligro de Bolivia y elabora una ficha-afiche: dónde está, qué la hace especial, qué la amenaza y cómo protegerla. Construimos un mapa de las áreas protegidas de Bolivia. Cada estudiante diseña una campaña o mensaje para proteger una especie boliviana. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biodiversidad y las áreas protegidas de Bolivia? ¿Cómo lo aprendí? ¿Por qué Bolivia es tan rica en naturaleza y por qué debemos cuidarla? ¿Qué puedo hacer yo para proteger la biodiversidad? Asumimos el compromiso de ser guardianes de la Madre Tierra. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la biodiversidad de Bolivia como patrimonio natural y asume compromisos concretos para su conservación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende la megadiversidad de Bolivia, las especies en peligro y el sentido de las áreas protegidas y la conservación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Investiga un área protegida o especie en peligro y crea una ficha-afiche y una campaña de conservación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Guardianes de la biodiversidad',
    'Investigación de áreas protegidas y especies en peligro de Bolivia con fichas-afiche y una campaña de conservación.',
    'creativa', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "La vuelta al mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='Los continentes y océanos: geografía del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Presentamos un mapamundi y un globo terráqueo. Los estudiantes ubican Bolivia y observan lo grande que es el planeta. Conversamos: ¿Cuántos continentes hay? ¿Cuál es el océano más grande? ¿Por qué cuando aquí es de día en otro lugar es de noche? Despertamos la curiosidad por la geografía del mundo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los CONTINENTES (América, Europa, África, Asia, Oceanía y la Antártida) y los OCÉANOS (Pacífico, Atlántico, Índico, Ártico y Antártico). Conocemos las LÍNEAS IMAGINARIAS: el ecuador, los meridianos y paralelos, y los hemisferios, y la idea de los HUSOS HORARIOS. Aprendemos características generales de cada continente (relieve, clima, población) y ubicamos a Bolivia y América del Sur en el mundo, usando coordenadas geográficas básicas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En "La vuelta al mundo", cada grupo recibe un continente para investigar y elaborar una ficha: países destacados, idiomas, relieve, clima y un dato curioso. Ubican los continentes y océanos en un mapamundi mudo. Cada estudiante elige un país del mundo que le gustaría conocer y explica por qué, ubicándolo en el mapa. Armamos un gran mapamundi del 6°. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los continentes y océanos del mundo? ¿Cómo lo aprendí? ¿Cómo me ayuda conocer la geografía mundial a entender las noticias y el mundo? ¿Qué lugar del planeta me gustaría conocer? Valoramos pertenecer a un mundo grande y diverso del que Bolivia forma parte. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Muestra interés por conocer el mundo y valora la pertenencia de Bolivia a un planeta grande y diverso.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los continentes y océanos, las líneas imaginarias y los hemisferios, y ubica a Bolivia en el mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga un continente, ubica continentes y océanos en un mapamundi y localiza países usando nociones de coordenadas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La vuelta al mundo',
    'Investigación de los continentes y océanos y construcción de un mapamundi del aula con la ubicación de Bolivia en el mundo.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "El mosaico de culturas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='La diversidad cultural del mundo y el patrimonio de la humanidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de personas, vestimentas, comidas y fiestas de distintos países del mundo. Los estudiantes observan las diferencias y semejanzas con nuestra cultura. Conversamos: ¿Todas las personas del mundo viven igual? ¿Qué tenemos en común a pesar de ser distintos? Despertamos el respeto por la diversidad cultural global. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre la DIVERSIDAD CULTURAL del mundo: distintas culturas, pueblos, lenguas, religiones y tradiciones en cada continente. Aprendemos el valor de la INTERCULTURALIDAD a escala global: respetar y convivir con otras culturas sin perder la propia. Conocemos el PATRIMONIO DE LA HUMANIDAD (UNESCO), cultural y natural, y los sitios de BOLIVIA reconocidos (Tiwanaku, ciudad de Potosí, misiones de Chiquitos, Carnaval de Oruro, Sucre). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Organizamos "El mosaico de culturas": cada grupo investiga una cultura del mundo (su país, vestimenta, comida, fiesta, lengua) y prepara un stand o cartel. Realizamos una pequeña feria cultural del mundo. Otro grupo investiga un sitio del Patrimonio de la Humanidad de Bolivia. Cada estudiante reflexiona por escrito qué valora de otra cultura y qué valora de la suya. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Recorremos la feria cultural. Reflexionamos: ¿Qué aprendí sobre la diversidad cultural del mundo? ¿Cómo lo aprendí? ¿Por qué es importante respetar otras culturas sin perder la nuestra? ¿Por qué nuestro patrimonio es valioso para toda la humanidad? Valoramos la riqueza cultural del mundo y la nuestra. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Respeta y valora la diversidad cultural del mundo y reconoce el patrimonio propio y de la humanidad como un tesoro compartido.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende la diversidad cultural del mundo, la interculturalidad y el concepto de patrimonio de la humanidad con ejemplos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga y presenta una cultura del mundo o un sitio patrimonial y reflexiona sobre el respeto intercultural.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mosaico de culturas',
    'Feria de culturas del mundo y estudio del patrimonio de la humanidad, valorando la interculturalidad y la identidad propia.',
    'cultural', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Ciudadanos del mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='Ciudadanía global: problemas mundiales y organismos internacionales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos sobre noticias del mundo: ¿Has oído de guerras, hambre, niños sin escuela, desastres por el clima en otros países? ¿Crees que lo que pasa lejos nos afecta? Los estudiantes comparten lo que conocen. Despertamos la idea de que compartimos un solo planeta y problemas comunes. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los grandes PROBLEMAS GLOBALES: la pobreza y la desigualdad, el hambre, las guerras, las migraciones y la contaminación. Comprendemos la INTERDEPENDENCIA entre los países. Conocemos los ORGANISMOS INTERNACIONALES: la ONU y sus agencias (UNICEF por la niñez, UNESCO por la educación y cultura, OMS por la salud), y los OBJETIVOS DE DESARROLLO SOSTENIBLE (ODS, Agenda 2030). Aprendemos qué es la CIUDADANÍA GLOBAL: pensar globalmente y actuar localmente por la paz, la justicia y el planeta. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Como "Ciudadanos del mundo", cada grupo elige un problema global o un ODS y elabora un afiche con el problema, sus causas y propuestas de acción local. Simulamos una pequeña "asamblea de la ONU" donde cada grupo presenta su tema y propone soluciones. Cada estudiante escribe un compromiso personal de acción local por un mundo mejor (cuidar el agua, no discriminar, ayudar). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerrando la primaria, reflexionamos: ¿Qué aprendí sobre los problemas del mundo y la ciudadanía global? ¿Cómo lo aprendí? ¿Cómo puedo, desde mi comunidad, aportar a un mundo mejor? ¿Qué clase de ciudadano del mundo quiero ser? Valoramos nuestro papel como ciudadanos responsables de Bolivia y del planeta. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Asume una actitud solidaria y responsable como ciudadano de Bolivia y del mundo, comprometido con la paz, la justicia y el planeta.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende los principales problemas globales, la interdependencia entre países y el papel de la ONU, sus agencias y los ODS.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga un problema global o un ODS, propone acciones locales y participa en una simulación de asamblea internacional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudadanos del mundo',
    'Estudio de los problemas globales y la ONU con una simulación de asamblea internacional y compromisos de acción local.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 6 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '6°' AND c.trimestre = 2;


-- ─────────── iteracion-2l-primaria-2grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2l — Primaria · 2° Grado · Trimestre 2 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 2° T1: el cuento, textos funcionales y juego con
--   palabras · suma/resta con reagrupación, inicio a la multiplicación,
--   figuras y medidas · plantas, animales y los sentidos · el tiempo,
--   Bolivia (símbolos y departamentos) y las fiestas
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
('Primaria','Comunicación y Lenguajes','2°',2,1,
 'Escucha, comprende y recrea cuentos, produce textos cotidianos sencillos (notas, listas e invitaciones) y juega con las palabras reconociendo el abecedario, las sílabas y los signos, para fortalecer la comunicación oral y escrita en la vida familiar y comunitaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en narración, textos funcionales y conciencia lingüística. Verbo: Escucha, comprende y produce.'),
('Primaria','Comunicación y Lenguajes','2°',2,1,
 'Comprende la secuencia de los cuentos y los recrea, escribe textos breves de uso cotidiano y reconoce el orden alfabético, las sílabas y los signos de interrogación y exclamación, para comunicarse con claridad y disfrutar de la lengua en su entorno.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en comprensión narrativa y reflexión lúdica sobre la lengua. Verbo: Comprende y recrea.'),

-- MATEMÁTICA
('Primaria','Matemática','2°',2,1,
 'Resuelve adiciones y sustracciones con reagrupación hasta 100, se inicia en la multiplicación como suma de grupos iguales y reconoce figuras geométricas y medidas básicas, aplicándolos a situaciones cotidianas, para fortalecer el razonamiento matemático y la autonomía en el cálculo.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en cálculo con reagrupación, inicio a la multiplicación y geometría-medida. Verbo: Resuelve y reconoce.'),
('Primaria','Matemática','2°',2,1,
 'Aplica la adición y sustracción con reagrupación, comprende la multiplicación como grupos iguales con las tablas del 2 y el 5, e identifica figuras, longitudes, el tiempo y el dinero en situaciones del entorno, desarrollando el pensamiento lógico-matemático con sentido práctico.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación de operaciones y medida en la vida cotidiana. Verbo: Aplica y comprende.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','2°',2,1,
 'Reconoce las partes y la utilidad de las plantas, identifica los animales y sus formas de vida, y conoce los sentidos y el cuidado de su cuerpo, a través de la observación y la experiencia, para valorar la vida y practicar hábitos saludables en armonía con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante A: énfasis en plantas, animales, sentidos y salud. Verbo: Reconoce e identifica.'),
('Primaria','Ciencias Naturales','2°',2,1,
 'Observa y describe las plantas y los animales de su entorno y sus cuidados, y reconoce los sentidos y los hábitos de higiene y alimentación saludable, relacionando el cuidado de los seres vivos y del propio cuerpo con el bienestar de la comunidad.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación inclusiva'],
 'Variante B: énfasis en observación de seres vivos y cuidado del cuerpo. Verbo: Observa y describe.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','2°',2,1,
 'Reconoce el paso del tiempo y los cambios en su vida y su familia, identifica a Bolivia, sus símbolos patrios y departamentos, y valora las fiestas y tradiciones de su tierra, para fortalecer la identidad personal, familiar y plurinacional.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en tiempo, país y tradiciones. Verbo: Reconoce y valora.'),
('Primaria','Ciencias Sociales','2°',2,1,
 'Comprende las nociones de pasado y presente en su historia familiar, conoce los símbolos patrios y los departamentos de Bolivia, y participa en la valoración de las fiestas y costumbres de su comunidad, asumiendo orgullo y respeto por su identidad cultural.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante B: énfasis en historia familiar e identidad cultural. Verbo: Comprende y participa.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','2°',2,
 'El cuento: escuchamos, comprendemos y creamos',
 'El cuento como narración. La secuencia narrativa: inicio, desarrollo y final. Los personajes y el lugar donde ocurre. Escuchar cuentos con atención y recontarlos con palabras propias. Ordenar las partes de un cuento (qué pasó primero, después y al final). Creación oral y escrita de un cuento sencillo a partir de imágenes. Cuentos y leyendas de la tradición boliviana.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','2°',2,
 'Textos para comunicarnos: la nota, la lista y la invitación',
 'Los textos que usamos en la vida diaria. La NOTA o mensaje breve (para quién, qué le digo). La LISTA (de compras, de tareas, de útiles). La INVITACIÓN (a quién, a qué, cuándo y dónde). Para qué sirve cada texto. Escritura de textos funcionales cortos con sentido. Uso de mayúscula al inicio y punto al final.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','2°',2,
 'Jugamos con las palabras: abecedario, sílabas y signos',
 'El abecedario y el orden alfabético. Las sílabas: separar palabras en sílabas (palmadas), palabras de 1, 2, 3 y más sílabas. Familias de palabras y palabras que riman. Los signos de interrogación (¿?) y de exclamación (¡!) y su entonación. La mayúscula en nombres propios y al inicio de la oración. El juego con la lengua como camino para leer y escribir mejor.',
 5, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','2°',2,
 'Adición y sustracción con reagrupación hasta 100',
 'La reagrupación o "llevar": cuando las unidades suman 10 o más. Algoritmo de la adición con reagrupación hasta 100. La sustracción con desagrupación o "prestar". Estrategias con material concreto (base 10, semillas, palillos en grupos de 10). Resolución de problemas cotidianos de juntar, agregar, quitar y comparar. Verificación del resultado.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','2°',2,
 'Empezamos a multiplicar: grupos iguales, dobles y tablas del 2 y el 5',
 'La multiplicación como suma de grupos iguales (3 grupos de 4 = 4 + 4 + 4 = 12). El signo ×. El doble de un número. Construcción de las tablas del 2 y del 5 con material concreto y conteo de 2 en 2 y de 5 en 5. Representación con dibujos y arreglos rectangulares. Resolución de problemas sencillos de grupos iguales del contexto familiar y comunitario.',
 3, 4, 'Educación productiva', ''),
('Primaria','Matemática','2°',2,
 'Figuras geométricas, medidas y el dinero',
 'Figuras planas: círculo, cuadrado, triángulo y rectángulo; sus características (lados y vértices). Cuerpos del entorno (caja, pelota, lata). Medidas de longitud no convencionales (palmos, pasos) y convencionales (el centímetro y la regla). Nociones de tiempo: días de la semana, meses y el reloj en horas. El dinero boliviano: monedas y billetes, comprar y dar vuelto en situaciones sencillas.',
 5, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','2°',2,
 'Las plantas: partes, cuidado y utilidad',
 'Partes de la planta: raíz, tallo, hojas, flor y fruto. Lo que la planta necesita para vivir: agua, luz, aire y suelo. La utilidad de las plantas: alimento, sombra, medicina, oxígeno. Plantas útiles de Bolivia (papa, maíz, manzanilla). El cultivo y cuidado de una planta. Respeto por las plantas como seres vivos de la Madre Tierra.',
 1, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','2°',2,
 'Los animales y dónde viven',
 'Características de los animales. Animales domésticos y salvajes. Dónde viven (en la tierra, en el agua, en el aire) y de qué se alimentan (comen plantas, comen otros animales). El nacimiento: de huevo o del vientre de la madre. Animales de las regiones de Bolivia (llama, cóndor, jaguar, bufeo). El cuidado y respeto por los animales.',
 3, 4, 'Educación en convivencia con la Madre Tierra', ''),
('Primaria','Ciencias Naturales','2°',2,
 'Mis sentidos y el cuidado de mi cuerpo',
 'Los cinco sentidos y sus órganos: vista (ojos), oído (oídos), olfato (nariz), gusto (lengua) y tacto (piel). Para qué nos sirven y cómo nos cuidan del peligro. El cuidado de los sentidos. La higiene personal (lavado de manos, dientes, baño). La alimentación saludable y el agua. El descanso y el juego. El respeto a las personas con alguna discapacidad sensorial.',
 5, 4, 'Educación inclusiva', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','2°',2,
 'El tiempo pasa: antes y ahora',
 'Las nociones de pasado, presente y futuro. Antes y ahora: cómo hemos cambiado desde que nacimos. La historia personal y familiar (mi nacimiento, mis primeros pasos, mi primer día de escuela). Los objetos de antes y de ahora. La línea de tiempo personal sencilla. Los relatos de los abuelos sobre cómo era la vida antes.',
 1, 4, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Primaria','Ciencias Sociales','2°',2,
 'Bolivia, mi país: símbolos patrios y departamentos',
 'Bolivia, nuestro país. Los símbolos patrios: la bandera tricolor, el escudo, el himno nacional, la wiphala, la flor de la cantuta y el patujú, el cóndor. El respeto a los símbolos patrios. El mapa de Bolivia y sus 9 departamentos y sus capitales (de forma sencilla). Bolivia como un país de muchos pueblos y culturas.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','2°',2,
 'Las fiestas y tradiciones de mi tierra',
 'Las fiestas y tradiciones de la comunidad y de Bolivia. Las danzas y la música (Carnaval, Gran Poder, Pujllay, Anata). Las comidas típicas. Los trajes y la vestimenta tradicional. Las costumbres que se transmiten de los abuelos. El valor de las tradiciones como parte de nuestra identidad y el respeto a la diversidad cultural.',
 5, 4, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El cuento viajero"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='El cuento: escuchamos, comprendemos y creamos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra narra un cuento boliviano corto con voces y gestos. Los niños escuchan con atención y luego responden con alegría: ¿Quiénes salían en el cuento? ¿Dónde pasaba? ¿Qué pasó primero? ¿Cómo terminó? Recordamos juntos el cuento ayudándonos con preguntas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que un CUENTO tiene tres partes: el INICIO (se presentan los personajes y el lugar), el DESARROLLO (lo que pasa, el problema) y el FINAL (cómo termina). Conocemos a los PERSONAJES y el LUGAR. Con tarjetas de imágenes del cuento, ordenamos juntos qué pasó primero, qué después y qué al final. Usamos las palabras: primero, luego, después y al final. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Creamos "El cuento viajero": en grupos, los niños reciben 3 imágenes (inicio, desarrollo y final) y inventan un cuento ordenándolas. Lo cuentan y la maestra ayuda a escribirlo. Luego cada niño dibuja su parte favorita y escribe una oración sobre ella. Juntamos los dibujos en un librito de cuentos del aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos con palabras sencillas: ¿Qué aprendí hoy sobre los cuentos? ¿Cómo lo aprendí? ¿Qué parte del cuento me gustó más: el inicio, el medio o el final? ¿Qué cuento me cuentan en mi casa? Valoramos los cuentos como una forma linda de imaginar y compartir. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Disfruta de escuchar y crear cuentos, participa con entusiasmo y respeta los cuentos e ideas de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce las partes del cuento (inicio, desarrollo y final), sus personajes y el lugar donde ocurre.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Ordena la secuencia de un cuento, lo recrea con palabras propias y escribe una oración sobre él.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El cuento viajero',
    'Escucha, ordenamiento y recreación de un cuento con imágenes y creación de un librito de cuentos del aula.',
    'creativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "El cartero del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='Textos para comunicarnos: la nota, la lista y la invitación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra una nota ("Mamá, fui a jugar"), una lista de compras y una invitación de cumpleaños. Los niños observan y responden: ¿Para qué sirve cada una? ¿Cuál usamos para invitar? ¿Cuál para no olvidar lo que vamos a comprar? Conversamos sobre cuándo usamos estos textos en casa. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos tres textos útiles: la NOTA (un mensaje corto: a quién y qué le digo), la LISTA (cosas anotadas una debajo de otra) y la INVITACIÓN (a quién invito, a qué, cuándo y dónde). Vemos que cada uno sirve para algo distinto. Aprendemos a empezar con mayúscula y terminar las oraciones con punto. Escribimos juntos un ejemplo de cada uno en la pizarra. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos a "El cartero del aula": cada niño escribe una nota corta a un compañero, hace una lista de 5 útiles que necesita y crea una invitación para una actividad del curso. Decoran su invitación. El "cartero" reparte las notas y cada uno lee la que recibió. Exponemos las invitaciones en el aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la nota, la lista y la invitación? ¿Cómo lo aprendí? ¿Cuál me gustó más escribir? ¿Para qué me sirven estos textos en mi vida? Valoramos la escritura como una forma de comunicarnos y organizarnos cada día. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la escritura para comunicarse y organizarse y respeta los mensajes que escriben sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce para qué sirven la nota, la lista y la invitación y sus elementos básicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe una nota, una lista y una invitación sencillas con mayúscula inicial y punto final.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El cartero del aula',
    'Escritura de notas, listas e invitaciones sencillas con un juego de cartero para repartir los mensajes.',
    'productiva', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "El juego de las palabras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='Jugamos con las palabras: abecedario, sílabas y signos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Cantamos la canción del abecedario y damos palmadas separando en sílabas nuestros nombres (Ma-rí-a, Juan). Los niños cuentan cuántas palmadas tiene cada nombre. Jugamos a decir palabras que empiezan con una letra. Despertamos el gusto por jugar con los sonidos de las palabras. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos el ABECEDARIO y el ORDEN ALFABÉTICO. Separamos palabras en SÍLABAS con palmadas y las clasificamos por cantidad de sílabas (1, 2, 3 o más). Descubrimos palabras que RIMAN (gato-pato). Aprendemos los signos de PREGUNTA (¿?) y de EXCLAMACIÓN (¡!) y cómo cambian la voz al leer. Recordamos la MAYÚSCULA en los nombres propios y al empezar una oración. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Jugamos a "El juego de las palabras" por estaciones: en una, ordenan tarjetas de palabras por la primera letra (orden alfabético); en otra, clasifican palabras según sus sílabas; en otra, buscan parejas que rimen; y en otra, leen oraciones con ¿? y ¡! con la entonación correcta. Cada niño escribe 3 nombres propios con mayúscula y una pregunta con sus signos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí jugando con las palabras? ¿Cómo lo aprendí? ¿Qué juego me gustó más? ¿Para qué me sirve conocer el abecedario y las sílabas? Valoramos que jugar con las palabras nos ayuda a leer y escribir mejor cada día. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Participa con alegría en los juegos con la lengua y colabora respetando los turnos de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce el abecedario y el orden alfabético, separa palabras en sílabas y reconoce los signos de interrogación y exclamación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Ordena palabras alfabéticamente, las separa en sílabas y escribe nombres propios y preguntas con sus signos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El juego de las palabras',
    'Juego por estaciones con el abecedario, las sílabas, las rimas y los signos de interrogación y exclamación.',
    'ludica', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Sumamos y restamos llevando"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Adición y sustracción con reagrupación hasta 100';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Con palillos en grupos de 10 y sueltos, resolvemos un problema: "Tengo 27 figuritas y me regalan 18, ¿cuántas tengo?". Los niños juntan y descubren que 7 + 8 forman más de 10, así que hacen un nuevo grupo de 10. Conversamos sobre qué pasa cuando las unidades pasan de 10. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos a SUMAR LLEVANDO (reagrupación): cuando las unidades suman 10 o más, formamos una decena y la "llevamos" a las decenas. Aprendemos a RESTAR PRESTANDO (desagrupación): cuando no alcanzan las unidades, pedimos prestada una decena. Lo mostramos con material de base 10 y con el algoritmo vertical. Repasamos que sumar y restar son operaciones contrarias. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En parejas, los niños resuelven problemas cotidianos de juntar, agregar, quitar y comparar (compras, figuritas, frutas) usando primero material concreto y luego el algoritmo con reagrupación. Cada niño inventa un problema de su vida con suma o resta llevando, lo dibuja y lo resuelve. Verificamos los resultados juntos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre sumar y restar llevando? ¿Cómo lo aprendí con los palillos? ¿Qué fue lo más difícil? ¿Dónde sumo y resto en mi casa? Valoramos el esfuerzo y compartimos un problema que resolvimos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Demuestra esfuerzo y perseverancia al resolver, comparte sus estrategias y valora la matemática en la vida diaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la reagrupación en la adición y la desagrupación en la sustracción hasta 100.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve adiciones y sustracciones con reagrupación hasta 100 y problemas cotidianos con material y algoritmo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sumamos y restamos llevando',
    'Adición y sustracción con reagrupación hasta 100 con material de base 10 y problemas cotidianos.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "Grupos iguales: empezamos a multiplicar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Empezamos a multiplicar: grupos iguales, dobles y tablas del 2 y el 5';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Repartimos semillas en grupos iguales: "Hagamos 4 montoncitos de 2 semillas cada uno. ¿Cuántas hay en total?". Los niños cuentan de 2 en 2. Luego hacemos grupos de 5 y contamos de 5 en 5. Conversamos: ¿hay una forma más rápida que contar uno por uno? Despertamos la idea de la multiplicación. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos que MULTIPLICAR es sumar GRUPOS IGUALES: 3 grupos de 4 es 4 + 4 + 4 = 12, que se escribe 3 × 4 = 12. Conocemos el signo ×. Aprendemos el DOBLE de un número (el doble de 5 es 10). Construimos juntos la TABLA DEL 2 (contando de 2 en 2) y la TABLA DEL 5 (de 5 en 5) con material y dibujos en filas y columnas (arreglos). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Jugamos a formar grupos iguales con material y a escribir la multiplicación que representa cada uno. Cada niño dibuja arreglos (filas de igual cantidad) y escribe la multiplicación. Resolvemos problemas sencillos de grupos iguales ("4 bolsas con 5 panes cada una"). Armamos entre todos un cartel con las tablas del 2 y del 5. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la multiplicación? ¿Cómo lo aprendí con los grupos? ¿Por qué multiplicar es más rápido que sumar muchas veces? ¿Dónde veo grupos iguales en mi casa? Compartimos la tabla que más nos gustó aprender. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con interés y perseverancia, colabora con sus compañeros y valora la utilidad de la multiplicación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la multiplicación como suma de grupos iguales, el doble y las tablas del 2 y del 5.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Representa grupos iguales y arreglos, escribe la multiplicación correspondiente y resuelve problemas sencillos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Grupos iguales: empezamos a multiplicar',
    'Iniciación a la multiplicación como suma de grupos iguales con dobles y las tablas del 2 y el 5.',
    'ludica', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Figuras, medidas y monedas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Figuras geométricas, medidas y el dinero';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Buscamos figuras en el aula: la ventana (rectángulo), el reloj (círculo), una señal (triángulo). Los niños nombran las formas que ven. Luego medimos la mesa con palmos y comparamos. Mostramos monedas y billetes de Bolivia y preguntamos: ¿cuánto cuesta un pan? Despertamos el interés por las figuras, las medidas y el dinero. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las FIGURAS PLANAS (círculo, cuadrado, triángulo, rectángulo) y contamos sus lados y vértices. Conocemos cuerpos del entorno (caja, pelota, lata). Aprendemos a MEDIR con palmos y pasos, y con la regla en centímetros. Repasamos los DÍAS de la semana y el RELOJ en horas. Conocemos el DINERO boliviano (monedas y billetes) y cómo se usa para comprar y dar vuelto. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En estaciones: una de figuras (arman dibujos con figuras geométricas y cuentan lados); una de medidas (miden objetos con palmos y con regla); una de tiempo (ubican días y leen horas en punto); y una "tiendita" donde compran con monedas didácticas y dan vuelto. Cada niño registra en su cuaderno lo que hizo en una estación. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las figuras, las medidas y el dinero? ¿Cómo lo aprendí en las estaciones? ¿Qué estación me gustó más? ¿Dónde uso esto en mi vida (la tienda, el reloj, las formas)? Compartimos algo que medimos o compramos. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Participa con entusiasmo en las estaciones, trabaja con orden y valora el uso de las medidas y el dinero en la vida diaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce las figuras planas y sus elementos, las medidas de longitud y tiempo y el dinero boliviano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Identifica figuras, mide longitudes, lee el reloj en horas y compra y da vuelto con dinero en situaciones sencillas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Figuras, medidas y monedas',
    'Estaciones de figuras geométricas, medición con palmos y regla, el reloj y una tiendita con dinero boliviano.',
    'investigativa', 4, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Sembramos y cuidamos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=2 AND titulo='Las plantas: partes, cuidado y utilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Observamos una planta de verdad con lupa y la tocamos con cuidado. Los niños señalan sus partes y dicen lo que ven. Conversamos: ¿Qué necesita la planta para vivir? ¿Las plantas toman agua? ¿Comen? Recogemos las ideas de los niños antes de aprender. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos las PARTES de la planta y para qué sirven: la RAÍZ (toma agua y la sostiene), el TALLO (la sostiene y lleva el agua), las HOJAS (fabrican el alimento), la FLOR y el FRUTO (con las semillas). La planta necesita AGUA, LUZ, AIRE y SUELO. Aprendemos que las plantas nos dan alimento, sombra, medicina y el aire que respiramos. Conocemos plantas útiles de Bolivia. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Cada niño siembra una semilla en un vaso con tierra o algodón húmedo y le pone su nombre. La colocamos junto a la ventana. Empezamos un "diario de mi planta" donde cada día dibujamos cómo va creciendo y anotamos si le dimos agua. Dibujamos también las partes de una planta y las rotulamos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las plantas? ¿Cómo lo aprendí sembrando? ¿Qué pasa si me olvido de regar mi planta? ¿Cómo cuido las plantas de mi casa? Valoramos las plantas como seres vivos de la Madre Tierra que debemos cuidar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora las plantas como seres vivos y demuestra responsabilidad y cuidado al sembrar y observar su planta.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce las partes de la planta y sus funciones, lo que necesita para vivir y su utilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Siembra y cuida una planta, registra su crecimiento en un diario y rotula las partes de la planta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sembramos y cuidamos',
    'Siembra de una semilla con diario de crecimiento, reconociendo las partes, necesidades y utilidad de las plantas.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "El mundo de los animales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=2 AND titulo='Los animales y dónde viven';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Jugamos a imitar animales con sonidos y movimientos, y los demás adivinan. Conversamos: ¿Qué animales conoces? ¿Cuáles viven en tu casa y cuáles en el campo? ¿Dónde vive cada uno? Recogemos lo que los niños saben sobre los animales de su entorno. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos sobre los ANIMALES: los DOMÉSTICOS (viven con las personas: perro, gallina, llama) y los SALVAJES (viven libres: cóndor, jaguar). Dónde viven: en la TIERRA, en el AGUA o en el AIRE. De qué se alimentan (plantas u otros animales). Cómo nacen: de HUEVO (gallina, pez) o del vientre de la madre (perro, vaca). Conocemos animales de las regiones de Bolivia. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos, los niños clasifican tarjetas de animales: domésticos/salvajes, dónde viven y cómo nacen. Cada niño elige un animal boliviano, lo dibuja y completa una mini-ficha (dónde vive, qué come, cómo nace). Armamos un mural "Los animales de Bolivia" con todos los dibujos por regiones. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los animales y dónde viven? ¿Cómo lo aprendí? ¿Qué animal me gustó más conocer? ¿Cómo cuido a los animales? Valoramos a los animales como seres vivos que merecen respeto y cuidado. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Muestra respeto y cuidado por los animales y participa con interés en las actividades de observación y clasificación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce animales domésticos y salvajes, dónde viven, qué comen y cómo nacen, con ejemplos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Clasifica animales según criterios sencillos y elabora una ficha de un animal boliviano.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de los animales',
    'Clasificación de animales domésticos y salvajes por dónde viven, qué comen y cómo nacen, con un mural de la fauna de Bolivia.',
    'ludica', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Exploro con mis sentidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='2°'
      AND trimestre=2 AND titulo='Mis sentidos y el cuidado de mi cuerpo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Con los ojos cerrados, los niños adivinan un sonido, un olor (una fruta), una textura (algodón, lija) y un sabor seguro. Al abrir los ojos conversamos: ¿cómo supieron qué era sin ver? ¿qué parte del cuerpo usaron? Despertamos la idea de los cinco sentidos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los CINCO SENTIDOS y sus órganos: la VISTA (ojos), el OÍDO (oídos), el OLFATO (nariz), el GUSTO (lengua) y el TACTO (piel). Cada sentido nos da información y nos cuida del peligro. Aprendemos a cuidar nuestros sentidos y el cuerpo: lavarnos las manos y los dientes, bañarnos, comer sano y tomar agua, dormir bien. Aprendemos a respetar a las personas que no pueden ver u oír. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Montamos estaciones de los sentidos con retos sencillos (reconocer sonidos, olores, sabores, texturas y colores). Cada niño registra en una ficha qué sentido usó en cada estación. Luego dibujamos "Mi cuerpo sano": el plato saludable, lavarse las manos, dormir y jugar, y elaboramos juntos los acuerdos de higiene del aula. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre mis sentidos y el cuidado de mi cuerpo? ¿Cómo lo aprendí? ¿Qué sentido me sorprendió más? ¿Qué hábito de cuidado voy a mejorar? Valoramos nuestro cuerpo y nos comprometemos a cuidarlo cada día. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora su cuerpo y sus sentidos, practica hábitos de higiene y respeta a las personas con alguna discapacidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Reconoce los cinco sentidos y sus órganos y los hábitos de higiene y alimentación saludable.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Explora con los sentidos en las estaciones y representa hábitos de cuidado del cuerpo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploro con mis sentidos',
    'Estaciones de los cinco sentidos y representación de los hábitos de higiene y alimentación saludable.',
    'productiva', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "La máquina del tiempo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='El tiempo pasa: antes y ahora';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'La maestra muestra una foto de un bebé y una de un niño grande, y objetos de antes y de ahora (una radio vieja y un celular). Los niños comparan: ¿qué cambió? Conversamos: ¿Cómo eran ustedes de bebés? ¿Qué hacen ahora que antes no podían? Despertamos la idea del paso del tiempo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos las palabras del tiempo: PASADO (lo que ya pasó), PRESENTE (ahora) y FUTURO (lo que vendrá). Aprendemos a usar "antes" y "ahora". Vemos que las personas y las cosas CAMBIAN con el tiempo: crecemos, aprendemos, y los objetos también cambian. Conocemos qué es una LÍNEA DE TIEMPO: poner en orden lo que pasó primero y después. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada niño elabora "Mi línea de tiempo" en una tira de papel con 4 momentos de su vida (bebé, primeros pasos, primer día de escuela, ahora), con dibujos en orden. Con ayuda de la familia, traen un dato de cómo era la vida antes (un juego, una comida) y lo comparten. Hacemos un cuadro de "Antes y ahora". (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el antes y el ahora? ¿Cómo lo aprendí? ¿Cómo he cambiado desde que nací? ¿Qué me contó mi familia sobre antes? Valoramos nuestra historia y a las personas mayores que recuerdan cómo era la vida antes. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora su historia personal y familiar y aprecia los relatos de las personas mayores sobre el pasado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende las nociones de pasado, presente y futuro y reconoce los cambios entre el antes y el ahora.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo personal y compara objetos y costumbres del antes y el ahora.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La máquina del tiempo',
    'Nociones de pasado y presente con una línea de tiempo personal y la comparación del antes y el ahora.',
    'cultural', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Conozco mi Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='Bolivia, mi país: símbolos patrios y departamentos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos la bandera, el escudo y la wiphala, y escuchamos un fragmento del himno. Los niños comentan: ¿Dónde han visto la bandera? ¿De qué colores es? ¿Saben cómo se llama nuestro país? Conversamos con orgullo sobre Bolivia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que nuestro país es BOLIVIA y conocemos sus SÍMBOLOS PATRIOS: la BANDERA tricolor (rojo, amarillo y verde), el ESCUDO, el HIMNO NACIONAL, la WIPHALA, la flor de la CANTUTA y el PATUJÚ, y el CÓNDOR. Aprendemos a respetarlos. Conocemos que Bolivia tiene 9 DEPARTAMENTOS y los ubicamos en el mapa de forma sencilla. Bolivia es un país de muchos pueblos y culturas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Cada niño colorea la bandera y la wiphala con sus colores correctos y dibuja un símbolo patrio que le guste, escribiendo su nombre. Entre todos armamos un mapa grande de Bolivia y ubicamos los 9 departamentos con su nombre. Señalamos en cuál vivimos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre Bolivia y sus símbolos? ¿Cómo lo aprendí? ¿Por qué debemos respetar la bandera y el himno? ¿En qué departamento vivo? Valoramos a Bolivia, nuestro país, con orgullo y respeto. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Demuestra respeto y orgullo por Bolivia y sus símbolos patrios y valora la diversidad de pueblos del país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los símbolos patrios de Bolivia y sabe que el país tiene 9 departamentos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa los símbolos patrios y ubica los departamentos de Bolivia en un mapa sencillo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Conozco mi Bolivia',
    'Reconocimiento de los símbolos patrios y los 9 departamentos de Bolivia con un mapa del aula.',
    'investigativa', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "La fiesta de mi comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='Las fiestas y tradiciones de mi tierra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes o un video corto de danzas y fiestas bolivianas (Carnaval, Caporales, Tinku). Los niños observan los trajes y los colores y conversan: ¿Han visto estas fiestas? ¿Alguien de tu familia baila? ¿Qué fiesta hay en tu comunidad? Recogemos sus experiencias con alegría. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos que las TRADICIONES son las costumbres que nos enseñan nuestros abuelos y se repiten cada año: las FIESTAS, las DANZAS, la MÚSICA, las COMIDAS típicas y la vestimenta. Conocemos algunas fiestas de Bolivia (Carnaval de Oruro, Gran Poder, Pujllay, Anata). Aprendemos que cada comunidad tiene sus propias fiestas y que son parte de lo que somos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Preparamos una pequeña "Fiesta de mi comunidad" en el aula: cada niño dibuja una danza, un traje o una comida típica de su tierra y cuenta qué es. Decoramos un rincón festivo. Si se puede, aprendemos unos pasos de una danza sencilla o compartimos un dulce típico traído de casa. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Disfrutamos del rincón festivo y reflexionamos: ¿Qué aprendí sobre las fiestas de mi tierra? ¿Cómo lo aprendí? ¿Qué fiesta me gusta más y por qué? ¿Qué tradición quiero que no se pierda? Valoramos nuestras fiestas y tradiciones con alegría y orgullo. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora y disfruta las fiestas y tradiciones de su comunidad y de Bolivia y respeta la diversidad cultural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce las fiestas, danzas, comidas y costumbres de su comunidad y de Bolivia como parte de su identidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Representa una fiesta, danza o comida típica y participa en la recreación de una fiesta de la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fiesta de mi comunidad',
    'Recreación de una fiesta tradicional con danzas, trajes y comidas típicas, valorando las costumbres de la comunidad.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 2 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '2°' AND c.trimestre = 2;


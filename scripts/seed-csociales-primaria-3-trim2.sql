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

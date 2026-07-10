-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Educación Musical · 1° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Educación Musical, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Música originaria de Bolivia: altiplano, valle y llano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1
      AND titulo='Música originaria de Bolivia: altiplano, valle y llano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',1,
      'Música originaria de Bolivia: altiplano, valle y llano',
      'Música originaria de los pueblos indígenas de Bolivia: altiplano (sikus, quenas, charango, tinku, surisikuri), valles (cueca, chacarera, bailecito) y llanos orientales (taquirari, chovena, carnavalito).',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos música de nuestra región (huayño, taquirari, cueca) e identificamos que instrumentos suenan, anotando en el cuaderno nuestras observaciones con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la MUSICA ORIGINARIA: altiplano (sikus, quenas, charango), valles (cueca, chacarera, bailecito), llanos (taquirari, chovena), para valorar nuestra diversidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En parejas elaboramos un mapa de Bolivia con los generos musicales de cada región e instrumentos tipicos, y lo socializamos en clase con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre la música originaria? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la música originaria como expresión de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la música originaria de Bolivia como expresión viva de nuestra identidad plurinacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica las caracteristicas de la música del altiplano, valle y llano de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora mapas de Bolivia con generos musicales e instrumentos por región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sonidos de nuestra tierra: la música de Bolivia.',
      'Exploramos la música originaria del altiplano, valle y llano de Bolivia.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Danzas originarias de Bolivia y su trascendencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1
      AND titulo='Danzas originarias de Bolivia y su trascendencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',1,
      'Danzas originarias de Bolivia y su trascendencia',
      'Danzas originarias de Bolivia: altiplano (diablada, morenada, tinku, tarqueada), valles (pujllay, cueca chuquisaqueña, huayño) y llanos (taquirari, chovena, macheteros), su trascendencia cultural y comunitaria.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos una danza de nuestra comunidad (diablada, taquirari, cueca) y describimos su vestimenta y significado, anotando en el cuaderno con detalles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las DANZAS ORIGINARIAS: altiplano (diablada, morenada, tinku), valles (pujllay, cueca, huayño), llanos (taquirari, chovena), para valorar nuestra cultura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un cuadro de las danzas de Bolivia con su región, vestimenta y significado, y lo socializamos en clase con participación creativa y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre las danzas originarias? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos las danzas como portadoras de identidad y memoria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora las danzas originarias como portadoras de identidad y memoria comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica las danzas originarias del altiplano, valle y llano y su trascendencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros sobre danzas de Bolivia con región, vestimenta y significado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Bailar para contar quienes somos.',
      'Analizamos las danzas originarias de Bolivia y su importancia cultural.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Historia de instrumentos musicales del Tawantinsuyo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1
      AND titulo='Historia de instrumentos musicales del Tawantinsuyo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',1,
      'Historia de instrumentos musicales del Tawantinsuyo',
      'Historia de los instrumentos musicales en el Tawantinsuyo: instrumentos de viento (quena, siku, pututo), de percusión (tambores, sonajeros) y de cuerda (tinya), su rol en ceremonias y vida comunitaria.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos un instrumento del Tawantinsuyo (quena, siku, pututo) que hayamos visto en nuestra comunidad y describimos como suena, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los INSTRUMENTOS DEL TAWANTINSUYO: viento (quena, siku, pututo), percusión (tambores, sonajeros), cuerda (tinya), para valorar nuestra herencia musical. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un catalogo ilustrado de instrumentos del Tawantinsuyo con su descripción y uso, y lo socializamos en clase con participación ordenada y respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre los instrumentos del Tawantinsuyo? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos los instrumentos ancestrales como patrimonio vivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los instrumentos del Tawantinsuyo como patrimonio vivo de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la historia y clasificación de los instrumentos del Tawantinsuyo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora catalogos ilustrados de instrumentos del Tawantinsuyo con descripción y uso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los instrumentos de nuestros abuelos: música del Tawantinsuyo.',
      'Analizamos la historia y los instrumentos musicales del Tawantinsuyo.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Clasificación de instrumentos musicales: organología
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1
      AND titulo='Clasificación de instrumentos musicales: organología';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',1,
      'Clasificación de instrumentos musicales: organología',
      'Clasificación de instrumentos musicales segun la organología: aerofonos (viento), cordofonos (cuerda), membranofonos (percusión con membrana), idiofonos (percusión propria) y electronicos, con ejemplos de Bolivia.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Traemos un instrumento de casa (guitarra, quena, bombo) o identificamos uno de nuestra comunidad y lo clasificamos segun su familia, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la CLASIFICACION INSTRUMENTAL: aerofonos (quena, siku), cordofonos (guitarra, charango), membranofonos (bombo), idiofonos (claves, maracas), para identificarlos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un cuadro clasificatorio de instrumentos de Bolivia con su familia y ejemplos, y lo socializamos en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre la clasificación de instrumentos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la diversidad de instrumentos como riqueza sonora. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la diversidad de instrumentos musicales como riqueza sonora de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la clasificación organológica de los instrumentos musicales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros clasificatorios de instrumentos con familias y ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De que suenan: clasificar los instrumentos musicales.',
      'Clasificamos los instrumentos musicales segun su forma de producir sonido.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El pentagrama y las notas musicales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1
      AND titulo='El pentagrama y las notas musicales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',1,
      'El pentagrama y las notas musicales',
      'El pentagrama como sistema de notación musical (5 lineas, 4 espacios), notas musicales (Do, Re, Mi, Fa, Sol, La, Si), su ubicación en lineas y espacios, y la clave de Sol.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Dibujamos un pentagrama en el cuaderno y ubicamos las notas Do, Re, Mi, Fa, Sol, La, Si en lineas y espacios, identificando la clave de Sol con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el PENTAGRAMA: 5 lineas, 4 espacios, notas (Do, Re, Mi, Fa, Sol, La, Si), lineas (Mi, Sol, Si, Re, Fa), espacios (Fa, La, Do, Mi), clave de Sol, para leer música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En parejas fabricamos un pizarron con pentagrama y posicionamos las notas musicales con material reciclable, socializando en clase con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el pentagrama y las notas? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la lectura musical como herramienta universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la lectura musical como herramienta universal de comunicación sonora.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el pentagrama, las notas musicales y su ubicación en lineas y espacios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Dibuja pentagramas con notas musicales y clave de Sol con material reciclable.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Leer música: el pentagrama y las notas.',
      'Aprendemos a leer el pentagrama y ubicar las notas musicales.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Himno Nacional de Bolivia: historia y significado patriotico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1
      AND titulo='Himno Nacional de Bolivia: historia y significado patriotico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',1,
      'Himno Nacional de Bolivia: historia y significado patriotico',
      'Historia del Himno Nacional de Bolivia: autores (Jose Ignacio de Sanjines, Leopoldo Benedetto Vincenti), estreno el 18 de noviembre de 1845, oficialización en 1851, y su significado como símbolo patrio.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Entonamos el Himno Nacional de Bolivia en clase e identificamos dos estrofas que nos llamen la atención, anotando su significado patriotico en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el HIMNO NACIONAL: autores (Sanjines, Vincenti), estreno 18 de noviembre 1845, oficialización 1851, símbolo patrio, para valorar nuestra Patria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un video donde entonamos el Himno Nacional con respeto y escribimos frases sobre los valores cívicos, socializando con participación comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el Himno Nacional? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el Himno Nacional como símbolo de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el respeto al Himno Nacional como compromiso civico y patriotico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la historia, autores y significado del Himno Nacional de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora videos entonando el Himno Nacional y escribe frases sobre valores cívicos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantar a la Patria: historia del Himno Nacional.',
      'Analizamos la historia y significado del Himno Nacional de Bolivia.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Himnos y canciones de fechas cívicas y de unidades educativas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1
      AND titulo='Himnos y canciones de fechas cívicas y de unidades educativas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',1,
      'Himnos y canciones de fechas cívicas y de unidades educativas',
      'Himnos y canciones de fechas cívicas (departamentales, municipales), himnos de unidades educativas, su importancia en la construcción de identidad nacional y memoria histórica, con ejemplos de Bolivia.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos el himno de nuestra unidad educativa o departamento y registramos quien lo compuso y que mensaje transmite, anotando en el cuaderno con detalles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los HIMNOS CÍVICOS: departamentales (La Paz, Oruro, Potosí, Cochabamba, Santa Cruz), identidad nacional, memoria histórica, para fortalecer el civismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos analizamos el himno de nuestro departamento, identificamos su mensaje patriotico y elaboramos un cuadro de valores, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre los himnos cívicos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos los himnos cívicos como expresión de pertenencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume los himnos cívicos como expresión de pertenencia y respeto comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la importancia de los himnos cívicos y escolares en la identidad nacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros de valores sobre himnos departamentales y de unidades educativas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantos que nos unen: himnos cívicos y escolares.',
      'Analizamos himnos y canciones de fechas cívicas y de nuestra unidad educativa.',
      'cultural',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Música y valores en la letra de canciones bolivianas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1
      AND titulo='Música y valores en la letra de canciones bolivianas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',1,
      'Música y valores en la letra de canciones bolivianas',
      'Análisis de letras de canciones bolivianas (Kala Marka, Ande Sur, Mercedes Sosa) y su relación con los valores sociocomunitarios (ama qhilla, ama llulla, ama suwa), la Madre Tierra y la Constitución (Art. 8).',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos una canción boliviana (Mamita de Kala Marka, Madre Tierra de Ande Sur) y analizamos que valores transmite, anotando nuestras reflexiones en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos MUSICA Y VALORES: letras (Kala Marka, Ande Sur, Sosa), valores (ama qhilla, ama llulla, ama suwa), Madre Tierra, Constitución Art. 8, para reflexionar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elegimos una canción de nuestra región, analizamos su letra y elaboramos un cuadro de los valores que transmite, socializando en clase con participación reflexiva. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre música y valores? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la música como portadora de valores comunitarios. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la música como portadora de valores comunitarios y sociocomunitarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la relación entre letras de canciones bolivianas y valores sociocomunitarios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros de valores sobre letras de canciones de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que la música nos enseña: valores en las canciones.',
      'Analizamos letras de canciones bolivianas y los valores que transmiten.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Teoría musical: el pentagrama y su origen
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=2
      AND titulo='Teoría musical: el pentagrama y su origen';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',2,
      'Teoría musical: el pentagrama y su origen',
      'El pentagrama como sistema de notación musical, su origen (tetragrama, Guido d Arezzo, neumas), lineas adicionales para notas fuera del pentagrama, y la importancia de la escritura musical.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Dibujamos un pentagrama con lineas adicionales y ubicamos notas fuera del pentagrama (Do grave, Si agudo), anotando en el cuaderno con ejemplos practicos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el PENTAGRAMA: origen (tetragrama, Guido d Arezzo, neumas), 5 lineas, 4 espacios, lineas adicionales, escritura musical, para preservar y transmitir música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En parejas trazamos un pentagrama con clave, notas y lineas adicionales en una hoja y lo socializamos en clase con participación ordenada y atención a los detalles. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el pentagrama y su origen? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la escritura musical como herramienta de preservación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la escritura musical como herramienta de preservación y transmisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el origen del pentagrama, las lineas adicionales y la escritura musical.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Dibuja pentagramas con clave, notas y lineas adicionales con precisión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De los neumas al pentagrama: escribir música.',
      'Analizamos el origen del pentagrama y su importancia en la escritura musical.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El metrónomo y el pulso musical
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=2
      AND titulo='El metrónomo y el pulso musical';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',2,
      'El metrónomo y el pulso musical',
      'El metrónomo como herramienta para marcar el tiempo (mecanico, digital, software, con dedos), el pulso como unidad de tiempo, y la importancia de medir la velocidad en la interpretación musical.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Usamos una aplicación de metrónomo en el celular o chasquidos de dedos para marcar el pulso de una canción conocida (Llorando se fue), anotando la velocidad en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el METRÓNOMO Y PULSO: metrónomo (mecanico, digital, software, dedos), pulso (unidad de tiempo), velocidad (andante, allegro, presto), para interpretar con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos interpretamos una canción a capela marcando el tiempo con chasquidos en diferentes velocidades, y lo socializamos en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el metrónomo y el pulso? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el pulso como base del ritmo musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el pulso musical como base del ritmo y la interpretación coordinada.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el metrónomo, el pulso y la importancia de medir la velocidad musical.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Usa metrónomos digitales o chasquidos para marcar el pulso de canciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Marcar el tiempo: el metrónomo y el pulso.',
      'Aprendemos a usar el metrónomo y marcar el pulso musical con los dedos.',
      'investigativa',6,'tecnológicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Compás simple y figuras musicales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=2
      AND titulo='Compás simple y figuras musicales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',2,
      'Compás simple y figuras musicales',
      'Compás simple (2/4, 3/4, 4/4) como unidad de medida musical, figuras rítmicas (redonda, blanca, negra, corchea) y sus valores, con aplicación en la música boliviana.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Identificamos el compás de una canción de nuestra región (huayño 2/4, cueca 3/4) y registramos que figuras rítmicas podemos percibir, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el COMPAS SIMPLE: 2/4, 3/4, 4/4, figuras (redonda=4, blanca=2, negra=1, corchea=1/2), subdivisión binaria, para leer e interpretar música con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos realizamos pentagramas con compases simples de 2/4, 3/4 y 4/4 con figuras rítmicas y identificamos canciones de nuestro contexto, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre compases y figuras? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el compás como estructura organizadora de la música. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el compás como estructura organizadora del ritmo y la música.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los compases simples (2/4, 3/4, 4/4) y las figuras rítmicas con sus valores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Realiza pentagramas con compases simples y figuras rítmicas de canciones locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir la música: compases y figuras rítmicas.',
      'Analizamos los compases simples y las figuras rítmicas con sus valores.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Lectura rítmica a dos voces: mano izquierda y derecha
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=2
      AND titulo='Lectura rítmica a dos voces: mano izquierda y derecha';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',2,
      'Lectura rítmica a dos voces: mano izquierda y derecha',
      'Lectura rítmica con patrones de corcheas y semicorcheas, lectura a dos voces (mano izquierda, mano derecha), coordinación entre manos y desarrollo de habilidades interpretativas.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Practicamos patrones rítmicos con corcheas con la mano derecha y luego con la izquierda, anotando en el cuaderno como nos coordinamos entre ambas manos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la LECTURA RÍTMICA: patrones (corcheas, semicorcheas), dos voces (mano izquierda, mano derecha), coordinación, para leer música con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos practicamos patrones rítmicos a dos voces con las manos aplicando música nacional (morenada, tinku, saya) y lo socializamos en clase con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre la lectura rítmica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la coordinación como habilidad musical fundamental. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora la coordinación entre manos como habilidad musical fundamental.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la lectura rítmica a dos voces y la coordinación entre manos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica patrones rítmicos a dos voces con manos izquierda y derecha.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Manos que leen: lectura rítmica a dos voces.',
      'Practicamos la lectura rítmica a dos voces con manos izquierda y derecha.',
      'productiva',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Solfeo entonado: notas Do y Re
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=2
      AND titulo='Solfeo entonado: notas Do y Re';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',2,
      'Solfeo entonado: notas Do y Re',
      'Solfeo entonado como técnica para cantar melodías con precisión y afinación, memorización de la altura de las notas, y practica con las notas Do y Re en el pentagrama con intervalos de segundas.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Vocalizamos las notas Do y Re con la ayuda de un instrumento (guitarra, teclado) y registramos como sentimos la diferencia de altura entre ambas, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el SOLFEO ENTONADO: lectura y entonación, notas Do y Re, intervalos de segundas, memorización de altura, afinación, para cantar con precisión y confianza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En parejas identificamos las notas Do y Re en un instrumento y vocalizamos junto a sus sonidos, socializando la practica en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el solfeo entonado? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el solfeo como base del canto y la lectura musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el solfeo como base del canto y la lectura musical precisa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el solfeo entonado y la practica con notas Do y Re.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Vocaliza notas Do y Re con ayuda de instrumentos y practica intervalos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantar leyendo: solfeo entonado con Do y Re.',
      'Practicamos el solfeo entonado con las notas Do y Re en el pentagrama.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Análisis de patrones rítmicos en música nacional boliviana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=2
      AND titulo='Análisis de patrones rítmicos en música nacional boliviana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',2,
      'Análisis de patrones rítmicos en música nacional boliviana',
      'Análisis de patrones rítmicos en generos musicales bolivianos (morenada, tinku, saya, taquirari), con sus celulas rítmicas caracteristicas, y su relación con la identidad cultural.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos un tema de morenada o tinku e identificamos su patron rítmico, anotando en el cuaderno como se combinan corcheas y semicorcheas en el ritmo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los PATRONES RÍTMICOS: morenada, tinku, saya, taquirari, celulas rítmicas, corcheas, semicorcheas, identidad cultural, para comprender y valorar nuestra música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos analizamos patrones rítmicos en música nacional y elaboramos un cuadro de celulas rítmicas por género, socializando en clase con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre los patrones rítmicos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos los ritmos nacionales como expresión identitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los ritmos nacionales bolivianos como expresión identitaria propia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los patrones rítmicos de la morenada, tinku, saya y taquirari.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora cuadros de celulas rítmicas por género musical boliviano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ritmos que nos identifican: patrones de la música nacional.',
      'Analizamos los patrones rítmicos de generos musicales bolivianos.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Ensamble musical: Cuando florezca el chuño en quena
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=2
      AND titulo='Ensamble musical: Cuando florezca el chuño en quena';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',2,
      'Ensamble musical: Cuando florezca el chuño en quena',
      'Ensamble musical de la canción «Cuando florezca el chuño» de Kalamarka con quena, analizando las notas en el pentagrama, celulas rítmicas y la interpretación con instrumentos melódicos y percusión.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos «Cuando florezca el chuño» de Kalamarka e identificamos las notas que se tocan en la quena, anotando en el cuaderno nuestras observaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el ENSAMBLE MUSICAL: notas en pentagrama, celulas rítmicas, instrumentos melódicos (quena), percusión, Kalamarka, para interpretar en conjunto con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos coordinamos la interpretación de «Cuando florezca el chuño» con quena y percusión, socializando el ensamble en clase con participación creativa y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el ensamble musical? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el ensamble como practica de cooperación musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el ensamble musical como practica de cooperación y trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el ensamble musical con quena, notas y celulas rítmicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Interpreta en ensamble «Cuando florezca el chuño» con quena y percusión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tocar juntos: ensamble con quena de Kalamarka.',
      'Practicamos el ensamble de «Cuando florezca el chuño» con quena.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Música y Madre Tierra: canciones sobre la naturaleza
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=2
      AND titulo='Música y Madre Tierra: canciones sobre la naturaleza';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',2,
      'Música y Madre Tierra: canciones sobre la naturaleza',
      'Análisis de canciones bolivianas sobre la Madre Tierra y la naturaleza (Madre Tierra de Ande Sur, El jaguar de Kalamarka), su mensaje ecológico y relación con la protección del medio ambiente.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos una canción sobre la Madre Tierra (Ande Sur, Kalamarka) e identificamos que mensaje ecológico transmite, anotando en el cuaderno con frases de la letra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos MUSICA Y NATURALEZA: canciones (Madre Tierra, Ande Sur; El jaguar, Kalamarka), mensaje ecológico, Pachamama, protección ambiental, para reflexionar sobre el planeta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos una lista de 10 temas musicales de nuestra región que hablen de la naturaleza y analizamos una letra, socializando con participación reflexiva. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre música y naturaleza? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el cuidado de la Madre Tierra como compromiso musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el cuidado de la Madre Tierra como compromiso desde la música.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el mensaje ecológico de canciones bolivianas sobre la naturaleza.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora listas de temas musicales sobre naturaleza y analiza letras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantar a la Pachamama: música y naturaleza.',
      'Analizamos canciones sobre la Madre Tierra y su mensaje ecológico.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Aparato fonador y cuidado de la voz humana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=3
      AND titulo='Aparato fonador y cuidado de la voz humana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',3,
      'Aparato fonador y cuidado de la voz humana',
      'Aparato fonador como sistema que genera sonidos (laringe, cuerdas vocales, pulmones), cambios vocales en la adolescencia, y cuidados de la voz (hidratación, evitar gritos, vocalización).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Interpretamos una canción imitando la voz de un artista y luego con nuestra propia voz, anotando que diferencias notamos en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el APARATO FONADOR: laringe, cuerdas vocales, pulmones, cambios en adolescencia, cuidados (hidratación, no gritar, vocalización), para proteger nuestra voz. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En parejas practicamos recomendaciones de cuidado de la voz y vocalizamos ejercicios del pentagrama con las vocales (a, e, i, o, u), socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el aparato fonador? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el cuidado de la voz como habito diario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el cuidado de la voz como habito diario y responsabilidad personal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el aparato fonador, los cambios vocales en la adolescencia y los cuidados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Practica ejercicios de vocalización y cuidado de la voz con las cinco vocales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestra voz: el instrumento que llevamos dentro.',
      'Analizamos el aparato fonador y aprendemos a cuidar nuestra voz.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Instrumentos idiofonicos: clasificación y construcción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=3
      AND titulo='Instrumentos idiofonicos: clasificación y construcción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',3,
      'Instrumentos idiofonicos: clasificación y construcción',
      'Instrumentos idiofonicos como aquellos que producen sonido por vibración de su propio cuerpo, tipos (percutidos, frotados, tocados entre si, raspados, sacudidos) y construcción de idiofonos caseros.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Golpeamos objetos de nuestra casa (vasos, botellas, madera) e identificamos cuales pueden ser idiofonos, anotando en el cuaderno con ejemplos del sonido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los IDIOFONOS: percutidos (xilofono, campana), frotados (vasos), tocados entre si (platillos, claves), raspados (güiro), sacudidos (maracas), para crear música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos construimos un instrumento idiofonico con material reciclable (vasos musicales, botellas, claves de madera) e interpretamos una canción, socializando con creatividad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre los idiofonos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos los idiofonos como instrumentos accesibles y creativos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora los idiofonos como instrumentos accesibles y expresión de creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende los tipos de instrumentos idiofonicos y su clasificación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Construye instrumentos idiofonicos con material reciclable e interpreta canciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sonar sin cuerdas ni membranas: los idiofonos.',
      'Analizamos los instrumentos idiofonicos y construimos uno propio.',
      'creativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Técnicas de relajación, respiración y emisión vocal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=3
      AND titulo='Técnicas de relajación, respiración y emisión vocal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',3,
      'Técnicas de relajación, respiración y emisión vocal',
      'Técnicas de relajación (giros de cabeza, estiramientos), respiración (diafragmatica, inhalación y exhalación) y emisión de la voz (integración de respiración, articulación y organos vocales) para cantar.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos ejercicios de relajación (giros de cabeza, estiramientos) y respiración diafragmatica, anotando en el cuaderno como nos sentimos despues de la practica. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos las TECNICAS VOCALES: relajación (cuello, hombros, mandibula), respiración (diafragmatica, inhalación), emisión (articulación), para cantar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos aplicamos ejercicios de relajación, respiración y emisión vocal con notas Do y Re, emitiendo silabas (ma, me, mi, mo, mu), socializando con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre las técnicas vocales? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el calentamiento vocal como practica antes de cantar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume el calentamiento vocal como practica necesaria antes de cantar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende las técnicas de relajación, respiración y emisión vocal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Aplica ejercicios de relajación, respiración y emisión vocal con notas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preparar la voz: relajación, respiración y emisión.',
      'Practicamos técnicas de relajación, respiración y emisión vocal para cantar.',
      'productiva',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Coro en unísono: formación y calentamiento vocal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=3
      AND titulo='Coro en unísono: formación y calentamiento vocal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',3,
      'Coro en unísono: formación y calentamiento vocal',
      'Coro en unísono como grupo que canta la misma melodía en el mismo tono, formación de un coro escolar, calentamiento vocal previo, y beneficios del canto coral (reducción de estres, sentido de comunidad).',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Realizamos ejercicios de calentamiento vocal en grupo y luego cantamos juntos una canción sencilla al unísono, anotando como nos sentimos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el CORO EN UNISONO: grupo canta misma melodía, calentamiento vocal, formación escolar, beneficios (estres, comunidad, pertenencia), para cantar en grupo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos nos organizamos con el profesor para formar el coro del colegio e interpretamos una partitura coral al unísono, socializando con participación comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el coro al unísono? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el canto coral como experiencia comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el canto coral como experiencia comunitaria y de pertenencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el coro en unísono, su formación y los beneficios del canto grupal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Forma un coro escolar e interpreta partituras corales al unísono.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cantar juntos: formación de un coro al unísono.',
      'Formamos un coro al unísono y practicamos el canto coral en grupo.',
      'ludica',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Repertorio de canciones folclóricas bolivianas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=3
      AND titulo='Repertorio de canciones folclóricas bolivianas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',3,
      'Repertorio de canciones folclóricas bolivianas',
      'Repertorio de canciones folclóricas de Bolivia (Viva mi Patria Bolivia, Cunumicita, Mi socio, El arbol de mi destino, Cecilia), su selección por género y región, y su importancia como expresión identitaria.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Escuchamos tres canciones del repertorio folclórico boliviano (Viva mi Patria Bolivia, Cunumicita, Mi socio) y elegimos una para practicar, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el REPERTORIO FOLCLORICO: Viva mi Patria Bolivia, Cunumicita, Mi socio, El arbol de mi destino, Cecilia, selección por género y región, para valorar nuestra música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos organizamos nuestro repertorio musical con canciones nacionales y de nuestra región, ensayamos y lo presentamos en clase con participación creativa y entusiasta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el repertorio folclórico? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el repertorio folclórico como patrimonio musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora el repertorio folclórico boliviano como patrimonio musical de la nación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica canciones del repertorio folclórico boliviano y su selección por género.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Organiza repertorios musicales con canciones nacionales y regionales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestras canciones: repertorio folclórico de Bolivia.',
      'Seleccionamos e interpretamos canciones folclóricas de nuestro repertorio.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Banda rítmica con instrumentos idiofonicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=3
      AND titulo='Banda rítmica con instrumentos idiofonicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',3,
      'Banda rítmica con instrumentos idiofonicos',
      'Banda rítmica como conjunto instrumental de percusión con idiofonos, formación de una banda rítmica escolar, ensamble de cuatro lineas rítmicas con idiofonos construidos, y repertorio de canciones.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Construimos un idiofono (matraca, triángulo, claves) con material reciclado y practicamos una linea rítmica, anotando en el cuaderno como suena nuestro instrumento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos la BANDA RÍTMICA: conjunto de percusión, idiofonos (matraca, triángulo, claves), cuatro lineas rítmicas, ensamble, repertorio, para crear música en grupo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos formamos una banda rítmica con idiofonos construidos, ensayamos las cuatro lineas rítmicas juntas y lo socializamos en clase con participación comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre la banda rítmica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la banda rítmica como experiencia de cooperación musical. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la banda rítmica como experiencia de cooperación y trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende la banda rítmica, los idiofonos y el ensamble de lineas rítmicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Construye idiofonos y forma bandas rítmicas con cuatro lineas rítmicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tocar y percutir: formamos nuestra banda rítmica.',
      'Formamos una banda rítmica con instrumentos idiofonicos y ensamblamos.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Plan de actividad musical: componer una canción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=3
      AND titulo='Plan de actividad musical: componer una canción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',3,
      'Plan de actividad musical: componer una canción',
      'Plan de actividad musical para componer una canción en grupo: titulo, objetivo, actividades (composición de letra, melodía, ensamble), tiempo, recursos (humanos, materiales, economicos) y evaluación.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Elegimos un titulo para nuestra canción (ej: Mi querida Bolivia) y definimos un objetivo, anotando en el cuaderno que queremos expresar con nuestra composición. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos el PLAN MUSICAL: titulo, objetivo, actividades (letra, melodía, ensamble, ensayo), tiempo, recursos (humanos, materiales), evaluación, para componer en grupo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos un plan de actividad musical para componer una canción con letra, melodía y ensamble, y lo presentamos en clase con participación creativa y comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre el plan musical? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la composición musical como expresión de creatividad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Asume la composición musical como expresión de creatividad y trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Comprende el plan de actividad musical con sus componentes y fases.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora planes de actividad musical para componer canciones en grupo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Crear nuestra canción: plan de composición musical.',
      'Elaboramos un plan para componer una canción en grupo con objetivos y recursos.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Grandes voces e intérpretes de la música boliviana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=3
      AND titulo='Grandes voces e intérpretes de la música boliviana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Musical','1°',3,
      'Grandes voces e intérpretes de la música boliviana',
      'Grandes voces e intérpretes de la música boliviana (Esther Marisol, Zulma Yugar, Kjarkas, Savia Andina, Kalamarka), su trayectoria, aportes al folclore nacional y su proyección internacional.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Práctica','Investigamos un interprete o grupo musical de Bolivia (Kjarkas, Zulma Yugar, Kalamarka) y registramos su trayectoria y aportes, anotando en el cuaderno con detalles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Teoría','Sistematizamos los INTERPRETES BOLIVIANOS: Esther Marisol, Zulma Yugar, Kjarkas, Savia Andina, Kalamarka, trayectoria, aportes, folclore nacional, proyección, para valorar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Producción','En grupos elaboramos la biografía de dos intérpretes de nuestra región y uno nacional, destacando su aporte a la música boliviana, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Musical','Valoración','¿Que aprendi sobre los intérpretes bolivianos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos a nuestros intérpretes como orgullo nacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SER','Valora a los intérpretes bolivianos como orgullo nacional y cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','SABER','Identifica grandes intérpretes de la música boliviana y sus aportes al folclore.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Musical','HACER','Elabora biografías de intérpretes musicales de Bolivia con su trayectoria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voces que enorgullecen: grandes intérpretes de Bolivia.',
      'Investigamos las grandes voces e intérpretes de la música boliviana.',
      'cultural',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

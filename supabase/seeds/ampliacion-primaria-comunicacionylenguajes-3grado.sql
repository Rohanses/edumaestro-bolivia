-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Comunicación y Lenguajes · 3° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La comunicación verbal y no verbal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='La comunicación verbal y no verbal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'La comunicación verbal y no verbal',
      'La comunicación: sus elementos y formas. La comunicación verbal (palabras) y no verbal (gestos, señales, imágenes) en la vida cotidiana.',
      3, 4, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Jugamos a comunicar sin hablar: un mensaje solo con gestos, otro con un dibujo, otro con señales. ¿Cuándo usamos palabras y cuándo el cuerpo o las imágenes? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos la COMUNICACIÓN VERBAL (con palabras habladas o escritas) y la NO VERBAL (gestos, señales, imágenes, sonidos), y los elementos que participan: emisor, mensaje y receptor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','En equipos representamos un mismo mensaje de tres formas (verbal, con gestos, con imagen) y explicamos cuál se entendió mejor. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la comunicación verbal y no verbal? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora las distintas formas de comunicarse con respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Distingue la comunicación verbal de la no verbal y sus elementos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Comunica mensajes usando recursos verbales y no verbales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hablamos con palabras y con el cuerpo.',
      'La comunicación verbal y no verbal en la vida diaria.',
      'ludica',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La exposición oral
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='La exposición oral';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',1,
      'La exposición oral',
      'La exposición como texto oral: sus características, la expresividad de la voz y el lenguaje corporal para presentar un tema ante los demás.',
      4, 4, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Observamos cómo alguien explica algo bien: mira al público, habla claro, se mueve. Preparamos en parejas una exposición corta sobre algo que nos gusta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos la EXPOSICIÓN ORAL: sus características (presentar un tema con orden), la EXPRESIVIDAD de la VOZ (volumen, claridad) y el LENGUAJE CORPORAL (postura, mirada, gestos). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante prepara y presenta una exposición breve (un animal, un lugar, un juego) ante el curso, cuidando voz y postura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la exposición oral? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Se expresa ante los demás con seguridad y respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende las características de una buena exposición oral.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Expone un tema usando voz clara y lenguaje corporal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuento mi tema a todos.',
      'La exposición oral con voz clara y lenguaje corporal para presentar un tema.',
      'integrada',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El caligrama: poesía con forma
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='El caligrama: poesía con forma';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'El caligrama: poesía con forma',
      'El caligrama como texto literario: poesía que dibuja con las palabras. La prosa y la rima, y la creatividad en la escritura poética.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Observamos poemas escritos con forma de sol, de árbol o de corazón. ¿Cómo las palabras dibujan la figura? Elegimos un objeto para nuestro propio caligrama. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos el CALIGRAMA (poema cuyas palabras forman el dibujo de lo que nombran), y la diferencia entre PROSA (texto corrido) y RIMA (sonidos que se repiten al final del verso). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante crea su caligrama de un elemento de la naturaleza o su comunidad, cuidando la forma y alguna rima, y lo expone. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el caligrama? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Disfruta la creatividad de la escritura poética.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el caligrama y distingue prosa de rima.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Crea un caligrama combinando palabra y forma.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Poemas que se dibujan.',
      'El caligrama: escribir un poema con la forma de lo que nombra.',
      'creativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los pronombres personales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='Los pronombres personales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',2,
      'Los pronombres personales',
      'Los pronombres personales (yo, tú, él, ella, nosotros, ustedes, ellos) como palabras que reemplazan al sustantivo. Su uso para no repetir en los textos.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos un texto donde se repite mucho un nombre: "Ana come, Ana juega, Ana canta". ¿Cómo mejorarlo? Descubrimos que podemos decir "ella" en lugar de repetir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos los PRONOMBRES PERSONALES (YO, TÚ, ÉL, ELLA, NOSOTROS, USTEDES, ELLOS/ELLAS) que REEMPLAZAN al sustantivo para no repetirlo y hacer los textos más ágiles. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante mejora un texto repetitivo reemplazando nombres por pronombres, y escribe uno propio usándolos bien. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los pronombres personales? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Cuida la claridad y elegancia de sus textos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce los pronombres personales y su función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Usa pronombres para evitar repeticiones al escribir.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que reemplazan nombres.',
      'Los pronombres personales para no repetir el nombre en los textos.',
      'investigativa',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El mito y la comprensión lectora
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El mito y la comprensión lectora';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'El mito y la comprensión lectora',
      'El mito: características y estructura. Comprensión lectora de mitos de los pueblos de Bolivia que explican el origen del mundo y la naturaleza.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos un mito boliviano (el origen del lago Titicaca, del maíz, de las estrellas). Conversamos: ¿qué quiere explicar?, ¿en qué se parece y diferencia de una leyenda? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos el MITO (relato sagrado que explica el ORIGEN del mundo, la naturaleza o el ser humano, con dioses y seres) y su estructura, comprendiendo su sentido en la cultura de los pueblos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante lee un mito, responde preguntas de comprensión y lo recrea con un dibujo y su enseñanza para el mural. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el mito? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora los mitos como sabiduría de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende las características del mito y su función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Lee comprensivamente mitos y explica su sentido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cómo explicaban el mundo.',
      'El mito de los pueblos de Bolivia y su comprensión lectora.',
      'cultural',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La carta y sus partes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='La carta y sus partes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','3°',3,
      'La carta y sus partes',
      'La carta: lectura y escritura. Sus partes (fecha, saludo, cuerpo, despedida y firma) y su uso para comunicarse con personas cercanas o lejanas.',
      4, 4, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos una carta real y buscamos sus partes: ¿dónde dice la fecha?, ¿cómo saluda?, ¿cómo se despide? Pensamos a quién nos gustaría escribirle. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos la CARTA con sus PARTES: la FECHA, el SALUDO, el CUERPO (el mensaje), la DESPEDIDA y la FIRMA, y su uso para comunicarnos con personas cercanas o lejanas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante escribe una carta real a un familiar, un compañero o una autoridad, con todas sus partes, y la comparte o la envía. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la carta? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora la carta como forma de expresar afecto y respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce las partes de la carta y su función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Escribe cartas completas para destinatarios reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Escribo para alguien especial.',
      'La carta y sus partes para comunicarnos con quien queremos.',
      'productiva',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

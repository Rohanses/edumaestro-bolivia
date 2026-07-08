-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Comunicación y Lenguajes · 1° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Las letras r y rr: sonidos fuerte y suave
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='Las letras r y rr: sonidos fuerte y suave';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','1°',1,
      'Las letras r y rr: sonidos fuerte y suave',
      'Lectura y escritura de palabras con las letras r y el dígrafo rr. El sonido fuerte (rr) y el sonido suave (r) en palabras y textos cortos del entorno.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Jugamos a rugir como el motor (rrrr) y a nombrar cosas con r: rana, ratón, perro, carro. Escuchamos: ¿en cuáles suena fuerte y en cuáles suave? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos las letras R y RR: el sonido FUERTE (al inicio como rana, o doble como perro) y el SUAVE (entre vocales como pera), leyendo y escribiendo palabras y textos cortos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada niña y niño escribe y dibuja cinco palabras con r suave y cinco con rr fuerte, y forma una oración con sentido. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las letras r y rr? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Disfruta el juego con los sonidos de su lengua.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Distingue el sonido fuerte y suave de la r y rr.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Lee y escribe palabras con r y rr correctamente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El ratón y el carro.',
      'Los sonidos fuerte y suave de la r y rr en palabras del entorno.',
      'ludica',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los artículos: el, la, los, las, un, una
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='Los artículos: el, la, los, las, un, una';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','1°',1,
      'Los artículos: el, la, los, las, un, una',
      'El uso de los artículos determinantes (el, la, los, las) y no determinantes (un, una, unos, unas) y la letra y como elemento de enlace en oraciones sencillas.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Jugamos a poner la palabrita correcta: ¿el sol o la sol?, ¿un gato o una gato? Unimos dibujos con la letra y: el sol y la luna. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos los ARTÍCULOS: los determinantes (EL, LA, LOS, LAS, para lo conocido) y los no determinantes (UN, UNA, UNOS, UNAS, para lo nuevo), y la letra Y que ENLAZA palabras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante escribe cinco oraciones con dibujos usando artículos correctos y la y para unir, y las lee al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los artículos? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Muestra cuidado al construir sus primeras oraciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce los artículos y su concordancia con la palabra.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Usa correctamente los artículos y el enlace y al escribir.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las palabritas que acompañan.',
      'Los artículos el, la, los, las, un, una y la y que une palabras.',
      'ludica',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las letras c, q y la combinación ce-ci
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='Las letras c, q y la combinación ce-ci';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','1°',2,
      'Las letras c, q y la combinación ce-ci',
      'Lectura y escritura de palabras y textos cortos con las letras c y q. La combinación ce-ci y el sonido de la c ante distintas vocales.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Descubrimos que la c suena distinta: casa suena fuerte, cena suena suave. Buscamos palabras con que-qui (queso, quinua) y con ce-ci (cielo, cinco). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos las letras C y Q: la C suena fuerte con a-o-u (casa) y suave con e-i (CE-CI: cena, cielo), y la Q siempre va con u (que, qui: queso, quinua). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante clasifica y escribe palabras del entorno según su sonido (ca-co-cu, ce-ci, que-qui) con sus dibujos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las letras c, q y ce-ci? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Persevera al aprender las reglas de su escritura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende los sonidos de la c y el uso de la q.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Lee y escribe palabras con c, q y la combinación ce-ci.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La c que suena de dos maneras.',
      'Las letras c, q y la combinación ce-ci en palabras y textos cortos.',
      'ludica',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las letras g, j y los casos gue-gui, ge-gi
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='Las letras g, j y los casos gue-gui, ge-gi';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','1°',2,
      'Las letras g, j y los casos gue-gui, ge-gi',
      'Lectura y escritura de palabras con las letras j y g. Los casos gue-gui (con u muda) y ge-gi, y el sonido de la g ante distintas vocales.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Comparamos gato (fuerte) con gente (suave) y descubrimos el truco: para que suene fuerte con e-i ponemos una u que no se pronuncia (guerra, guitarra). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos las letras G y J: la G suena fuerte con a-o-u (gato) y con GUE-GUI (guerra, con u muda), suena suave en GE-GI (gente), y la J suena fuerte con todas (jarro, jugo). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante escribe palabras clasificadas (ga-go-gu, gue-gui, ge-gi, ja-je-ji) con dibujos y una oración con cada grupo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las letras g, j y sus casos? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Muestra atención y cuidado en la escritura correcta.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende los sonidos de la g y los casos gue-gui, ge-gi.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Lee y escribe palabras con g, j y sus combinaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La g y su amiga la u muda.',
      'Las letras g, j y los casos gue-gui, ge-gi en palabras del entorno.',
      'ludica',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los grupos consonánticos: bl, br, pl, pr
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='Los grupos consonánticos: bl, br, pl, pr';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','1°',3,
      'Los grupos consonánticos: bl, br, pl, pr',
      'Lectura y escritura de palabras con las combinaciones bl, br, pl y pr. Los grupos consonánticos en palabras y textos cortos del entorno.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Jugamos a leer palabras donde dos consonantes van juntas sin vocal en medio: blanco, brazo, plato, primo. Las decimos despacio y las aplaudimos por sílabas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos los GRUPOS CONSONÁNTICOS BL (blanco), BR (brazo), PL (plato) y PR (primo): dos consonantes que suenan juntas en la misma sílaba, leyéndolas y escribiéndolas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante elabora un tarjetero con palabras de cada grupo y sus dibujos, y escribe un texto corto usando al menos cuatro. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los grupos bl, br, pl, pr? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Disfruta el logro de leer palabras más difíciles.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce los grupos consonánticos bl, br, pl, pr.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Lee y escribe palabras con estos grupos consonánticos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos consonantes juntas.',
      'Las combinaciones bl, br, pl y pr en palabras del entorno.',
      'ludica',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los grupos con l y r: cl, cr, gl, gr
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='Los grupos con l y r: cl, cr, gl, gr';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','1°',3,
      'Los grupos con l y r: cl, cr, gl, gr',
      'Lectura y escritura de palabras con las combinaciones cl, cr, gl y gr, y los casos tl, tr, dr y güe-güi. Los grupos consonánticos en textos cortos.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Seguimos leyendo palabras con consonantes juntas: clase, cruz, globo, grande, tren, drama. Formamos palabras nuevas con estas combinaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos los grupos CL (clase), CR (cruz), GL (globo), GR (grande), y los casos TR (tren), DR (drama) y GÜE-GÜI (con diéresis: pingüino), leyéndolos en textos cortos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante escribe y dibuja una lista de palabras con estos grupos y crea una oración divertida que use varias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los grupos cl, cr, gl, gr? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora su avance en la lectura y escritura al cerrar el año.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce los grupos consonánticos cl, cr, gl, gr y otros.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Lee y escribe palabras con los distintos grupos consonánticos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Más consonantes amigas.',
      'Las combinaciones cl, cr, gl, gr y otros grupos en palabras del entorno.',
      'ludica',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

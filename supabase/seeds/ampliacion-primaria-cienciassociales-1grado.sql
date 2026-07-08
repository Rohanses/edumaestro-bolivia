-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Sociales · 1° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los servicios básicos de mi comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Los servicios básicos de mi comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      'Los servicios básicos de mi comunidad',
      'Los servicios básicos en la comunidad o zona: agua, luz, gas, salud, educación y transporte. Su importancia para la vida y el cuidado que merecen.',
      3, 4, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Conversamos qué usamos cada día: el agua de la llave, la luz, la posta cuando nos enfermamos, la escuela. ¿De dónde llegan estos servicios y quiénes los cuidan? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos los SERVICIOS BÁSICOS de la comunidad (agua, luz, salud, educación, transporte), para qué sirve cada uno y por qué debemos CUIDARLOS y no desperdiciarlos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Cada niña y niño dibuja tres servicios de su comunidad, dice para qué sirven y una forma de cuidarlos, y armamos el mural de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los servicios básicos? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora los servicios de la comunidad y los cuida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce los servicios básicos y su importancia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Identifica los servicios de su comunidad y propone cuidarlos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que mi comunidad me da.',
      'Los servicios básicos de la comunidad y por qué debemos cuidarlos.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · ¿Cómo era antes el lugar donde vivo?
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='¿Cómo era antes el lugar donde vivo?';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      '¿Cómo era antes el lugar donde vivo?',
      'El espacio donde habita la familia y los cambios en el tiempo: ¿cómo era antes la comunidad o zona? Los relatos de los mayores sobre el pasado del lugar.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Preguntamos a nuestros abuelos o vecinos mayores: ¿cómo era antes este lugar?, ¿había estas casas, calles, escuela? Traemos una historia para compartir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos cómo el lugar donde vivimos CAMBIA con el TIEMPO: antes y ahora las casas, los caminos y la gente eran distintos, y los MAYORES guardan la memoria de esos cambios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Cada estudiante hace un dibujo de dos partes: cómo era antes y cómo es ahora su comunidad según lo que le contaron, y lo explica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los cambios de mi comunidad? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la memoria de los mayores sobre su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende que su comunidad cambia con el tiempo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Recoge y representa relatos del pasado de su lugar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi comunidad antes y ahora.',
      'Los cambios del lugar donde vivo, con los relatos de los abuelos.',
      'cultural',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La fundación de mi comunidad y sus tradiciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='La fundación de mi comunidad y sus tradiciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'La fundación de mi comunidad y sus tradiciones',
      'La creación o fundación de la comunidad o zona. Las costumbres y tradiciones culturales de la familia y la comunidad que dan identidad.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Averiguamos cómo empezó nuestra comunidad o barrio y qué fiestas y costumbres se celebran. Contamos cuál es nuestra tradición familiar favorita. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos la FUNDACIÓN de la comunidad (cómo y cuándo empezó) y sus COSTUMBRES y TRADICIONES (fiestas, comidas, música, saberes) que nos dan IDENTIDAD y nos unen. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos un cartel de las tradiciones de nuestra comunidad con dibujos, y cada uno cuenta una costumbre de su familia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la fundación y las tradiciones? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la identidad y las tradiciones de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce el origen y las tradiciones de su comunidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Investiga y comparte las tradiciones de su familia y comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De dónde viene mi comunidad.',
      'La fundación de la comunidad y las tradiciones que nos dan identidad.',
      'cultural',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La seguridad en la familia, la escuela y la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='La seguridad en la familia, la escuela y la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'La seguridad en la familia, la escuela y la comunidad',
      'La seguridad en la familia, la escuela y la comunidad. El derecho de las niñas y los niños a la identidad y a expresar sus ideas y sentimientos.',
      4, 4, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Conversamos qué nos hace sentir seguros y qué nos da miedo en casa, la escuela o la calle. ¿A quién le contamos cuando algo nos incomoda? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos la SEGURIDAD en la familia, la escuela y la comunidad, y los DERECHOS de las niñas y niños a la IDENTIDAD (nombre, ser quienes son) y a EXPRESAR sus ideas y sentimientos, y a ser escuchados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','En equipos elaboramos un mural de nuestros lugares y personas seguras, y cada uno dibuja algo que quiere expresar y ser escuchado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la seguridad y mis derechos? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Asume su derecho a la seguridad y a expresarse con respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce sus derechos a la identidad y a la expresión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Identifica sus espacios seguros y personas de confianza.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Me cuido y me hago escuchar.',
      'La seguridad en mis espacios y mi derecho a expresarme y ser escuchado.',
      'integrada',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los medios de transporte
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Los medios de transporte';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'Los medios de transporte',
      'Los medios de transporte de la comunidad: terrestre, aéreo, ferroviario y fluvial. Su utilidad para las personas y los productos, y la seguridad al usarlos.',
      3, 4, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Hacemos una lista de cómo viaja la gente y los productos en nuestra región: micro, camión, avión, tren, bote. ¿Cuál usamos más y por qué? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos los MEDIOS DE TRANSPORTE: TERRESTRE (autos, micros, tren), AÉREO (avión), FERROVIARIO (tren) y FLUVIAL (botes por el río), para qué sirven y cómo usarlos con SEGURIDAD. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Cada estudiante clasifica en una tabla ilustrada los medios de transporte de su región según por dónde se mueven, con un uso de cada uno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los medios de transporte? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora los medios que conectan a su comunidad y los usa con cuidado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Clasifica los medios de transporte según el medio por donde van.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Identifica y organiza los transportes de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'¿Cómo nos movemos?',
      'Los medios de transporte terrestre, aéreo, ferroviario y fluvial de la comunidad.',
      'investigativa',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los símbolos de mi municipio y departamento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Los símbolos de mi municipio y departamento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'Los símbolos de mi municipio y departamento',
      'Los símbolos del municipio y el departamento. Las expresiones simbólicas en tejidos, cerámica y vestimentas del entorno como parte de la identidad.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Observamos la bandera y el escudo de nuestro departamento, y los diseños de tejidos, cerámica o ropa de la región. ¿Qué figuras se repiten?, ¿qué representan? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Sistematizamos los SÍMBOLOS del MUNICIPIO y el DEPARTAMENTO (bandera, escudo) y las EXPRESIONES SIMBÓLICAS en tejidos, cerámica y vestimentas que guardan la IDENTIDAD y los saberes de nuestros pueblos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Cada estudiante dibuja el símbolo de su departamento y un diseño de tejido o cerámica de la región, explicando qué representa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los símbolos de mi tierra? ¿Cómo lo aprendí: investigando, dialogando o compartiendo? ¿Para qué me sirve para convivir en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora los símbolos e identidad de su municipio y departamento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce los símbolos de su región y de sus tejidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Representa e interpreta los símbolos de su identidad local.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los símbolos que me identifican.',
      'Los símbolos del municipio y departamento y los símbolos de los tejidos.',
      'cultural',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

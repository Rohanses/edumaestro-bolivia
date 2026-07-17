-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Química · 6° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Química, 6° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La química del carbono y la química orgánica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=1
      AND titulo='La química del carbono y la química orgánica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',1,
      'La química del carbono y la química orgánica',
      'Introduce la química del carbono como rama que estudia los compuestos orgánicos y la diferencia con los inorgánicos. Sirve para reconocer que casi toda la materia viva y muchos productos de uso diario contienen carbono.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de lo que nos rodea (el azúcar de la caña, el alcohol de la chicha, el plástico de las botellas, la sal de mesa) y nos preguntamos cuáles contienen carbono y cuáles no. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la QUÍMICA ORGÁNICA: la ciencia que estudia los compuestos del carbono, sus diferencias con los inorgánicos y las propiedades que hacen del carbono un elemento único para formar la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un cuadro clasificatorio que separa muestras cotidianas en orgánicas e inorgánicas, con una prueba sencilla de combustión segura, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre la química del carbono? ¿Cómo lo aprendí clasificando muestras? ¿Para qué me sirve en mi comunidad para entender los materiales? ¿Qué dificultades tuve al distinguir orgánico de inorgánico? Concluimos que el carbono sostiene la vida y muchos productos que usamos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la química del carbono como base de la vida y de la producción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Distingue los compuestos orgánicos de los inorgánicos y sus características.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un cuadro que clasifica muestras cotidianas en orgánicas e inorgánicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El carbono, base de la vida y la industria.',
      'Distinguimos los compuestos orgánicos de los inorgánicos.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las propiedades del átomo de carbono: tetravalencia y concatenación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=1
      AND titulo='Las propiedades del átomo de carbono: tetravalencia y concatenación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',1,
      'Las propiedades del átomo de carbono: tetravalencia y concatenación',
      'Analiza las propiedades del átomo de carbono, su tetravalencia y su capacidad de concatenación en cadenas y anillos. Sirve para comprender por qué existe un número casi infinito de compuestos orgánicos.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de estructuras cercanas (las cadenas de eslabones, los collares de mostacillas artesanales, los ladrillos que se unen) para imaginar cómo el carbono se enlaza consigo mismo formando largas cadenas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las PROPIEDADES DEL CARBONO: su tetravalencia, que le permite cuatro enlaces covalentes, y su concatenación, que forma cadenas abiertas, ramificadas y anillos, base de la enorme diversidad orgánica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos modelos moleculares con bolitas de plastilina y palillos que representan cadenas lineales, ramificadas y cíclicas del carbono, y los presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre la tetravalencia y la concatenación? ¿Cómo lo aprendí armando modelos? ¿Para qué me sirve en mi comunidad para entender los materiales? ¿Qué dificultades tuve al armar las cadenas? Concluimos que el carbono construye millones de moléculas gracias a sus cuatro enlaces. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la versatilidad del carbono como fuente de diversidad material.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la tetravalencia y la concatenación del átomo de carbono.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Construye modelos moleculares de cadenas lineales, ramificadas y cíclicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuatro enlaces que construyen millones de moléculas.',
      'Comprendemos la tetravalencia y la concatenación del carbono.',
      'integrada',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La hibridación del carbono: enlaces sigma y pi
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=1
      AND titulo='La hibridación del carbono: enlaces sigma y pi';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',1,
      'La hibridación del carbono: enlaces sigma y pi',
      'Estudia la hibridación del carbono en sus formas sp3, sp2 y sp y su relación con los enlaces simples, dobles y triples. Sirve para comprender la geometría de las moléculas orgánicas y su comportamiento.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de objetos de formas definidas (la carpa tetraédrica, el trípode, la mesa plana) y nos preguntamos por qué las moléculas del carbono adoptan ángulos y geometrías particulares. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la HIBRIDACIÓN: la sp3 con geometría tetraédrica de 109,5 grados y enlaces simples, la sp2 plana de 120 grados con enlaces dobles, y la sp lineal con enlaces triples, formando enlaces sigma y pi. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una maqueta o infografía que compara las tres hibridaciones con sus ángulos y ejemplos (metano, etileno, acetileno), y la exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre la hibridación del carbono? ¿Cómo lo aprendí con la maqueta? ¿Para qué me sirve en mi comunidad para entender la materia? ¿Qué dificultades tuve con los ángulos y orbitales? Concluimos que la forma de cada molécula nace del tipo de enlace del carbono. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el orden y la geometría que rigen las moléculas de la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la hibridación sp3, sp2 y sp y los enlaces sigma y pi.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una maqueta comparativa de las tres hibridaciones del carbono.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La forma de la molécula nace del enlace.',
      'Comprendemos la hibridación sp3, sp2 y sp del carbono.',
      'creativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los alótropos del carbono: diamante, grafito y otras formas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=1
      AND titulo='Los alótropos del carbono: diamante, grafito y otras formas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',1,
      'Los alótropos del carbono: diamante, grafito y otras formas',
      'Aborda las formas alotrópicas del carbono, como el diamante, el grafito y el carbono amorfo, con sus propiedades y usos. Sirve para valorar cómo un mismo elemento origina materiales muy distintos.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de materiales conocidos (la mina de grafito del lápiz, el carbón vegetal del brasero, la dureza del diamante en joyería) y nos preguntamos cómo un mismo elemento puede ser tan blando o tan duro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ALÓTROPOS DEL CARBONO: el diamante con su red tridimensional y máxima dureza, el grafito laminar y conductor, y el carbono amorfo, cada uno con propiedades físicas y usos distintos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una colección comentada con muestras reales o imágenes de los alótropos del carbono, indicando estructura, propiedades y aplicaciones, y la compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los alótropos del carbono? ¿Cómo lo aprendí con la colección? ¿Para qué me sirve en mi comunidad para reconocer materiales? ¿Qué dificultades tuve al relacionar estructura y propiedad? Concluimos que la disposición de los átomos define las propiedades de un material. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la diversidad de materiales que ofrece un mismo elemento natural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las propiedades del diamante, el grafito y el carbono amorfo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una colección comentada de los alótropos del carbono.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un elemento, muchos materiales diferentes.',
      'Exploramos el diamante, el grafito y el carbono amorfo.',
      'cultural',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los hidrocarburos y su importancia para Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=1
      AND titulo='Los hidrocarburos y su importancia para Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',1,
      'Los hidrocarburos y su importancia para Bolivia',
      'Presenta los hidrocarburos como compuestos de carbono e hidrógeno y su importancia energética e industrial. Sirve para valorar el gas natural y la petroquímica como recursos estratégicos del país.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la energía que usamos a diario (el gas natural de la cocina, la garrafa de GLP, la gasolina del transporte, los plásticos de la casa) y nos preguntamos de qué compuestos provienen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los HIDROCARBUROS: compuestos formados solo por carbono e hidrógeno, sus tipos alifáticos y aromáticos, y su papel como fuente de energía y materia prima de la industria petroquímica boliviana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un mapa conceptual de los hidrocarburos bolivianos, desde el gas natural y los campos de producción hasta los productos petroquímicos, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los hidrocarburos? ¿Cómo lo aprendí con el mapa conceptual? ¿Para qué me sirve en mi comunidad para valorar los recursos del país? ¿Qué dificultades tuve al ordenar la información? Concluimos que los hidrocarburos son un recurso estratégico para la energía y la producción nacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los hidrocarburos como recurso estratégico para el desarrollo del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la composición de los hidrocarburos y su importancia industrial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un mapa conceptual de los hidrocarburos y la petroquímica boliviana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Energía y materiales desde el carbono y el hidrógeno.',
      'Investigamos los hidrocarburos y la petroquímica boliviana.',
      'productiva',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los alcanos: hidrocarburos saturados y su nomenclatura IUPAC
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=1
      AND titulo='Los alcanos: hidrocarburos saturados y su nomenclatura IUPAC';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',1,
      'Los alcanos: hidrocarburos saturados y su nomenclatura IUPAC',
      'Estudia los alcanos como hidrocarburos saturados de enlaces simples y las reglas de nomenclatura IUPAC. Sirve para nombrar y representar compuestos orgánicos con lenguaje científico universal.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de los combustibles y gases que usamos (el metano de la cocina, el propano y el butano de la garrafa, la parafina de las velas) y observamos que son cadenas de carbono con enlaces simples. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ALCANOS: hidrocarburos saturados de enlaces simples llamados parafinas, y las reglas IUPAC para elegir la cadena principal, numerar y nombrar las ramificaciones con prefijos y localizadores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una guía práctica con ejercicios resueltos de nomenclatura de alcanos ramificados, y la usamos en un concurso de nombrar estructuras con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los alcanos y su nomenclatura? ¿Cómo lo aprendí con la guía de ejercicios? ¿Para qué me sirve en mi comunidad para leer etiquetas y productos? ¿Qué dificultades tuve al numerar las cadenas? Concluimos que la nomenclatura IUPAC permite nombrar los compuestos del carbono con precisión universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el lenguaje científico como medio de comunicación universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Aplica las reglas IUPAC para nombrar alcanos y sus ramificaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una guía de ejercicios resueltos de nomenclatura de alcanos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nombrar las cadenas del carbono con reglas claras.',
      'Aplicamos la nomenclatura IUPAC de los alcanos.',
      'integrada',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La isomería en los compuestos del carbono
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=1
      AND titulo='La isomería en los compuestos del carbono';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',1,
      'La isomería en los compuestos del carbono',
      'Analiza la isomería como el fenómeno por el cual compuestos con igual fórmula tienen distinta estructura y propiedades. Sirve para comprender la variedad de sustancias orgánicas y sus usos diferentes.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de situaciones cotidianas de reordenar lo mismo de varias maneras (los mismos ladrillos en distintas casas, las mismas letras en distintas palabras) y las llevamos a las moléculas del carbono. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la ISOMERÍA: compuestos con la misma fórmula molecular pero distinta disposición de sus átomos, como los isómeros de cadena, de posición y de función, que originan propiedades diferentes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos con modelos moleculares varios isómeros de una misma fórmula (por ejemplo del butano) y elaboramos un cartel que muestra sus diferencias, y lo exponemos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre la isomería? ¿Cómo lo aprendí armando isómeros? ¿Para qué me sirve en mi comunidad para entender que sustancias parecidas actúan distinto? ¿Qué dificultades tuve al hallar los isómeros? Concluimos que un mismo conjunto de átomos puede formar sustancias con propiedades muy diferentes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la diversidad que surge del orden de los átomos en la materia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la isomería de cadena, de posición y de función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Construye modelos de los isómeros de una misma fórmula molecular.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mismos átomos, distintas moléculas.',
      'Descubrimos los isómeros y sus diferencias.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los alquenos: hidrocarburos con doble enlace
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=1
      AND titulo='Los alquenos: hidrocarburos con doble enlace';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',1,
      'Los alquenos: hidrocarburos con doble enlace',
      'Estudia los alquenos como hidrocarburos no saturados con doble enlace y su reactividad por adición. Sirve para comprender su papel en la maduración de frutos y en la industria de los plásticos.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un hecho cercano (los plátanos que maduran junto a otras frutas por el etileno, el polietileno de las bolsas) y nos preguntamos qué tienen en común estos compuestos del carbono. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ALQUENOS: hidrocarburos no saturados con un doble enlace carbono-carbono, su nomenclatura con terminación eno y su reactividad por reacciones de adición al romperse el doble enlace. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una experiencia sencilla de maduración de frutas con etileno natural y un mural sobre los alquenos y sus usos, y compartimos los resultados con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los alquenos? ¿Cómo lo aprendí con la experiencia de maduración? ¿Para qué me sirve en mi comunidad para conservar alimentos? ¿Qué dificultades tuve al representar el doble enlace? Concluimos que el doble enlace hace de los alquenos compuestos reactivos y muy útiles. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la relación entre la química y el cuidado de los alimentos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la estructura, nomenclatura y reactividad de los alquenos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una experiencia de maduración de frutas con etileno natural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El doble enlace que reacciona y transforma.',
      'Comprendemos los alquenos y sus reacciones de adición.',
      'investigativa',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los alquinos: hidrocarburos con triple enlace
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=2
      AND titulo='Los alquinos: hidrocarburos con triple enlace';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',2,
      'Los alquinos: hidrocarburos con triple enlace',
      'Analiza los alquinos como hidrocarburos no saturados con triple enlace, en especial el acetileno. Sirve para comprender su uso en la soldadura y en procesos industriales del entorno.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de oficios de nuestra comunidad (el soldador que usa el soplete de acetileno, los talleres de metalmecánica del barrio) y nos preguntamos qué gas produce esa llama tan intensa. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ALQUINOS: hidrocarburos no saturados con un triple enlace carbono-carbono, su nomenclatura con terminación ino, y el acetileno como el más importante por su llama de alta temperatura para soldar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un informe ilustrado sobre el acetileno, su obtención, sus usos en la soldadura y las medidas de seguridad, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los alquinos? ¿Cómo lo aprendí investigando el acetileno? ¿Para qué me sirve en mi comunidad para valorar los oficios técnicos? ¿Qué dificultades tuve al comparar enlaces simples, dobles y triples? Concluimos que el triple enlace concentra gran energía aprovechada en la industria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los saberes técnicos que aplican la química en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la estructura y usos de los alquinos y del acetileno.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un informe ilustrado sobre el acetileno y su uso en la soldadura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El triple enlace que libera gran energía.',
      'Investigamos los alquinos y el acetileno.',
      'productiva',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los hidrocarburos cíclicos y aromáticos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=2
      AND titulo='Los hidrocarburos cíclicos y aromáticos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',2,
      'Los hidrocarburos cíclicos y aromáticos',
      'Estudia los hidrocarburos de cadena cerrada, los cicloalcanos y los aromáticos como el benceno. Sirve para reconocer estas estructuras en combustibles, plásticos y productos de cuidado responsable.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de objetos y productos del entorno (los solventes de pintura, los plásticos, la naftalina) y nos preguntamos por qué muchas de estas sustancias tienen estructuras en forma de anillo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los HIDROCARBUROS CÍCLICOS y AROMÁTICOS: los cicloalcanos de cadena cerrada y los aromáticos como el benceno, con su anillo estable, su nomenclatura y sus precauciones por toxicidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos modelos de anillos de ciclohexano y de benceno y un afiche que advierte el manejo responsable de los solventes aromáticos, y lo compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los compuestos cíclicos y aromáticos? ¿Cómo lo aprendí con los modelos? ¿Para qué me sirve en mi comunidad para usar solventes con cuidado? ¿Qué dificultades tuve al representar el anillo aromático? Concluimos que las estructuras cíclicas exigen conocimiento y manejo responsable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Asume el manejo responsable de sustancias químicas por la salud y el ambiente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los cicloalcanos y los hidrocarburos aromáticos como el benceno.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Construye modelos de anillos de ciclohexano y de benceno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Anillos de carbono con propiedades especiales.',
      'Reconocemos los hidrocarburos cíclicos y aromáticos.',
      'integrada',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El petróleo y su destilación fraccionada
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=2
      AND titulo='El petróleo y su destilación fraccionada';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',2,
      'El petróleo y su destilación fraccionada',
      'Aborda el origen del petróleo y su separación por destilación fraccionada según los puntos de ebullición. Sirve para comprender cómo se obtienen los combustibles y materias primas que usa el país.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la refinería y el surtidor cercanos (las plantas de YPFB, el diésel y la gasolina del transporte) y nos preguntamos cómo de un mismo crudo se obtienen tantos productos distintos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el PETRÓLEO: su origen a partir de materia orgánica marina y la destilación fraccionada, que separa las fracciones según su punto de ebullición, desde los gases hasta el asfalto residual. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un esquema de la torre de destilación fraccionada que ordena las fracciones por temperatura y usos, y lo presentamos explicando el proceso al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre la destilación del petróleo? ¿Cómo lo aprendí con el esquema de la torre? ¿Para qué me sirve en mi comunidad para valorar los combustibles? ¿Qué dificultades tuve al ordenar las fracciones? Concluimos que la temperatura separa el crudo en productos de gran utilidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el aprovechamiento racional de los recursos hidrocarburíferos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el origen del petróleo y su destilación fraccionada.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un esquema de la torre de destilación con sus fracciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del crudo a mil productos por temperatura.',
      'Comprendemos la destilación fraccionada del petróleo.',
      'investigativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los derivados del petróleo y el índice de octanos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=2
      AND titulo='Los derivados del petróleo y el índice de octanos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',2,
      'Los derivados del petróleo y el índice de octanos',
      'Estudia los principales derivados del petróleo y el índice de octanos como medida de la calidad de la gasolina. Sirve para comprender el uso responsable de los combustibles y su impacto ambiental.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de las opciones del surtidor (la gasolina especial y premium, el diésel, el GLP, el kerosene de las lámparas) y nos preguntamos qué las diferencia y cuál conviene a cada motor. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los DERIVADOS DEL PETRÓLEO: el diésel, el GLP, la gasolina, el kerosene y el combustóleo, y el ÍNDICE DE OCTANOS, que mide la resistencia de la gasolina a detonar antes de tiempo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una tabla comparativa de los derivados del petróleo con sus usos, ventajas y efectos ambientales, y proponemos un decálogo del uso responsable de combustibles. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los derivados del petróleo y el octanaje? ¿Cómo lo aprendí con la tabla comparativa? ¿Para qué me sirve en mi comunidad para elegir combustibles? ¿Qué dificultades tuve al interpretar el índice de octanos? Concluimos que conocer los combustibles ayuda a cuidar los motores y la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el uso responsable de los combustibles por el cuidado ambiental.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los derivados del petróleo y el significado del índice de octanos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una tabla comparativa de los derivados del petróleo y sus usos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Combustibles de calidad para un ambiente sano.',
      'Comparamos los derivados del petróleo y el octanaje.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los alcoholes: el grupo hidroxilo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=2
      AND titulo='Los alcoholes: el grupo hidroxilo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',2,
      'Los alcoholes: el grupo hidroxilo',
      'Presenta los alcoholes como compuestos con el grupo funcional hidroxilo, su nomenclatura y usos. Sirve para comprender la producción del etanol de la caña y su valor como combustible y antiséptico.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de productos cercanos (el alcohol antiséptico del botiquín, el etanol de la caña de los valles, la chicha fermentada, el gel desinfectante) y nos preguntamos qué grupo químico comparten. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ALCOHOLES: compuestos con el grupo funcional hidroxilo unido a un carbono, su nomenclatura con terminación ol, su clasificación en primarios, secundarios y terciarios, y sus polioles. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un cartel sobre la obtención del etanol por fermentación de la caña y sus usos como antiséptico y biocombustible, y una demostración de fermentación segura, que compartimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los alcoholes? ¿Cómo lo aprendí con la fermentación? ¿Para qué me sirve en mi comunidad para producir y usar el etanol? ¿Qué dificultades tuve al clasificar los alcoholes? Concluimos que el grupo hidroxilo da a los alcoholes usos valiosos en la salud y la energía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la producción del etanol como recurso de salud y energía limpia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el grupo hidroxilo, la nomenclatura y la clasificación de los alcoholes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una demostración de obtención de etanol por fermentación segura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El grupo hidroxilo que da vida a los alcoholes.',
      'Producimos ideas sobre los alcoholes y el etanol.',
      'productiva',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los éteres: estructura, usos y cuidados
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=2
      AND titulo='Los éteres: estructura, usos y cuidados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',2,
      'Los éteres: estructura, usos y cuidados',
      'Analiza los éteres como compuestos con un puente de oxígeno entre dos radicales, su nomenclatura y aplicaciones. Sirve para conocer sus usos como solventes y las precauciones por su inflamabilidad.',
      2, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de productos que conocemos (los solventes para extraer esencias, los saborizantes, los refrigerantes) y nos preguntamos qué estructura comparten y qué cuidados exige su manejo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ÉTERES: compuestos formados por dos radicales unidos por un puente de oxígeno, su clasificación en simétricos, mixtos, alifáticos y aromáticos, su nomenclatura y su alta inflamabilidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una ficha técnica y de seguridad de un éter de uso común, con sus aplicaciones y precauciones, y la compartimos valorando el trabajo cuidadoso de quienes los manipulan. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los éteres? ¿Cómo lo aprendí con la ficha de seguridad? ¿Para qué me sirve en mi comunidad para manejar solventes con cuidado? ¿Qué dificultades tuve al nombrar los éteres? Concluimos que el conocimiento químico permite un manejo seguro y responsable de estas sustancias. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Asume la responsabilidad y la seguridad en el manejo de sustancias químicas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la estructura, clasificación y usos de los éteres.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una ficha técnica y de seguridad de un éter de uso común.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un puente de oxígeno con muchos usos.',
      'Reconocemos los éteres y su manejo cuidadoso.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los aldehídos: el grupo carbonilo terminal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=2
      AND titulo='Los aldehídos: el grupo carbonilo terminal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',2,
      'Los aldehídos: el grupo carbonilo terminal',
      'Estudia los aldehídos como compuestos con el grupo carbonilo en un extremo de la cadena, su nomenclatura y usos. Sirve para reconocerlos en aromas, conservantes y procesos de la industria local.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de olores y productos cercanos (el aroma de la vainilla y la canela, el formol conservante, el olor característico de algunas frutas) y nos preguntamos qué grupo químico los origina. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ALDEHÍDOS: compuestos con el grupo carbonilo unido a un carbono terminal, su nomenclatura con terminación al, y ejemplos como el metanal (formol) y aldehídos presentes en aromas naturales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una colección de aromas naturales de nuestra región asociada a los aldehídos, con una ficha de cada uno, y la presentamos en una feria de olores al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los aldehídos? ¿Cómo lo aprendí con la feria de aromas? ¿Para qué me sirve en mi comunidad para reconocer sabores y conservantes? ¿Qué dificultades tuve al ubicar el grupo carbonilo? Concluimos que los aldehídos dan aromas y sirven en la conservación, con manejo responsable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los aromas naturales de la región como parte de su riqueza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el grupo carbonilo terminal y la nomenclatura de los aldehídos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una colección de aromas naturales asociada a los aldehídos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El carbonilo que da aromas y conserva.',
      'Identificamos los aldehídos en el entorno.',
      'cultural',6,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las cetonas: el grupo carbonilo interno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=2
      AND titulo='Las cetonas: el grupo carbonilo interno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',2,
      'Las cetonas: el grupo carbonilo interno',
      'Analiza las cetonas como compuestos con el grupo carbonilo dentro de la cadena, su nomenclatura y usos. Sirve para reconocer la acetona y otros solventes de uso doméstico e industrial.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de productos de uso diario (la acetona del quitaesmalte, los solventes de laboratorio y de talleres) y nos preguntamos en qué se diferencian de los aldehídos que ya estudiamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las CETONAS: compuestos con el grupo carbonilo unido a dos carbonos dentro de la cadena, su nomenclatura con terminación ona, y ejemplos como la propanona o acetona, un solvente muy usado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un cuadro comparativo entre aldehídos y cetonas con estructuras, nombres y usos, y una demostración de disolución segura con acetona, que compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre las cetonas? ¿Cómo lo aprendí con el cuadro comparativo? ¿Para qué me sirve en mi comunidad para usar solventes con cuidado? ¿Qué dificultades tuve al distinguir aldehído de cetona? Concluimos que la posición del grupo carbonilo diferencia a estas dos familias de compuestos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el uso cuidadoso de los solventes en la vida cotidiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el grupo carbonilo interno y la nomenclatura de las cetonas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un cuadro comparativo entre aldehídos y cetonas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El carbonilo en medio de la cadena.',
      'Comprendemos las cetonas y sus aplicaciones.',
      'integrada',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los ácidos carboxílicos: el grupo carboxilo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=3
      AND titulo='Los ácidos carboxílicos: el grupo carboxilo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',3,
      'Los ácidos carboxílicos: el grupo carboxilo',
      'Estudia los ácidos carboxílicos como compuestos con el grupo carboxilo, su nomenclatura y su presencia en la naturaleza. Sirve para reconocerlos en alimentos, conservantes y productos de la comunidad.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de sabores conocidos (el ácido acético del vinagre, el ácido cítrico del limón y la naranja, el ácido láctico del yogur y la leche cortada) y nos preguntamos qué grupo químico los produce. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ÁCIDOS CARBOXÍLICOS: compuestos con el grupo carboxilo que reúne un carbonilo y un hidroxilo, su nomenclatura con terminación oico, y ejemplos naturales como el ácido acético, cítrico y láctico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una experiencia de medición del carácter ácido de alimentos locales con indicadores naturales (col morada) y un registro de resultados, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los ácidos carboxílicos? ¿Cómo lo aprendí con los indicadores naturales? ¿Para qué me sirve en mi comunidad para entender los alimentos? ¿Qué dificultades tuve al reconocer el grupo carboxilo? Concluimos que los ácidos carboxílicos dan el sabor ácido y participan en la conservación de alimentos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los saberes sobre los alimentos ácidos de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el grupo carboxilo y la nomenclatura de los ácidos carboxílicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una experiencia de medición del carácter ácido con indicadores naturales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El grupo carboxilo que da sabor ácido.',
      'Investigamos los ácidos carboxílicos en los alimentos.',
      'investigativa',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los ésteres: aromas, esencias y la industria alimentaria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=3
      AND titulo='Los ésteres: aromas, esencias y la industria alimentaria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',3,
      'Los ésteres: aromas, esencias y la industria alimentaria',
      'Aborda los ésteres como compuestos formados de un ácido y un alcohol, responsables de muchos aromas frutales. Sirve para comprender su uso en esencias, saborizantes y la industria alimentaria local.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de los aromas frutales que nos rodean (la esencia de plátano, piña y manzana de los postres, los saborizantes de las gaseosas) y nos preguntamos de dónde nace ese olor tan característico. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ÉSTERES: compuestos que resultan de la reacción entre un ácido carboxílico y un alcohol, con liberación de agua, su nomenclatura, y su papel como responsables de los aromas frutales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una experiencia segura de esterificación sencilla para obtener un aroma frutal y una ficha del éster obtenido, y la compartimos en una feria de esencias con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los ésteres? ¿Cómo lo aprendí produciendo un aroma? ¿Para qué me sirve en mi comunidad para la industria de alimentos? ¿Qué dificultades tuve al comprender la esterificación? Concluimos que los ésteres dan los aromas frutales y son valiosos en la producción alimentaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la química como aliada de la producción de alimentos locales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación, nomenclatura y usos de los ésteres.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una experiencia de esterificación para obtener un aroma frutal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El aroma de las frutas nace de un éster.',
      'Producimos esencias comprendiendo los ésteres.',
      'productiva',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las aminas: compuestos nitrogenados del carbono
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=3
      AND titulo='Las aminas: compuestos nitrogenados del carbono';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',3,
      'Las aminas: compuestos nitrogenados del carbono',
      'Estudia las aminas como compuestos orgánicos derivados del amoníaco por el grupo amino, su nomenclatura y usos. Sirve para reconocerlas en medicamentos, colorantes y procesos biológicos.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de situaciones conocidas (el olor del pescado en descomposición, muchos medicamentos y colorantes) y nos preguntamos qué grupo con nitrógeno origina estas propiedades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las AMINAS: compuestos derivados del amoníaco al sustituir sus hidrógenos por radicales, clasificadas en primarias, secundarias y terciarias por el grupo amino, con su nomenclatura y usos medicinales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un esquema de la clasificación de las aminas con ejemplos y aplicaciones en la salud y la industria, y lo presentamos al curso con lenguaje científico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre las aminas? ¿Cómo lo aprendí con el esquema? ¿Para qué me sirve en mi comunidad para entender medicamentos y alimentos? ¿Qué dificultades tuve al clasificar las aminas? Concluimos que las aminas son compuestos nitrogenados presentes en la salud y en la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el aporte de la química a la salud de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la estructura, clasificación y nomenclatura de las aminas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un esquema de la clasificación de las aminas con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El nitrógeno que se une a la cadena del carbono.',
      'Reconocemos las aminas y sus aplicaciones.',
      'integrada',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las amidas: el enlace entre el carbono y el nitrógeno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=3
      AND titulo='Las amidas: el enlace entre el carbono y el nitrógeno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',3,
      'Las amidas: el enlace entre el carbono y el nitrógeno',
      'Analiza las amidas como compuestos con el grupo derivado del ácido y el nitrógeno, su nomenclatura y usos. Sirve para comprender su presencia en la urea y en las proteínas de los seres vivos.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un recurso del país (la urea producida en la planta de Bulo Bulo, usada como fertilizante) y de las proteínas de nuestra alimentación, y nos preguntamos qué enlace químico comparten. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las AMIDAS: compuestos con el grupo amida que une un carbonilo y un nitrógeno, su nomenclatura, y su importancia en la urea fertilizante y en el enlace peptídico de las proteínas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un afiche sobre la urea de Bulo Bulo, su composición como amida y su uso en la agricultura boliviana, y lo compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre las amidas? ¿Cómo lo aprendí investigando la urea? ¿Para qué me sirve en mi comunidad para la agricultura y la nutrición? ¿Qué dificultades tuve al reconocer el enlace amida? Concluimos que las amidas conectan la producción de fertilizantes con la vida de las proteínas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la producción nacional de fertilizantes al servicio de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el grupo amida y su presencia en la urea y las proteínas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un afiche sobre la urea de Bulo Bulo como compuesto amida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El enlace amida en la urea y las proteínas.',
      'Comprendemos las amidas y su valor productivo.',
      'productiva',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los nitrilos y otros compuestos nitrogenados
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=3
      AND titulo='Los nitrilos y otros compuestos nitrogenados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',3,
      'Los nitrilos y otros compuestos nitrogenados',
      'Presenta los nitrilos como compuestos con el grupo ciano y su relación con otros compuestos nitrogenados del carbono. Sirve para comprender su uso en la fabricación de polímeros y materiales sintéticos.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de materiales cercanos (los guantes de nitrilo del centro de salud, las fibras sintéticas de la ropa, los plásticos resistentes) y nos preguntamos qué grupo químico les da esas propiedades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los NITRILOS: compuestos con el grupo ciano formado por un carbono y un nitrógeno unidos por triple enlace, su nomenclatura, y su uso en la fabricación de polímeros y fibras sintéticas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un panel informativo sobre los nitrilos y los materiales sintéticos que derivan de ellos, con sus usos y cuidados ambientales, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los nitrilos? ¿Cómo lo aprendí con el panel informativo? ¿Para qué me sirve en mi comunidad para reconocer materiales sintéticos? ¿Qué dificultades tuve con el grupo ciano? Concluimos que los nitrilos son base de materiales útiles que exigen un manejo ambiental responsable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los materiales sintéticos y la responsabilidad en su uso.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el grupo ciano y los usos de los nitrilos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un panel informativo sobre los nitrilos y los materiales sintéticos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El grupo ciano en los materiales sintéticos.',
      'Investigamos los nitrilos y sus aplicaciones.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los grupos funcionales del carbono: síntesis comparativa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=3
      AND titulo='Los grupos funcionales del carbono: síntesis comparativa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',3,
      'Los grupos funcionales del carbono: síntesis comparativa',
      'Integra los grupos funcionales oxigenados y nitrogenados estudiados en una visión comparativa. Sirve para identificar funciones químicas en productos reales y consolidar la nomenclatura orgánica.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de una canasta de productos del hogar (vinagre, alcohol, acetona, esencia de frutas, fertilizante) y nos proponemos identificar la función química que caracteriza a cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los GRUPOS FUNCIONALES: alcoholes, éteres, aldehídos, cetonas, ácidos carboxílicos, ésteres, aminas, amidas y nitrilos, cada uno con su grupo característico, su terminación y sus propiedades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un tablero o juego de correspondencias que asocia cada grupo funcional con su estructura, su nombre y un producto real, y lo compartimos jugando con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí al comparar los grupos funcionales? ¿Cómo lo aprendí con el juego de correspondencias? ¿Para qué me sirve en mi comunidad para leer etiquetas y productos? ¿Qué dificultades tuve al distinguir las funciones? Concluimos que reconocer los grupos funcionales ordena todo el estudio de la química del carbono. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el orden y la sistematización en el estudio de la química.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Identifica y compara los grupos funcionales orgánicos y sus propiedades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un juego de correspondencias entre grupos funcionales y productos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reconocer la función química en cada producto.',
      'Comparamos y sistematizamos los grupos funcionales.',
      'creativa',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La química del carbono en mi comunidad: proyecto de aula
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=3
      AND titulo='La química del carbono en mi comunidad: proyecto de aula';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',3,
      'La química del carbono en mi comunidad: proyecto de aula',
      'Propone un proyecto de aula que aplica los saberes de la química del carbono a un problema o recurso de la comunidad. Sirve para integrar los aprendizajes del año en una propuesta productiva y sostenible.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de necesidades y recursos de nuestra comunidad (los residuos plásticos, los aromas de las plantas locales, la producción de etanol o de fertilizantes) y elegimos un problema a resolver con la química del carbono. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el PROYECTO DE AULA: las fases de identificación del problema, indagación de saberes, diseño de la propuesta y elaboración de un producto que aplica los compuestos orgánicos estudiados durante el año. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un proyecto con un producto concreto (jabón, aroma natural, cartilla de reciclaje de plásticos u otro) y lo presentamos en una feria a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí al integrar la química del carbono? ¿Cómo lo aprendí con el proyecto de aula? ¿Para qué me sirve en mi comunidad para resolver problemas reales? ¿Qué dificultades tuve al diseñar la propuesta? Concluimos que la química del carbono se convierte en herramienta para el bien común. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Asume el compromiso de aplicar la química al servicio de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Integra los saberes de la química del carbono en una propuesta productiva.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora un proyecto de aula con un producto orgánico para la comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La química del carbono al servicio de la comunidad.',
      'Aplicamos la química orgánica en un proyecto propio.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los plásticos, la petroquímica y el cuidado ambiental
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°' AND trimestre=3
      AND titulo='Los plásticos, la petroquímica y el cuidado ambiental';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','6°',3,
      'Los plásticos, la petroquímica y el cuidado ambiental',
      'Aborda los polímeros y plásticos derivados de la petroquímica, sus beneficios y su impacto ambiental. Sirve para promover el consumo responsable y la gestión de residuos en la comunidad.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la presencia de los plásticos en nuestra vida (las bolsas, los envases PET, la contaminación de ríos y calles) y nos preguntamos de qué compuestos del carbono provienen y cómo cuidarnos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los POLÍMEROS: macromoléculas formadas por la unión de muchos monómeros derivados de los hidrocarburos, como el polietileno y el PET, y su relación con la petroquímica y los residuos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una campaña de gestión de residuos plásticos, con un mural de las tres erres y una propuesta de reutilización, y la difundimos en la escuela y la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','Respondemos: ¿Qué aprendí sobre los plásticos y los polímeros? ¿Cómo lo aprendí con la campaña? ¿Para qué me sirve en mi comunidad para cuidar el ambiente? ¿Qué dificultades tuve al relacionar hidrocarburos y plásticos? Concluimos que el uso responsable de los plásticos protege la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Asume el consumo responsable y el cuidado del ambiente comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el origen petroquímico de los polímeros y su impacto ambiental.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Elabora una campaña de gestión de residuos plásticos para la comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del hidrocarburo al plástico y su manejo responsable.',
      'Valoramos los plásticos y su impacto en la Madre Tierra.',
      'cultural',6,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

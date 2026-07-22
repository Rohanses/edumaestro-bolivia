-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Matemática · 6° · T1/T2/T3 (+21 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 6to año de escolaridad, Educación Primaria Comunitaria Vocacional (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los números enteros y la recta numérica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='Los números enteros y la recta numérica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',1,
      'Los números enteros y la recta numérica',
      'Reconocimiento de los números enteros positivos y negativos y su ubicación y orden en la recta numérica.',
      1, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Leemos el boletín del texto sobre el frío y el calor como extremos, y representamos temperaturas sobre y bajo cero en una recta numérica vertical. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos los NÚMEROS ENTEROS como el conjunto que incluye los positivos, el cero y los negativos; se ubican en una recta numérica donde los negativos están a la izquierda del cero; sirven para expresar temperaturas, deudas, alturas y profundidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos una recta numérica con datos reales de temperaturas y altitudes de Bolivia y ordenamos quince enteros de menor a mayor. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de los números enteros? ¿Cómo los ordené? ¿Para qué sirven? ¿Cuál me costó? Comprendemos que hay números más pequeños que cero. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Relaciona los números con situaciones reales de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende los números enteros y su orden en la recta numérica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Ubica y ordena números enteros representando situaciones reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Números bajo cero',
      'Los números enteros y su orden en la recta.',
      'investigativa',7,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La suma y la resta de números enteros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='La suma y la resta de números enteros';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',1,
      'La suma y la resta de números enteros',
      'Resolución de sumas y restas de números enteros aplicando las reglas de los signos.',
      2, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Representamos con fichas de dos colores las ganancias y las deudas, y descubrimos qué ocurre al juntarlas o quitarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las REGLAS DE LOS SIGNOS: al SUMAR enteros de igual signo se suman los valores y se conserva el signo, y de distinto signo se restan y se toma el signo del mayor; RESTAR un entero equivale a sumar su opuesto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos doce adiciones y sustracciones de enteros y dos problemas de temperaturas y deudas de la vida cotidiana. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de estas operaciones? ¿Cómo apliqué las reglas de los signos? ¿Para qué sirven? ¿Cuál me costó? Vemos que operar con signos sigue reglas claras. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Opera con cuidado y verifica el signo de sus resultados.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende las reglas de adición y sustracción de números enteros.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve adiciones y sustracciones de enteros y problemas con ellas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sumar y restar con signos',
      'Suma y resta de números enteros con las reglas de los signos.',
      'investigativa',7,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los ángulos y su clasificación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='Los ángulos y su clasificación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',1,
      'Los ángulos y su clasificación',
      'Reconocimiento de los ángulos, sus elementos y su clasificación según su medida.',
      3, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Observamos las imágenes del texto e identificamos ángulos en objetos del entorno, comentando qué características similares notamos entre ellos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el ÁNGULO como la abertura formada por dos semirrectas con un mismo origen o vértice; según su medida se clasifican en AGUDO, menor de 90 grados, RECTO de 90, OBTUSO entre 90 y 180, LLANO de 180 y COMPLETO de 360. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos un muestrario de los tipos de ángulos identificados en objetos de nuestro entorno, con su nombre y su medida aproximada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de los ángulos? ¿Cómo los clasifiqué? ¿Para qué sirve reconocerlos? ¿Cuál me costó? Descubrimos que los ángulos están en todo lo que nos rodea. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Observa su entorno con mirada geométrica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende los ángulos, sus elementos y su clasificación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Identifica y clasifica ángulos en objetos de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Aberturas que se miden',
      'Los ángulos, sus elementos y su clasificación.',
      'investigativa',7,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La construcción y medición de ángulos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='La construcción y medición de ángulos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',1,
      'La construcción y medición de ángulos',
      'Uso del transportador para medir y construir ángulos de una medida dada con precisión.',
      4, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Seguimos los pasos del texto para construir ángulos con el transportador y comprobamos la medida de los que dibujaron nuestros compañeros. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el USO DEL TRANSPORTADOR: para MEDIR se hace coincidir su centro con el vértice y una semirrecta con el cero, y se lee la abertura; para CONSTRUIR un ángulo se marca la medida deseada y se traza la segunda semirrecta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Construimos con el transportador ocho ángulos de medidas dadas y verificamos entre parejas la exactitud de cada uno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí a construir? ¿Cómo usé el transportador? ¿Para qué sirve medir con precisión? ¿Cuál me costó? Vemos que la geometría requiere exactitud. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Trabaja con precisión y cuida sus instrumentos de geometría.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el uso del transportador para medir y construir ángulos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Mide y construye ángulos de una medida dada con exactitud.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar con el transportador',
      'Medición y construcción de ángulos con el transportador.',
      'productiva',7,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los polígonos y su clasificación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='Los polígonos y su clasificación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',1,
      'Los polígonos y su clasificación',
      'Reconocimiento de los polígonos, sus elementos y su clasificación según el número de lados.',
      1, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Observamos las imágenes del texto e identificamos las figuras geométricas presentes en ellas, contando los lados de cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el POLÍGONO como la figura plana cerrada limitada por segmentos; sus elementos son los lados, los vértices, los ángulos y las diagonales; según sus lados se llaman triángulo, cuadrilátero, pentágono, hexágono y así sucesivamente, y son regulares si todos sus lados y ángulos son iguales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos un cuadro con los polígonos de tres a ocho lados, su nombre, su número de vértices y de diagonales, y los trazamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de los polígonos? ¿Cómo los clasifiqué? ¿Para qué sirve conocerlos? ¿Cuál me costó? Descubrimos que las figuras se nombran por sus lados. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Traza con precisión y cuida la presentación de sus trabajos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende los polígonos, sus elementos y su clasificación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Clasifica y traza polígonos según su número de lados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Figuras de muchos lados',
      'Los polígonos, sus elementos y su clasificación.',
      'investigativa',7,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los triángulos y sus aplicaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='Los triángulos y sus aplicaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',1,
      'Los triángulos y sus aplicaciones',
      'Clasificación de los triángulos según sus lados y ángulos y reconocimiento de sus aplicaciones prácticas.',
      2, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Leemos el texto sobre las aplicaciones del triángulo y comprobamos con palitos por qué esta figura no se deforma como otras. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la CLASIFICACIÓN DE LOS TRIÁNGULOS: por sus lados en equilátero, isósceles y escaleno, y por sus ángulos en acutángulo, rectángulo y obtusángulo; su rigidez los hace útiles en herramientas, estructuras y construcciones desde la antigüedad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos un mural con los tipos de triángulos y ejemplos de su aplicación en construcciones y objetos de nuestro entorno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de los triángulos? ¿Cómo los clasifiqué? ¿Para qué sirve su rigidez? ¿Cuál me costó? Comprendemos por qué el triángulo está en tantas estructuras. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Relaciona la geometría con las construcciones de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la clasificación de los triángulos y sus aplicaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Clasifica triángulos e identifica sus aplicaciones prácticas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La figura más resistente',
      'Clasificación y aplicaciones de los triángulos.',
      'investigativa',7,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El perímetro y el área de figuras planas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='El perímetro y el área de figuras planas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',1,
      'El perímetro y el área de figuras planas',
      'Cálculo del perímetro y el área de las principales figuras planas y su aplicación en situaciones reales.',
      3, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos el problema del texto sobre cuánto mide el área de una cancha de fútbol para el encuentro de convivencia entre departamentos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos que el PERÍMETRO es la suma de los lados de una figura y el ÁREA la medida de su superficie; el área del rectángulo es base por altura, la del triángulo base por altura entre dos, y la del cuadrado lado por lado; se miden en unidades cuadradas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Calculamos el perímetro y el área de cinco espacios de nuestra escuela y elaboramos un plano a escala con sus medidas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de perímetro y área? ¿Cómo los distinguí? ¿Para qué sirven? ¿Cuál me costó? Comprendemos que medir el espacio resuelve problemas reales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Mide con precisión y aplica la geometría a su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el cálculo del perímetro y el área de las figuras planas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Calcula perímetros y áreas de espacios de su entorno y los representa a escala.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El contorno y la superficie',
      'Perímetro y área de las figuras planas.',
      'productiva',7,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El volumen de los cuerpos geométricos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='El volumen de los cuerpos geométricos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',2,
      'El volumen de los cuerpos geométricos',
      'Cálculo del volumen de cubos y prismas y comprensión de las tres dimensiones del espacio.',
      1, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Observamos un cubo y respondemos cuántas dimensiones tiene, cuáles son y cuánto mide cada una, y lo llenamos con cubos pequeños para contarlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el VOLUMEN como la medida del espacio que ocupa un cuerpo, expresado en unidades cúbicas; en el cubo y el prisma se calcula multiplicando el largo por el ancho por la altura, es decir, el área de la base por la altura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Calculamos el volumen de cinco cajas y recipientes de nuestro entorno y expresamos cada resultado en centímetros cúbicos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí del volumen? ¿Cómo lo calculé? ¿Para qué sirve? ¿Cuál me costó? Comprendemos que el espacio se mide en tres dimensiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Mide con precisión y aplica el cálculo a situaciones reales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el volumen y su cálculo en cubos y prismas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Calcula el volumen de cuerpos de su entorno en unidades cúbicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuánto cabe adentro',
      'El volumen de los cuerpos geométricos.',
      'investigativa',7,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El producto y el cociente de números enteros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='El producto y el cociente de números enteros';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',2,
      'El producto y el cociente de números enteros',
      'Resolución de productos y cocientes de números enteros aplicando la regla de los signos.',
      2, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Descubrimos con ejemplos qué signo resulta al multiplicar dos enteros del mismo signo y de distinto signo, y armamos entre todos la regla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la REGLA DE LOS SIGNOS en la multiplicación y división de enteros: signos IGUALES dan resultado POSITIVO y signos DISTINTOS dan resultado NEGATIVO; la regla es la misma para ambas operaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos doce multiplicaciones y divisiones de enteros y dos problemas de contexto, verificando el signo de cada resultado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de estas operaciones? ¿Cómo apliqué la regla de los signos? ¿Para qué sirve? ¿Dónde me equivoqué? Vemos que la regla de los signos es constante. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Verifica sus resultados y reconoce sus errores con honestidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la regla de los signos en la multiplicación y división de enteros.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve multiplicaciones y divisiones de enteros aplicando la regla de los signos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Multiplicar y dividir con signos',
      'Producto y cociente de enteros con la regla de los signos.',
      'investigativa',7,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Operaciones combinadas con números enteros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='Operaciones combinadas con números enteros';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',2,
      'Operaciones combinadas con números enteros',
      'Resolución de operaciones combinadas con números enteros respetando la jerarquía de las operaciones.',
      3, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos una misma operación combinada respetando y sin respetar el orden, y comparamos los distintos resultados que obtiene el curso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la JERARQUÍA DE LAS OPERACIONES: primero se resuelve lo que está dentro de los PARÉNTESIS, luego las MULTIPLICACIONES y DIVISIONES de izquierda a derecha, y finalmente las SUMAS y RESTAS; alterar el orden cambia el resultado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos doce operaciones combinadas con enteros señalando paso a paso el orden aplicado en cada una. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la jerarquía? ¿Cómo ordené los pasos? ¿Para qué sirven los paréntesis? ¿Dónde fallé? Comprendemos que en matemática el orden es un acuerdo necesario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Resuelve con paciencia y revisa cada paso de su procedimiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la jerarquía de las operaciones en cálculos combinados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve operaciones combinadas con enteros respetando la jerarquía.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El orden manda',
      'Jerarquía de operaciones en cálculos combinados.',
      'investigativa',7,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Razones y proporciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='Razones y proporciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',2,
      'Razones y proporciones',
      'Comprensión de la razón y la proporción y su aplicación en la resolución de situaciones cotidianas.',
      4, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Comparamos cantidades de nuestro entorno, como ingredientes de una receta, expresando la relación entre ellas como una razón. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la RAZÓN como la comparación de dos cantidades por cociente, y la PROPORCIÓN como la igualdad entre dos razones; en toda proporción el producto de los extremos es igual al de los medios, propiedad que permite hallar un valor desconocido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos ocho ejercicios de razones y proporciones y dos problemas de recetas y planos a escala de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de razones y proporciones? ¿Cómo hallé el valor desconocido? ¿Para qué sirven? ¿Cuál me costó? Comprendemos que comparar con proporciones es común en la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Aplica los procedimientos con orden y verifica sus resultados.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la razón, la proporción y su propiedad fundamental.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve situaciones cotidianas aplicando razones y proporciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comparar por cociente',
      'La razón, la proporción y su aplicación.',
      'investigativa',7,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La regla de tres directa e inversa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='La regla de tres directa e inversa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',2,
      'La regla de tres directa e inversa',
      'Aplicación de la regla de tres directa e inversa en la resolución de problemas de proporcionalidad.',
      1, 7, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos por tanteo cuánto costarán varios productos conociendo el precio de una cantidad, y organizamos los datos en un cuadro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la REGLA DE TRES SIMPLE: en la DIRECTA, cuando una magnitud aumenta la otra también, y se multiplica en cruz; en la INVERSA, cuando una aumenta la otra disminuye, y se multiplica en línea; sirve para hallar un valor desconocido a partir de tres conocidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos diez problemas de regla de tres, cinco directos y cinco inversos, con situaciones reales de compra, trabajo y velocidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la regla de tres? ¿Cómo distinguí la directa de la inversa? ¿Para qué sirve? ¿Cuál me costó? Vemos que la proporción resuelve muchas situaciones diarias. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Aplica los procedimientos con orden y verifica la coherencia del resultado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la regla de tres directa e inversa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve problemas de proporcionalidad con la regla de tres.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Si esto es así, aquello es',
      'Regla de tres directa e inversa.',
      'investigativa',7,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El tanto por ciento y el porcentaje
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='El tanto por ciento y el porcentaje';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',2,
      'El tanto por ciento y el porcentaje',
      'Cálculo del tanto por ciento y aplicación del porcentaje en situaciones de descuentos, aumentos y estadísticas.',
      2, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Leemos el texto sobre la participación de mujeres indígenas en cargos de gobierno y expresamos como porcentaje las proporciones que aparecen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el TANTO POR CIENTO como una razón cuyo segundo término es 100; el PORCENTAJE indica cuántas partes de cada cien se toman; el 50 por ciento es la mitad, el 25 por ciento la cuarta parte; se calcula multiplicando la cantidad por el porcentaje y dividiendo entre cien. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos ocho problemas de porcentajes con descuentos, aumentos y datos estadísticos reales de nuestra región. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí del porcentaje? ¿Cómo lo calculé? ¿Para qué sirve? ¿Cuál me costó? Comprendemos que el porcentaje aparece en precios, encuestas y noticias. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Interpreta la información cuantitativa de su entorno con criterio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el tanto por ciento y el cálculo del porcentaje.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve problemas de descuentos, aumentos y estadísticas con porcentajes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De cada cien',
      'El tanto por ciento y su aplicación.',
      'investigativa',7,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Medidas no convencionales del contexto y de los NyPIOs
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='Medidas no convencionales del contexto y de los NyPIOs';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',2,
      'Medidas no convencionales del contexto y de los NyPIOs',
      'Uso de las medidas no convencionales de la comunidad y de las naciones y pueblos indígena originarios, y sus equivalencias con el Sistema Internacional.',
      3, 7, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Averiguamos con nuestras familias qué unidades de medida se usan en la feria y el campo, como la arroba, la carga, la yunta o la brazada, y qué representan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos que las MEDIDAS NO CONVENCIONALES del contexto y de los NyPIOs, como la arroba, el quintal, la carga y la yunta de terreno, varían según el uso y la región; el SISTEMA INTERNACIONAL establece equivalencias que permiten comparar y comerciar con justicia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos una tabla con seis medidas no convencionales de nuestra comunidad y su equivalencia aproximada en unidades del Sistema Internacional, y resolvemos dos problemas de conversión. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de estas medidas? ¿Cómo hallé las equivalencias? ¿Para qué sirve un sistema común? ¿Cuál desconocía? Valoramos los saberes de medición de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Valora los saberes de medición de su comunidad y de los NyPIOs.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende las medidas no convencionales del contexto y sus equivalencias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Establece equivalencias entre medidas del contexto y el Sistema Internacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir como en la comunidad',
      'Medidas no convencionales del contexto y de los NyPIOs.',
      'cultural',7,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La potenciación y sus propiedades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='La potenciación y sus propiedades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',3,
      'La potenciación y sus propiedades',
      'Comprensión de la potenciación como multiplicación de factores iguales y aplicación de sus propiedades básicas.',
      1, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Formamos cuadrados y cubos con cuadraditos y cubitos y contamos cuántos hay para relacionarlos con la potencia correspondiente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la POTENCIACIÓN como la multiplicación de factores iguales; la BASE es el factor que se repite y el EXPONENTE cuántas veces; entre sus PROPIEDADES, el producto de potencias de igual base suma exponentes y el cociente los resta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos una tabla de potencias y resolvemos diez ejercicios aplicando las propiedades del producto y el cociente de potencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la potenciación? ¿Cómo apliqué sus propiedades? ¿Para qué sirve? ¿Cuál me costó? Vemos que la potencia abrevia multiplicaciones repetidas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Busca formas más breves de expresar los cálculos y las comprende.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la potenciación, sus elementos y sus propiedades básicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Calcula potencias y aplica las propiedades del producto y el cociente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Multiplicar por sí mismo',
      'La potenciación, sus elementos y propiedades.',
      'investigativa',7,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El cálculo de la raíz cuadrada
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='El cálculo de la raíz cuadrada';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',3,
      'El cálculo de la raíz cuadrada',
      'Comprensión de la radicación como operación inversa de la potenciación y cálculo de raíces cuadradas exactas.',
      2, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos el problema del texto sobre cuántos metros de alambre se necesitan para cercar un terreno cuadrado conociendo su área. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la RADICACIÓN como la operación inversa de la potenciación: la RAÍZ CUADRADA de un número es el valor que, elevado al cuadrado, lo produce; se representa con el signo radical y se relaciona con el área de los cuadrados y la longitud de sus lados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Calculamos la raíz cuadrada exacta de diez números y resolvemos dos problemas geométricos que la requieran. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la raíz cuadrada? ¿Cómo la relacioné con la potencia? ¿Para qué sirve? ¿Cuál me costó? Comprendemos que la radicación deshace la potenciación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Relaciona las operaciones inversas con comprensión y no de memoria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la radicación como inversa de la potenciación y la raíz cuadrada.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Calcula raíces cuadradas exactas y las aplica en problemas geométricos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La operación que deshace la potencia',
      'La radicación y el cálculo de la raíz cuadrada.',
      'investigativa',7,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La circunferencia y el círculo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='La circunferencia y el círculo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',3,
      'La circunferencia y el círculo',
      'Reconocimiento de los elementos de la circunferencia y el círculo y cálculo de su longitud y su área.',
      3, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Medimos con una cuerda el contorno y el diámetro de varios objetos circulares y descubrimos que su cociente es siempre cercano a un mismo valor. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos los ELEMENTOS de la CIRCUNFERENCIA: el centro, el radio, el diámetro y la cuerda; la LONGITUD de la circunferencia se calcula multiplicando el diámetro por el número pi, y el ÁREA del CÍRCULO multiplicando pi por el radio al cuadrado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Calculamos la longitud y el área de cinco objetos circulares de nuestro entorno y registramos el valor de pi que obtuvimos al medir. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la circunferencia? ¿Cómo descubrí pi? ¿Para qué sirven estas fórmulas? ¿Cuál me costó? Descubrimos que en toda circunferencia se esconde el número pi. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Mide con precisión y se asombra ante las regularidades matemáticas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende los elementos, la longitud y el área de la circunferencia y el círculo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Calcula la longitud y el área de objetos circulares de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La figura sin esquinas',
      'Elementos, longitud y área de la circunferencia y el círculo.',
      'investigativa',7,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La simetría y las transformaciones en el plano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='La simetría y las transformaciones en el plano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',3,
      'La simetría y las transformaciones en el plano',
      'Reconocimiento de la simetría axial y de las transformaciones de figuras en el plano.',
      4, 7, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Doblamos y recortamos figuras de papel para descubrir sus ejes de simetría y buscamos formas simétricas en la naturaleza y el arte de nuestra región. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la SIMETRÍA AXIAL como la correspondencia de una figura respecto a un eje, donde cada punto tiene su reflejo a igual distancia; las TRANSFORMACIONES en el plano incluyen la traslación, que desplaza, la rotación, que gira, y la reflexión, que refleja la figura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos un diseño con motivos de nuestra cultura aplicando simetría y una transformación, y señalamos los ejes empleados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la simetría? ¿Cómo hallé los ejes? ¿Para qué sirve? ¿Dónde la vi en mi cultura? Descubrimos que la simetría está en el arte y la naturaleza. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Valora la geometría presente en el arte y los tejidos de su cultura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la simetría axial y las transformaciones de figuras en el plano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Crea diseños culturales aplicando simetría y transformaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reflejos y movimientos',
      'Simetría axial y transformaciones en el plano.',
      'ludica',7,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las tablas de frecuencia con datos agrupados
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='Las tablas de frecuencia con datos agrupados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',3,
      'Las tablas de frecuencia con datos agrupados',
      'Organización de datos en tablas de frecuencia con datos agrupados y cálculo de las frecuencias.',
      1, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Leemos el reporte del INE sobre la producción agrícola del texto y organizamos un conjunto de datos numerosos en intervalos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la TABLA DE FRECUENCIA CON DATOS AGRUPADOS: cuando los datos son muchos, se organizan en INTERVALOS o clases; para cada uno se registra la FRECUENCIA ABSOLUTA, que es cuántos datos contiene, y se pueden calcular la acumulada y la relativa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Recogemos datos numerosos del curso, como estaturas, los agrupamos en intervalos y construimos la tabla de frecuencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de estas tablas? ¿Cómo elegí los intervalos? ¿Para qué sirve agrupar? ¿Cuál me costó? Comprendemos que agrupar datos ayuda a comprenderlos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Recoge y organiza información con honestidad y rigor.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la organización de datos en tablas de frecuencia agrupadas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Construye tablas de frecuencia con datos agrupados a partir de datos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ordenar muchos datos',
      'Tablas de frecuencia con datos agrupados.',
      'investigativa',7,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El histograma y el gráfico de barras dobles
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='El histograma y el gráfico de barras dobles';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',3,
      'El histograma y el gráfico de barras dobles',
      'Construcción e interpretación de histogramas y gráficos de barras dobles para representar datos agrupados y comparativos.',
      2, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Comparamos un histograma y un gráfico de barras dobles del texto y comentamos qué muestra mejor cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el HISTOGRAMA como el gráfico de barras contiguas que representa datos agrupados en intervalos, y el GRÁFICO DE BARRAS DOBLES como el que compara dos conjuntos de datos con barras de distinto color; ambos tienen ejes rotulados, escala y título. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Construimos con los datos agrupados del curso un histograma y con dos grupos un gráfico de barras dobles, y redactamos tres conclusiones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de estos gráficos? ¿Cómo elegí la escala? ¿Para qué sirve cada uno? ¿Cuál me costó? Descubrimos que el gráfico adecuado comunica mejor los datos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Interpreta y presenta la información gráfica con actitud crítica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la construcción del histograma y el gráfico de barras dobles.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Construye e interpreta histogramas y gráficos de barras dobles con datos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Datos que se ven',
      'Histograma y gráfico de barras dobles.',
      'investigativa',7,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La media, la mediana y la moda
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='La media, la mediana y la moda';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','6°',3,
      'La media, la mediana y la moda',
      'Cálculo e interpretación de la media, la mediana y la moda como medidas que resumen un conjunto de datos.',
      3, 7, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Registramos las edades o estaturas del curso y buscamos el promedio, el valor central y el que más se repite, comparando lo que nos dice cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las MEDIDAS DE TENDENCIA CENTRAL: la MEDIA o promedio se obtiene sumando los datos y dividiendo entre su cantidad, la MEDIANA es el valor central al ordenarlos, y la MODA el que más se repite; cada una resume el conjunto desde una perspectiva distinta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Calculamos la media, la mediana y la moda de tres conjuntos de datos reales del curso e interpretamos qué nos dice cada medida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de estas medidas? ¿Cómo las calculé? ¿Para qué sirve cada una? ¿Cuál me costó? Comprendemos que un conjunto de datos se resume de varias formas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Analiza los datos de su entorno con criterio y honestidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el cálculo e interpretación de la media, la mediana y la moda.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Calcula e interpreta las tres medidas de tendencia central de un conjunto de datos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los números que resumen',
      'Media, mediana y moda de un conjunto de datos.',
      'investigativa',7,'basicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

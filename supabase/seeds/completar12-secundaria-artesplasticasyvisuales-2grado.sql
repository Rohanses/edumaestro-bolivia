-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Artes Plásticas y Visuales · 2° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 2do año de escolaridad, Artes Plásticas y Visuales, Educación Secundaria Comunitaria Productiva (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El dibujo técnico decorativo y productivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1
      AND titulo='El dibujo técnico decorativo y productivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',1,
      'El dibujo técnico decorativo y productivo',
      'Comprensión del dibujo técnico en sus aplicaciones decorativas y productivas.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos objetos decorativos y productivos de nuestro entorno y descubrimos qué trazados técnicos hay detrás de su diseño. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el DIBUJO TÉCNICO no solo representa piezas con precisión, sino que orienta la producción de objetos DECORATIVOS y PRODUCTIVOS; combina la exactitud geométrica con la intención estética para diseñar cenefas, muebles y utensilios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un diseño decorativo aplicando trazados técnicos precisos que podría aplicarse a un objeto útil. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del dibujo técnico decorativo? ¿Cómo uní precisión y estética? ¿Para qué sirve? ¿Qué me costó? Comprendemos que el dibujo técnico también crea belleza útil. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Une la precisión y la creatividad en sus producciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el dibujo técnico en sus aplicaciones decorativas y productivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un diseño decorativo con trazados técnicos precisos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar para producir',
      'El dibujo técnico decorativo y productivo.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La investigación y el glosario de las artes plásticas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1
      AND titulo='La investigación y el glosario de las artes plásticas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',1,
      'La investigación y el glosario de las artes plásticas',
      'Aplicación de técnicas de investigación y elaboración de un glosario del segundo año de las artes plásticas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Investigamos el origen y el significado de términos técnicos del área y los organizamos con sus imágenes de referencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la INVESTIGACIÓN artística busca información en fuentes confiables y la organiza, y el GLOSARIO reúne los términos del año con su definición; ambos permiten comprender y comunicar con propiedad el lenguaje de las artes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el glosario del año con veinte términos técnicos del dibujo, la pintura y la escultura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí a investigar? ¿Cómo armé el glosario? ¿Para qué sirve? ¿Qué término aprendí? Comprendemos el valor del lenguaje técnico del área. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Investiga con rigor y organiza la información con método.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas de investigación y la función del glosario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un glosario técnico de las artes plásticas del año.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Investigar el arte',
      'Técnicas de investigación y glosario del área.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los paralelogramos y su aplicación decorativa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1
      AND titulo='Los paralelogramos y su aplicación decorativa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',1,
      'Los paralelogramos y su aplicación decorativa',
      'Reconocimiento de los paralelogramos como figuras planas y su aplicación en diseños decorativos.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Construimos cuadrados, rectángulos, rombos y romboides con instrumentos y los combinamos en un patrón decorativo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos los PARALELOGRAMOS como cuadriláteros de lados opuestos paralelos, el cuadrado, el rectángulo, el rombo y el romboide; su repetición y combinación generan cenefas, mosaicos y patrones decorativos presentes en tejidos y arquitectura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una composición decorativa basada en la repetición y combinación de paralelogramos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de los paralelogramos? ¿Cómo los combiné? ¿Para qué sirven en la decoración? ¿Qué me costó? Comprendemos la geometría del diseño decorativo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con precisión geométrica y sentido estético.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los paralelogramos y su aplicación decorativa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea composiciones decorativas con paralelogramos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Figuras que decoran',
      'Los paralelogramos y su aplicación decorativa.',
      'creativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La circunferencia y el círculo en el diseño decorativo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1
      AND titulo='La circunferencia y el círculo en el diseño decorativo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',1,
      'La circunferencia y el círculo en el diseño decorativo',
      'Reconocimiento de los elementos de la circunferencia y el círculo y su aplicación en el diseño decorativo.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Trazamos con el compás circunferencias y descubrimos sus elementos, y creamos rosetones combinando arcos y círculos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos los ELEMENTOS de la CIRCUNFERENCIA, el centro, el radio, el diámetro y la cuerda, y del CÍRCULO como su superficie; su trazado con compás permite crear rosetones, mandalas y motivos decorativos de gran presencia en el arte. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un rosetón decorativo combinando circunferencias y arcos trazados con compás. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la circunferencia? ¿Cómo tracé el rosetón? ¿Para qué sirve en la decoración? ¿Qué me costó? Comprendemos la belleza de las formas circulares. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Traza con precisión y aprecia la armonía de las formas circulares.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la circunferencia, el círculo y su aplicación decorativa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea un rosetón decorativo con circunferencias y arcos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El círculo que decora',
      'La circunferencia y el círculo en la decoración.',
      'creativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La construcción de polígonos regulares
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1
      AND titulo='La construcción de polígonos regulares';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',1,
      'La construcción de polígonos regulares',
      'Aplicación de los métodos de construcción de polígonos regulares con instrumentos de dibujo técnico.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Construimos con regla y compás un triángulo, un cuadrado, un pentágono y un hexágono regulares inscritos en una circunferencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que los POLÍGONOS REGULARES tienen todos sus lados y ángulos iguales; se construyen con regla y compás inscribiéndolos en una circunferencia o a partir del lado; su exactitud es base del diseño técnico y decorativo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una lámina con la construcción paso a paso de tres polígonos regulares. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí a construir? ¿Cómo usé regla y compás? ¿Para qué sirve la exactitud? ¿Cuál me costó? Comprendemos la construcción precisa de figuras. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con exactitud, orden y paciencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los métodos de construcción de polígonos regulares.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Construye polígonos regulares con regla y compás.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Figuras exactas',
      'Construcción de polígonos regulares.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La normalización en el dibujo técnico: normas ISO y DIN
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1
      AND titulo='La normalización en el dibujo técnico: normas ISO y DIN';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',1,
      'La normalización en el dibujo técnico: normas ISO y DIN',
      'Comprensión de las normas ISO y DIN de normalización y su aplicación universal en el dibujo técnico.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Comparamos formatos de papel y tipos de línea normalizados y descubrimos por qué conviene que sean iguales en todo el mundo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la NORMALIZACIÓN como el conjunto de reglas que unifican el dibujo técnico; las normas ISO, internacionales, y DIN, alemanas, definen los formatos de papel, los tipos de línea, la rotulación y las escalas, para que un plano se entienda en cualquier lugar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una lámina de referencia con los formatos, tipos de línea y rotulación normalizados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la normalización? ¿Cómo unifica el dibujo? ¿Para qué sirve? ¿Qué me sorprendió? Comprendemos la importancia de las normas comunes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora las normas como acuerdos que facilitan la comunicación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las normas ISO y DIN de normalización del dibujo técnico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica los formatos y líneas normalizados en una lámina de referencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las reglas universales del dibujo',
      'Normas ISO y DIN de normalización.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La tipografía para la publicidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1
      AND titulo='La tipografía para la publicidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',1,
      'La tipografía para la publicidad',
      'Reconocimiento de la tipografía y de su aplicación en la publicidad y la producción de textos.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos afiches publicitarios y descubrimos cómo el tipo de letra transmite seriedad, alegría o modernidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la TIPOGRAFÍA como el arte de diseñar y usar los tipos de letra; su forma, tamaño y estilo transmiten un mensaje y una intención; en la PUBLICIDAD, la elección tipográfica es clave para captar la atención y comunicar con eficacia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un afiche publicitario sencillo eligiendo la tipografía acorde a su mensaje. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la tipografía? ¿Cómo elegí la letra? ¿Para qué sirve en la publicidad? ¿Qué me costó? Comprendemos que las letras también comunican. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Comunica con intención y sentido estético.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la tipografía y su aplicación en la publicidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña un afiche eligiendo la tipografía acorde a su mensaje.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las letras comunican',
      'La tipografía y su aplicación publicitaria.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las tipografías manuales y digitales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1
      AND titulo='Las tipografías manuales y digitales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',1,
      'Las tipografías manuales y digitales',
      'Producción de tipografías manuales y digitales con proporcionalidad adecuada.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Diseñamos a mano un abecedario con estilo propio cuidando la proporción, y lo comparamos con tipografías digitales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que las TIPOGRAFÍAS MANUALES se dibujan a mano cuidando la proporción y la uniformidad, y las DIGITALES se crean o eligen en programas; ambas requieren coherencia de estilo, legibilidad y proporción entre las letras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un abecedario tipográfico manual con estilo propio y proporción adecuada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de las tipografías? ¿Cómo cuidé la proporción? ¿Para qué sirven? ¿Cuál me gustó? Comprendemos el diseño de las letras. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Crea con originalidad cuidando la proporción y la coherencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la producción de tipografías manuales y digitales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña un abecedario tipográfico con proporción adecuada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar y diseñar letras',
      'Tipografías manuales y digitales.',
      'creativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las técnicas de valoración tonal: difuminado y tramado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2
      AND titulo='Las técnicas de valoración tonal: difuminado y tramado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',2,
      'Las técnicas de valoración tonal: difuminado y tramado',
      'Aplicación de las técnicas de difuminado y tramado para lograr la valoración tonal en el dibujo.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Practicamos escalas de grises con difuminado y con tramado, y comparamos el efecto de cada técnica. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la VALORACIÓN TONAL como el paso gradual de la luz a la sombra; el DIFUMINADO suaviza las transiciones frotando el grafito, y el TRAMADO las logra con líneas cruzadas; ambas dan volumen y profundidad al dibujo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una escala tonal y un dibujo sencillo aplicando el difuminado y el tramado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estas técnicas? ¿Cómo logré los tonos? ¿Para qué sirven? ¿Cuál prefiero? Comprendemos cómo se representa la luz y la sombra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con dedicación para lograr efectos de volumen.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el difuminado y el tramado en la valoración tonal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica el difuminado y el tramado para dar volumen a un dibujo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del claro al oscuro',
      'Difuminado y tramado en la valoración tonal.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El puntillismo y el garabato como técnicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2
      AND titulo='El puntillismo y el garabato como técnicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',2,
      'El puntillismo y el garabato como técnicas',
      'Aplicación del puntillismo y el garabato como técnicas de valoración y expresión gráfica.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Creamos zonas claras y oscuras acumulando puntos, y luego exploramos el garabato controlado como técnica expresiva. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el PUNTILLISMO como la técnica que forma tonos e imágenes mediante la acumulación de puntos, cuya densidad crea el valor, y el GARABATO como el trazo libre y superpuesto que, controlado, logra texturas y expresividad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un dibujo aplicando el puntillismo y otro con la técnica del garabato controlado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estas técnicas? ¿Cómo cree los tonos con puntos? ¿Para qué sirven? ¿Cuál me gustó? Comprendemos formas alternativas de valorar el dibujo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Explora técnicas nuevas con paciencia y creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el puntillismo y el garabato como técnicas gráficas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica el puntillismo y el garabato en dibujos expresivos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Puntos y trazos que crean',
      'El puntillismo y el garabato en el dibujo.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El bodegón o naturaleza muerta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2
      AND titulo='El bodegón o naturaleza muerta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',2,
      'El bodegón o naturaleza muerta',
      'Composición y dibujo de un bodegón interpretando objetos del entorno con volumen y luz.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Componemos un bodegón con objetos del aula, observando sus formas, sus proporciones y cómo les llega la luz antes de dibujarlo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el BODEGÓN o NATURALEZA MUERTA como la representación de objetos inanimados, frutas, vasijas o utensilios, dispuestos con criterio de composición; permite practicar la proporción, el encaje, el volumen y la luz. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el dibujo de un bodegón compuesto por nosotros aplicando el encaje y la valoración tonal. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del bodegón? ¿Cómo lo compuse? ¿Para qué sirve practicarlo? ¿Qué me costó? Comprendemos la representación de objetos del entorno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa con atención y representa con dedicación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el bodegón y sus criterios de composición.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Dibuja un bodegón aplicando el encaje y la valoración tonal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar los objetos',
      'El bodegón o naturaleza muerta.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La técnica de la cuadrícula: ampliación y reducción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2
      AND titulo='La técnica de la cuadrícula: ampliación y reducción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',2,
      'La técnica de la cuadrícula: ampliación y reducción',
      'Aplicación de la técnica de la cuadrícula para ampliar y reducir imágenes con proporción.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Cuadriculamos una imagen pequeña y la reproducimos casilla por casilla en una cuadrícula mayor, conservando las proporciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la TÉCNICA DE LA CUADRÍCULA como el método para AMPLIAR o REDUCIR una imagen con proporción: se traza una cuadrícula sobre el original y otra proporcional en el nuevo formato, y se copia el contenido de cada casilla. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos la ampliación de una imagen mediante la técnica de la cuadrícula conservando sus proporciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la cuadrícula? ¿Cómo conservé las proporciones? ¿Para qué sirve? ¿Qué me costó? Comprendemos cómo cambiar de escala con exactitud. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con orden y precisión para conservar la proporción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la técnica de la cuadrícula para ampliar y reducir.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Amplía una imagen con proporción mediante la cuadrícula.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Copiar a otra escala',
      'La cuadrícula para ampliar y reducir.',
      'productiva',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El tono, el valor y la saturación del color
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2
      AND titulo='El tono, el valor y la saturación del color';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',2,
      'El tono, el valor y la saturación del color',
      'Comprensión de las propiedades del color, tono, valor y saturación, y su aplicación en la pintura.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Modificamos un mismo color variando su valor con blanco y negro y su saturación con su complementario, y observamos los cambios. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos las PROPIEDADES DEL COLOR: el TONO es el color en sí, el VALOR su claridad u oscuridad que se cambia con blanco o negro, y la SATURACIÓN su intensidad o pureza; dominarlas permite crear armonías y contrastes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una carta de un color mostrando sus variaciones de valor y de saturación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de las propiedades del color? ¿Cómo cambié el valor y la saturación? ¿Para qué sirven? ¿Qué me costó? Comprendemos la riqueza de un solo color. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Explora el color con sensibilidad y precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las propiedades del tono, el valor y la saturación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora cartas de color variando su valor y su saturación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las cualidades del color',
      'Tono, valor y saturación del color.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La técnica de la témpera
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2
      AND titulo='La técnica de la témpera';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',2,
      'La técnica de la témpera',
      'Aplicación de la técnica de la témpera para crear obras con color plano y mezclas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Practicamos la aplicación de la témpera en capas planas, la mezcla de colores y el control del agua para distintas texturas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la TÉMPERA como una pintura opaca al agua de secado rápido; se aplica en capas planas, permite mezclar colores en la paleta, cubrir y corregir; el control del agua y del pincel logra distintas texturas y acabados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una composición pictórica con témpera aplicando mezclas y colores planos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la témpera? ¿Cómo controlé el agua? ¿Para qué sirve? ¿Qué me costó? Comprendemos el manejo de esta pintura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con cuidado y disfruta de la expresión pictórica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la técnica de la témpera y su aplicación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una composición con témpera aplicando mezclas y colores planos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar con témpera',
      'La técnica de la témpera.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La pintura y el Vivir Bien en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2
      AND titulo='La pintura y el Vivir Bien en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',2,
      'La pintura y el Vivir Bien en la comunidad',
      'Creación de obras pictóricas significativas para la comunidad en torno al Vivir Bien y la despatriarcalización.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Dialogamos sobre qué mensajes de Vivir Bien e igualdad podríamos transmitir con una obra pictórica para nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la PINTURA puede transmitir valores y mensajes a la comunidad; en torno al VIVIR BIEN y la DESPATRIARCALIZACIÓN, una obra puede promover la armonía, la igualdad entre mujeres y hombres y el respeto a la Madre Tierra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos en grupo una obra pictórica con un mensaje de Vivir Bien e igualdad para exponer en la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la pintura con mensaje? ¿Cómo transmití el valor? ¿Para qué sirve el arte en la comunidad? ¿Qué mensaje di? Comprendemos que el arte transforma. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Se compromete con los valores de igualdad y Vivir Bien a través del arte.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el papel de la pintura en la transmisión de valores comunitarios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una obra pictórica con un mensaje de Vivir Bien e igualdad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar por el Vivir Bien',
      'La pintura al servicio de la comunidad y el Vivir Bien.',
      'creativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La composición pictórica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2
      AND titulo='La composición pictórica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',2,
      'La composición pictórica',
      'Aplicación de los principios de composición para organizar los elementos de una obra pictórica.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos obras y descubrimos cómo la ubicación de los elementos, el peso visual y el punto focal guían la mirada. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la COMPOSICIÓN como la organización de los elementos en el espacio de la obra; principios como el EQUILIBRIO, el RITMO, el PUNTO FOCAL y la ley de tercios guían la mirada y dan armonía y sentido a la pintura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos bocetos de composición de una misma escena aplicando distintos principios y elegimos el más logrado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la composición? ¿Cómo guié la mirada? ¿Para qué sirven los principios? ¿Cuál apliqué? Comprendemos cómo se organiza una obra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Busca el equilibrio y la armonía en sus composiciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los principios de la composición pictórica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica principios de composición en bocetos de una escena.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Organizar la obra',
      'Principios de la composición pictórica.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las culturas Wancarani y Chiripa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3
      AND titulo='Las culturas Wancarani y Chiripa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',3,
      'Las culturas Wancarani y Chiripa',
      'Reconocimiento del arte de las culturas Wancarani y Chiripa como manifestaciones ancestrales del territorio.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos piezas de cerámica y escultura de Wancarani y Chiripa y comentamos qué formas y motivos reconocemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que las culturas WANCARANI y CHIRIPA fueron sociedades tempranas del altiplano; dejaron cerámica, cabezas líticas y figuras que expresan su vínculo con la naturaleza y su organización, antecedentes del arte de Tiwanaku. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una reproducción o ficha ilustrada de una pieza de Wancarani o Chiripa con su significado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estas culturas? ¿Cómo era su arte? ¿Para qué sirve conocerlas? ¿Qué me sorprendió? Valoramos el arte ancestral de nuestro territorio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora el legado artístico de las culturas ancestrales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte de las culturas Wancarani y Chiripa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Reproduce o documenta una pieza de estas culturas y su significado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las primeras culturas',
      'El arte de las culturas Wancarani y Chiripa.',
      'cultural',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El arte de Tiwanaku y Uru Chipaya
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3
      AND titulo='El arte de Tiwanaku y Uru Chipaya';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',3,
      'El arte de Tiwanaku y Uru Chipaya',
      'Reconocimiento del arte de Tiwanaku y de la cultura Uru Chipaya y de su valor patrimonial.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos la Puerta del Sol, la cerámica y los textiles de Tiwanaku y Uru Chipaya, e identificamos sus formas y símbolos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que TIWANAKU alcanzó un arte monumental en piedra, cerámica y metal con gran simbolismo, y que los URU CHIPAYA conservan expresiones textiles y constructivas singulares; ambos son patrimonio cultural que debemos conocer y proteger. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una reproducción de un motivo de Tiwanaku o Uru Chipaya con una ficha de su significado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de este arte? ¿Cómo reproduje el motivo? ¿Para qué sirve protegerlo? ¿Qué me impresionó? Sentimos orgullo por el arte de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Se identifica con el patrimonio artístico de su territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte de Tiwanaku y Uru Chipaya y su valor patrimonial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Reproduce un motivo de estas culturas y explica su significado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El arte del altiplano',
      'El arte de Tiwanaku y Uru Chipaya.',
      'cultural',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El muralismo y las interpretaciones sociales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3
      AND titulo='El muralismo y las interpretaciones sociales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',3,
      'El muralismo y las interpretaciones sociales',
      'Comprensión del muralismo y de la pintura como medio de interpretación social en el siglo XX.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos murales y pinturas sociales del siglo XX e interpretamos qué realidad denuncian o reivindican. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que en el SIGLO XX la pintura, y en especial el MURALISMO, se convirtió en un medio de INTERPRETACIÓN SOCIAL: retrató las luchas de clases, el trabajo y la identidad de los pueblos, llevando el arte a los espacios públicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un boceto de mural con un mensaje social sobre nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del muralismo? ¿Cómo interpreta la realidad? ¿Para qué sirve el arte público? ¿Qué mensaje elegí? Comprendemos que el arte también es voz social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Reflexiona sobre la realidad social y la expresa con el arte.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el muralismo y la interpretación social en el arte del siglo XX.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un boceto de mural con un mensaje social.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El arte que denuncia',
      'El muralismo y la interpretación social en el arte.',
      'cultural',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El hilorama: técnica y proceso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3
      AND titulo='El hilorama: técnica y proceso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',3,
      'El hilorama: técnica y proceso',
      'Aplicación de la técnica del hilorama para crear composiciones con hilos y clavos.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Trazamos un diseño sobre una base, colocamos los clavos o puntos guía y tensamos los hilos formando la figura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el HILORAMA como la técnica que crea imágenes tensando hilos entre puntos fijos sobre una base; el trazado previo, la ubicación de los puntos y la tensión y el color de los hilos determinan la figura y el efecto geométrico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un hilorama con un motivo geométrico o cultural de nuestra elección. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del hilorama? ¿Cómo tensé los hilos? ¿Para qué sirve el trazado previo? ¿Qué me costó? Comprendemos una técnica que une geometría y color. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con paciencia, orden y precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la técnica y el proceso del hilorama.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea un hilorama con un motivo geométrico o cultural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar con hilos',
      'La técnica del hilorama.',
      'creativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El diseño de estampados
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3
      AND titulo='El diseño de estampados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',3,
      'El diseño de estampados',
      'Aplicación de técnicas de estampado para reproducir un motivo sobre distintos soportes.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Diseñamos un motivo, lo calamos en un soporte blando y lo estampamos repetidamente sobre papel o tela. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el ESTAMPADO como la técnica que reproduce un motivo mediante una matriz o plantilla; se diseña el motivo, se cala o talla en un soporte blando y se aplica pintura para repetirlo sobre papel, tela u otros soportes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una plantilla calada y estampamos con ella un patrón sobre papel o tela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del estampado? ¿Cómo calé el motivo? ¿Para qué sirve la matriz? ¿Qué me costó? Comprendemos la reproducción de un diseño. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con cuidado y aprovecha los recursos disponibles.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas y procesos del diseño de estampados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una plantilla calada y estampa un patrón con ella.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Repetir un motivo',
      'Técnicas y procesos del diseño de estampados.',
      'productiva',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El bajo, medio y alto relieve
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3
      AND titulo='El bajo, medio y alto relieve';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',3,
      'El bajo, medio y alto relieve',
      'Reconocimiento de los tipos de relieve escultórico y su aplicación en materiales blandos.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Comparamos ejemplos de relieve y comprobamos cuánto sobresale la figura del fondo en cada tipo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el RELIEVE como la escultura adherida a un fondo: en el BAJORRELIEVE la figura sobresale poco, en el MEDIORRELIEVE hasta la mitad y en el ALTORRELIEVE casi se separa del fondo; se trabaja retirando o añadiendo material. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un relieve en material blando eligiendo uno de los tres tipos y un motivo cultural. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de los relieves? ¿Cómo logré que sobresaliera la figura? ¿Para qué sirve distinguirlos? ¿Cuál elegí? Comprendemos la escultura en relieve. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con dedicación y sentido del volumen.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los tipos de relieve escultórico y su aplicación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea un relieve en material blando con un motivo cultural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Formas que sobresalen',
      'El bajo, medio y alto relieve escultórico.',
      'creativa',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El tallado en materiales blandos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3
      AND titulo='El tallado en materiales blandos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',3,
      'El tallado en materiales blandos',
      'Aplicación del tallado en materiales blandos para crear formas por sustracción.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Dibujamos el contorno sobre un bloque blando y retiramos el material sobrante con cuidado hasta lograr la forma. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el TALLADO como la técnica escultórica que crea una forma retirando material de un bloque; en MATERIALES BLANDOS, como el jabón, la madera balsa o la arcilla firme, se trabaja del contorno al detalle con herramientas seguras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pieza tallada en un material blando con una forma vinculada a nuestra cultura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del tallado? ¿Cómo retiré el material? ¿Para qué sirve trabajar del general al detalle? ¿Qué me costó? Comprendemos la escultura por sustracción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con seguridad, paciencia y precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la técnica del tallado en materiales blandos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una pieza tallada con un motivo cultural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Esculpir quitando',
      'El tallado en materiales blandos.',
      'creativa',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La exposición de arte del segundo año
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3
      AND titulo='La exposición de arte del segundo año';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','2°',3,
      'La exposición de arte del segundo año',
      'Organización de una exposición que reúne y presenta las obras del año.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Seleccionamos y rotulamos nuestras obras del año y planificamos su exhibición en el espacio de la escuela. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la EXPOSICIÓN presenta al público las obras del año; requiere seleccionar los trabajos, rotularlos con título y técnica, ordenarlos con criterio y preparar un recorrido para los visitantes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Montamos la exposición del curso con las obras del año, sus fichas y un recorrido para la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al exponer? ¿Cómo seleccioné mis obras? ¿Para qué sirve mostrarlas? ¿Qué mejoraría? Celebramos el trabajo artístico del año. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora su producción y la comparte con orgullo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la organización de una exposición de arte.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Organiza y monta una exposición con las obras del año.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Compartimos nuestro arte',
      'Organización de una exposición de arte.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

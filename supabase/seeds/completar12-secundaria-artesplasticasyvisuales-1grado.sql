-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Artes Plásticas y Visuales · 1° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 1er año de escolaridad, Artes Plásticas y Visuales, Educación Secundaria Comunitaria Productiva (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Las subáreas de las artes plásticas y visuales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1
      AND titulo='Las subáreas de las artes plásticas y visuales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',1,
      'Las subáreas de las artes plásticas y visuales',
      'Reconocimiento de las subáreas de las artes plásticas y visuales y de su campo de expresión.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos ejemplos de obras de distintas subáreas y las agrupamos según sean dibujo, pintura, modelado o diseño. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos las SUBÁREAS de las artes plásticas y visuales: el DIBUJO TÉCNICO y ARTÍSTICO, la PINTURA, la HISTORIA DEL ARTE, el MODELADO, el DISEÑO GRÁFICO, los TEXTILES y otras expresiones; cada una tiene sus técnicas, materiales y lenguaje propio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un mapa de las subáreas de las artes plásticas con un ejemplo y los materiales característicos de cada una. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de las subáreas? ¿Cómo las distinguí? ¿Para qué sirve conocerlas? ¿Cuál me atrae? Comprendemos la amplitud de las artes plásticas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Muestra interés por las distintas formas de expresión artística.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las subáreas de las artes plásticas y visuales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Clasifica obras y materiales según la subárea a la que pertenecen.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas formas de crear',
      'Subáreas de las artes plásticas y visuales.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las técnicas de estudio y el glosario artístico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1
      AND titulo='Las técnicas de estudio y el glosario artístico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',1,
      'Las técnicas de estudio y el glosario artístico',
      'Aplicación de técnicas de estudio y elaboración de un glosario para investigar el lenguaje de las artes plásticas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Buscamos el significado de términos artísticos que desconocemos y los organizamos en un glosario personal ilustrado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que las TÉCNICAS DE ESTUDIO, como el subrayado, el esquema y la investigación, ayudan a comprender el arte, y el GLOSARIO reúne los términos propios del área con su significado, para expresarnos con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el glosario artístico del curso con veinte términos, su definición y una imagen de referencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí a estudiar el arte? ¿Cómo armé mi glosario? ¿Para qué sirve? ¿Qué término desconocía? Comprendemos que el arte también tiene su lenguaje. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Organiza su estudio con método y valora el vocabulario del área.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas de estudio y la utilidad del glosario artístico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un glosario ilustrado con los términos de las artes plásticas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las palabras del arte',
      'Técnicas de estudio y glosario de las artes plásticas.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El diseño de monogramas: letras y símbolos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1
      AND titulo='El diseño de monogramas: letras y símbolos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',1,
      'El diseño de monogramas: letras y símbolos',
      'Diseño de monogramas combinando letras y símbolos con sentido de composición e identidad.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos monogramas de marcas e instituciones y descubrimos cómo combinan letras y símbolos para representar una identidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el MONOGRAMA como el diseño que entrelaza letras y símbolos para representar un nombre o una identidad; se cuidan la legibilidad, el equilibrio y la originalidad, y se emplea en firmas, marcas y sellos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Diseñamos nuestro monograma personal combinando nuestras iniciales con un símbolo que nos represente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del monograma? ¿Cómo combiné letras y símbolos? ¿Para qué sirve? ¿Qué representa el mío? Comprendemos cómo el diseño construye identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Expresa su identidad con creatividad y cuidado estético.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el diseño de monogramas con letras y símbolos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña un monograma personal con sentido de composición.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi sello personal',
      'Diseño de monogramas con letras y símbolos.',
      'creativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La rotulación de letras y números
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1
      AND titulo='La rotulación de letras y números';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',1,
      'La rotulación de letras y números',
      'Aplicación de las técnicas de rotulación de letras y números rectos e inclinados con proporción y uniformidad.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Practicamos el trazado de letras y números siguiendo una cuadrícula guía, cuidando su altura y su inclinación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la ROTULACIÓN como el trazado uniforme de letras y números para el dibujo técnico; pueden ser RECTOS o INCLINADOS, y requieren proporción constante, igual altura y separación regular para lograr claridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una lámina de rotulación con el abecedario y los números en su forma recta e inclinada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la rotulación? ¿Cómo cuidé la proporción? ¿Para qué sirve? ¿Cuál me costó? Comprendemos que el dibujo técnico exige precisión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con precisión, orden y paciencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas de rotulación de letras y números.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Rotula letras y números rectos e inclinados con uniformidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Escribir con trazo firme',
      'Rotulación de letras y números rectos e inclinados.',
      'productiva',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los materiales e instrumentos del dibujo técnico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1
      AND titulo='Los materiales e instrumentos del dibujo técnico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',1,
      'Los materiales e instrumentos del dibujo técnico',
      'Reconocimiento y uso adecuado de los materiales e instrumentos del dibujo técnico.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Identificamos y usamos la regla, la escuadra, el compás y el transportador, y descubrimos para qué sirve cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos los INSTRUMENTOS DEL DIBUJO TÉCNICO: la REGLA y las ESCUADRAS trazan líneas rectas y paralelas, el COMPÁS traza circunferencias, el TRANSPORTADOR mide ángulos y los lápices de distinta dureza dan distintos trazos; su buen uso asegura la precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una lámina con trazados básicos empleando cada instrumento del dibujo técnico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de los instrumentos? ¿Cómo usé cada uno? ¿Para qué sirven? ¿Cuál me costó? Comprendemos que cada herramienta tiene su función. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Cuida sus instrumentos y los usa correctamente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el uso de los materiales e instrumentos del dibujo técnico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Emplea los instrumentos del dibujo técnico en trazados básicos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las herramientas del trazo',
      'Materiales e instrumentos del dibujo técnico.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La línea: clasificación y tipos de trazado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1
      AND titulo='La línea: clasificación y tipos de trazado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',1,
      'La línea: clasificación y tipos de trazado',
      'Reconocimiento de la línea como elemento fundamental del dibujo y de sus clases y tipos de trazado.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Trazamos líneas rectas, curvas, quebradas y mixtas, y observamos qué sensación transmite cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la LÍNEA como el elemento básico del dibujo; se clasifica en RECTA, CURVA, QUEBRADA y MIXTA, y por su posición en horizontal, vertical, diagonal; cada tipo de trazado expresa movimiento, calma o tensión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una composición abstracta empleando los distintos tipos de línea y su expresividad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la línea? ¿Cómo la clasifiqué? ¿Para qué sirve su expresividad? ¿Cuál me gustó? Comprendemos que la línea es la base del dibujo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Explora las posibilidades expresivas de la línea con creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la clasificación de la línea y sus tipos de trazado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea composiciones empleando los distintos tipos de línea.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La base de todo dibujo',
      'La línea, su clasificación y tipos de trazado.',
      'creativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los ángulos y su aplicación en objetos cotidianos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1
      AND titulo='Los ángulos y su aplicación en objetos cotidianos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',1,
      'Los ángulos y su aplicación en objetos cotidianos',
      'Reconocimiento de los ángulos, su clasificación y su presencia en los objetos de la vida diaria.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Buscamos ángulos en los objetos del aula y del entorno y los clasificamos según su abertura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos los ÁNGULOS como la abertura entre dos líneas que parten de un punto; se clasifican en AGUDO, RECTO, OBTUSO y LLANO; están presentes en el diseño de muebles, edificios y objetos, donde cumplen una función estética y estructural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una lámina que identifique y clasifique los ángulos hallados en cinco objetos de nuestro entorno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de los ángulos? ¿Cómo los clasifiqué? ¿Para qué sirven en el diseño? ¿Cuál me costó? Comprendemos la geometría presente en los objetos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa su entorno con mirada analítica y estética.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la clasificación de los ángulos y su aplicación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Identifica y clasifica ángulos en objetos de la vida diaria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los ángulos que nos rodean',
      'Clasificación de los ángulos y su aplicación.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El punto, el plano y el volumen en la expresión
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1
      AND titulo='El punto, el plano y el volumen en la expresión';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',1,
      'El punto, el plano y el volumen en la expresión',
      'Reconocimiento del punto, el plano y el volumen como elementos que construyen la forma en el dibujo.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Creamos formas partiendo de puntos, luego de planos, y les damos sensación de volumen con el sombreado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que el PUNTO es la unidad mínima de la que parte todo, el PLANO es una superficie de dos dimensiones y el VOLUMEN aporta la sensación de tres dimensiones mediante la luz y la sombra; su combinación construye la forma. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una composición que parta del punto y logre sensación de volumen mediante el sombreado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estos elementos? ¿Cómo logré el volumen? ¿Para qué sirven? ¿Qué me costó? Comprendemos cómo se construye la forma en el dibujo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Experimenta con los elementos de la forma con paciencia y creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el punto, el plano y el volumen como elementos de la forma.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea composiciones que combinan punto, plano y volumen.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la idea a la forma',
      'El punto, el plano y el volumen en el dibujo.',
      'creativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Introducción al diseño gráfico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2
      AND titulo='Introducción al diseño gráfico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',2,
      'Introducción al diseño gráfico',
      'Comprensión del diseño gráfico como comunicación visual y de su presencia en la vida cotidiana.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos logotipos, afiches y empaques de nuestro entorno y descubrimos qué mensaje transmite cada uno y cómo lo hace. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el DISEÑO GRÁFICO como la disciplina que comunica ideas y mensajes mediante imágenes, tipografía y color; está presente en logotipos, afiches, empaques y medios digitales, y orienta procesos productivos y culturales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un análisis de tres piezas de diseño gráfico de nuestro entorno, con su mensaje y sus recursos visuales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del diseño gráfico? ¿Cómo comunica? ¿Para qué sirve? ¿Cuál me llamó la atención? Comprendemos que el diseño nos rodea. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa con sentido crítico los mensajes visuales de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el diseño gráfico como comunicación visual.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Analiza piezas de diseño gráfico y sus recursos comunicativos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comunicar con imágenes',
      'El diseño gráfico como comunicación visual.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las herramientas digitales del diseño gráfico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2
      AND titulo='Las herramientas digitales del diseño gráfico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',2,
      'Las herramientas digitales del diseño gráfico',
      'Reconocimiento y uso básico de las herramientas digitales del diseño gráfico según el contexto.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Exploramos una herramienta digital de diseño y creamos una composición sencilla combinando formas, texto y color. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos las HERRAMIENTAS DIGITALES del diseño gráfico como los programas y aplicaciones que permiten crear y editar imágenes, combinar tipografías y colores, y producir piezas visuales; su elección depende del contexto y de los recursos disponibles. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos con una herramienta digital una pieza sencilla, como un afiche o un logotipo, y la compartimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de las herramientas digitales? ¿Cómo las usé? ¿Para qué sirven? ¿Qué me costó? Comprendemos que la tecnología amplía la creación visual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Usa las herramientas digitales con responsabilidad y creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el uso básico de las herramientas digitales del diseño gráfico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una pieza de diseño sencilla con una herramienta digital.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diseñar con la computadora',
      'Herramientas digitales del diseño gráfico.',
      'productiva',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los materiales e instrumentos del dibujo artístico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2
      AND titulo='Los materiales e instrumentos del dibujo artístico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',2,
      'Los materiales e instrumentos del dibujo artístico',
      'Reconocimiento y uso de los materiales e instrumentos propios del dibujo artístico.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Probamos distintos lápices, carboncillos y difuminos, y observamos qué trazo y qué efecto produce cada material. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos los MATERIALES DEL DIBUJO ARTÍSTICO: los LÁPICES de distinta dureza, el CARBONCILLO, la SANGUINA, la TINTA y el DIFUMINO; cada uno ofrece trazos, texturas y valores distintos que el artista elige según su intención. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una muestra de trazos y valores con al menos tres materiales del dibujo artístico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estos materiales? ¿Cómo los usé? ¿Para qué sirven? ¿Cuál prefiero? Comprendemos que cada material tiene su expresión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Explora los materiales artísticos con curiosidad y cuidado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los materiales e instrumentos del dibujo artístico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Emplea distintos materiales del dibujo artístico en muestras de trazo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los medios del artista',
      'Materiales e instrumentos del dibujo artístico.',
      'productiva',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El proceso del dibujo: boceto, croquis y acabado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2
      AND titulo='El proceso del dibujo: boceto, croquis y acabado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',2,
      'El proceso del dibujo: boceto, croquis y acabado',
      'Aplicación de las etapas del proceso del dibujo, desde el boceto hasta el dibujo acabado.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Realizamos un mismo dibujo en tres etapas, primero el boceto, luego el croquis y por último el acabado, comparando cada avance. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos las ETAPAS DEL DIBUJO: el BOCETO es el primer trazo de la idea, el CROQUIS define las proporciones y la estructura, y el DIBUJO ACABADO refina los detalles, las luces y las sombras; cada etapa prepara la siguiente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos un dibujo de un objeto del entorno mostrando sus tres etapas: boceto, croquis y acabado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del proceso del dibujo? ¿Cómo avancé por etapas? ¿Para qué sirve el boceto? ¿Qué me costó? Comprendemos que dibujar es un proceso ordenado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja por etapas con paciencia y constancia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las etapas del proceso del dibujo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Desarrolla un dibujo aplicando el boceto, el croquis y el acabado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del primer trazo a la obra',
      'Etapas del proceso del dibujo.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La simetría, la asimetría y el encaje
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2
      AND titulo='La simetría, la asimetría y el encaje';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',2,
      'La simetría, la asimetría y el encaje',
      'Aplicación de la simetría, la asimetría y el encaje para organizar la composición del dibujo.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Analizamos dibujos simétricos y asimétricos y comprobamos cómo el encaje ayuda a ubicar las formas antes de dibujarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la SIMETRÍA como la correspondencia de las partes respecto a un eje, la ASIMETRÍA como el equilibrio sin repetición exacta, y el ENCAJE como el trazado de las formas básicas que sitúan el dibujo en el espacio con proporción. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos dos composiciones, una simétrica y una asimétrica, aplicando el encaje previo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de estos recursos? ¿Cómo usé el encaje? ¿Para qué sirven? ¿Cuál me costó? Comprendemos cómo se equilibra una composición. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Busca el equilibrio y la armonía en sus composiciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la simetría, la asimetría y el encaje en la composición.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica el encaje y el equilibrio en composiciones simétricas y asimétricas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Equilibrar la composición',
      'Simetría, asimetría y encaje en el dibujo.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La proporción en el dibujo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2
      AND titulo='La proporción en el dibujo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',2,
      'La proporción en el dibujo',
      'Aplicación de la proporción para representar las formas con relaciones de tamaño correctas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Medimos y comparamos las partes de un objeto o del cuerpo y comprobamos las relaciones de tamaño entre ellas antes de dibujarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la PROPORCIÓN como la relación de tamaño entre las partes de una forma y con el todo; respetarla logra representaciones creíbles, y en la figura humana se usan cánones de medida como referencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos el dibujo de un objeto o figura respetando las proporciones observadas mediante la medición. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la proporción? ¿Cómo la medí? ¿Para qué sirve? ¿Qué me costó? Comprendemos que la proporción da veracidad al dibujo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Observa y mide con atención antes de representar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la proporción y su papel en la representación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Representa formas respetando sus proporciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las medidas justas',
      'La proporción en la representación del dibujo.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El disco cromático y la clasificación del color
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2
      AND titulo='El disco cromático y la clasificación del color';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',2,
      'El disco cromático y la clasificación del color',
      'Comprensión del disco cromático y de la clasificación de los colores primarios, secundarios y terciarios.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Mezclamos los colores primarios para obtener los secundarios y ordenamos los resultados en un disco cromático. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la TEORÍA DEL COLOR: los PRIMARIOS son el rojo, el amarillo y el azul, de su mezcla surgen los SECUNDARIOS, y de estos con los primarios los TERCIARIOS; el DISCO CROMÁTICO los ordena y muestra los colores cálidos, fríos y complementarios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos nuestro disco cromático con los colores primarios, secundarios y terciarios obtenidos por mezcla. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del color? ¿Cómo obtuve los secundarios? ¿Para qué sirve el disco cromático? ¿Qué me sorprendió? Comprendemos cómo se organizan los colores. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Explora la mezcla del color con interés y precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el disco cromático y la clasificación de los colores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un disco cromático con colores obtenidos por mezcla.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El orden de los colores',
      'El disco cromático y la clasificación del color.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las expresiones pictóricas con lápices de color
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2
      AND titulo='Las expresiones pictóricas con lápices de color';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',2,
      'Las expresiones pictóricas con lápices de color',
      'Aplicación de técnicas con lápices de color para crear valores, degradados y mezclas.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Practicamos el degradado, la superposición y la mezcla de lápices de color, y observamos los efectos que producen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos las TÉCNICAS CON LÁPICES DE COLOR: la presión gradúa la intensidad, la SUPERPOSICIÓN crea nuevos colores, el DEGRADADO logra transiciones suaves y el trazo direccional da textura; permiten obras detalladas y expresivas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una lámina con degradados y mezclas de lápices de color y una pequeña composición aplicando las técnicas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de los lápices de color? ¿Cómo logré las mezclas? ¿Para qué sirven las técnicas? ¿Cuál me gustó? Comprendemos la riqueza de este medio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Desarrolla su expresión con dedicación y sensibilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende las técnicas de expresión con lápices de color.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Aplica degradados y mezclas con lápices de color en una composición.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pintar con lápices',
      'Técnicas de expresión con lápices de color.',
      'creativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La historia del arte: una introducción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3
      AND titulo='La historia del arte: una introducción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',3,
      'La historia del arte: una introducción',
      'Comprensión de la historia del arte como el estudio de la evolución de las expresiones artísticas de la humanidad.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos obras de distintas épocas y las ordenamos en una línea de tiempo según su antigüedad y sus características. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la HISTORIA DEL ARTE como el estudio de las expresiones artísticas a lo largo del tiempo; cada época, desde la prehistoria hasta hoy, refleja las creencias, la técnica y la vida de las sociedades que la produjeron. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una línea de tiempo introductoria de la historia del arte con una obra representativa de cada gran período. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí de la historia del arte? ¿Cómo ordené las obras? ¿Para qué sirve estudiarla? ¿Qué me sorprendió? Comprendemos que el arte cuenta la historia humana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Aprecia el arte como testimonio de la historia de la humanidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la historia del arte y su valor como testimonio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Construye una línea de tiempo introductoria de la historia del arte.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El arte a través del tiempo',
      'Introducción a la historia del arte.',
      'investigativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El arte rupestre y su valor patrimonial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3
      AND titulo='El arte rupestre y su valor patrimonial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',3,
      'El arte rupestre y su valor patrimonial',
      'Reconocimiento del arte rupestre de Bolivia y de su valor como patrimonio cultural.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Observamos imágenes de arte rupestre de Bolivia, como el de Vallegrande o Calacala, y comentamos qué representan y qué nos dicen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el ARTE RUPESTRE como las pinturas y grabados que los pueblos antiguos dejaron en rocas y cuevas; en Bolivia constituye un PATRIMONIO CULTURAL que debemos conocer, respetar y proteger, pues es testimonio de nuestros ancestros. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una reproducción de un motivo del arte rupestre boliviano con una ficha sobre su ubicación y significado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del arte rupestre? ¿Cómo lo reproduje? ¿Para qué sirve protegerlo? ¿Qué me impresionó? Valoramos el patrimonio artístico de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora y protege el patrimonio artístico de su país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el arte rupestre boliviano y su valor patrimonial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Reproduce un motivo rupestre y explica su valor cultural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El arte de nuestros ancestros',
      'El arte rupestre boliviano y su valor patrimonial.',
      'cultural',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El grabado y la técnica del esgrafiado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3
      AND titulo='El grabado y la técnica del esgrafiado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',3,
      'El grabado y la técnica del esgrafiado',
      'Comprensión del grabado como técnica de reproducción y aplicación del esgrafiado.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Preparamos una superficie cubierta con capas de color y raspamos para descubrir las capas inferiores, formando un dibujo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el GRABADO como la técnica que permite reproducir una imagen a partir de una matriz; el ESGRAFIADO consiste en raspar una capa superficial para dejar ver el color o el material que está debajo, creando líneas y texturas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una obra de esgrafiado con un motivo de nuestra cultura raspando las capas de color. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del esgrafiado? ¿Cómo raspé las capas? ¿Para qué sirve el grabado? ¿Qué me costó? Comprendemos una técnica que crea quitando material. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Experimenta con nuevas técnicas con cuidado y creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende el grabado y la técnica del esgrafiado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una obra de esgrafiado con un motivo cultural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar quitando',
      'El grabado y la técnica del esgrafiado.',
      'creativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La introducción al modelado: materiales y técnicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3
      AND titulo='La introducción al modelado: materiales y técnicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',3,
      'La introducción al modelado: materiales y técnicas',
      'Reconocimiento de los materiales y las técnicas básicas del modelado como expresión tridimensional.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Manipulamos distintos materiales moldeables y descubrimos cómo se comportan al presionar, estirar y unir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el MODELADO como la creación de formas tridimensionales con materiales moldeables como la arcilla, la plastilina o la masa; sus TÉCNICAS básicas son el pellizco, el rollo y la placa, que permiten construir volúmenes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pieza sencilla aplicando las técnicas del pellizco, el rollo y la placa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del modelado? ¿Cómo apliqué las técnicas? ¿Para qué sirven? ¿Cuál me gustó? Comprendemos cómo se crean formas tridimensionales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con los materiales de forma cuidadosa y creativa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende los materiales y las técnicas básicas del modelado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una pieza aplicando las técnicas básicas del modelado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dar forma con las manos',
      'Materiales y técnicas básicas del modelado.',
      'productiva',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El modelado en plastilina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3
      AND titulo='El modelado en plastilina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',3,
      'El modelado en plastilina',
      'Aplicación del modelado en plastilina para representar figuras con volumen y detalle.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Modelamos una figura en plastilina partiendo de formas básicas y añadiendo los detalles poco a poco. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el MODELADO EN PLASTILINA como una técnica accesible para representar figuras con volumen; se parte de formas geométricas básicas, se unen las partes y se añaden los detalles y las texturas con las manos y herramientas sencillas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una figura en plastilina de un elemento de nuestra cultura, cuidando el volumen y los detalles. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del modelado en plastilina? ¿Cómo construí la figura? ¿Para qué sirven las formas básicas? ¿Qué me costó? Comprendemos cómo dar volumen a una idea. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Desarrolla su creatividad con dedicación y cuidado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la técnica del modelado en plastilina.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Modela una figura con volumen y detalle en plastilina.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Figuras que cobran forma',
      'El modelado en plastilina.',
      'creativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El tallado en jabón
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3
      AND titulo='El tallado en jabón';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',3,
      'El tallado en jabón',
      'Aplicación de la técnica del tallado en jabón para crear formas por sustracción de material.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Dibujamos un contorno sobre una barra de jabón y retiramos con cuidado el material sobrante hasta obtener la forma deseada. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos el TALLADO como la técnica que crea una forma retirando material de un bloque; el JABÓN, por su blandura, es ideal para iniciarse; se trabaja del contorno general al detalle, con herramientas seguras y mucho cuidado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pieza tallada en jabón con una forma sencilla de nuestra elección. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del tallado? ¿Cómo retiré el material? ¿Para qué sirve trabajar del general al detalle? ¿Qué me costó? Comprendemos la escultura por sustracción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con seguridad, paciencia y precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la técnica del tallado en jabón por sustracción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Talla una pieza sencilla en jabón trabajando del contorno al detalle.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Quitar para crear',
      'El tallado en jabón.',
      'creativa',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El tallado en vela
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3
      AND titulo='El tallado en vela';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',3,
      'El tallado en vela',
      'Aplicación de la técnica del tallado y modelado en cera para crear formas volumétricas.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Ablandamos la cera y experimentamos cómo se puede tallar y modelar para darle forma, cuidando la seguridad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos que la CERA de las velas puede TALLARSE cuando está firme y MODELARSE cuando se ablanda; permite crear formas volumétricas y objetos decorativos; se trabaja con paciencia y precaución por la fragilidad del material. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Elaboramos una pieza tallada o modelada en cera con una forma sencilla y decorativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí del trabajo en cera? ¿Cómo la tallé o modelé? ¿Para qué sirve? ¿Qué me costó? Comprendemos las posibilidades de un nuevo material. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Explora nuevos materiales con cuidado y creatividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la técnica del tallado y modelado en cera.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una pieza volumétrica tallando o modelando cera.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Modelar la cera',
      'El tallado y modelado en vela.',
      'creativa',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La exposición artística del curso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3
      AND titulo='La exposición artística del curso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Artes Plásticas y Visuales','1°',3,
      'La exposición artística del curso',
      'Organización y montaje de una exposición que reúne las obras producidas durante el año.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Práctica','Seleccionamos nuestras mejores obras del año y planificamos en grupo cómo exhibirlas en el espacio de la escuela. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Teoría','Explicamos la EXPOSICIÓN ARTÍSTICA como la presentación pública de las obras; requiere seleccionar los trabajos, rotularlos con su título y técnica, ordenarlos con criterio en el espacio y cuidar la iluminación y la circulación de los visitantes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Producción','Montamos la exposición de arte del curso con las obras del año, sus fichas y un recorrido para la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Artes Plásticas y Visuales','Valoración','¿Qué aprendí al exponer? ¿Cómo seleccioné mis obras? ¿Para qué sirve mostrarlas? ¿Qué mejoraría? Celebramos y compartimos el trabajo artístico del año. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SER','Valora su producción y la de sus compañeros y la comparte con orgullo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','SABER','Comprende la organización y el montaje de una exposición artística.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Artes Plásticas y Visuales','HACER','Organiza y monta una exposición con las obras producidas en el año.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mostramos lo que creamos',
      'Organización y montaje de una exposición artística.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

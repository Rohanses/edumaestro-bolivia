-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Física · 3° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Física, 3° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Las cifras significativas y el redondeo en la medición
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=1
      AND titulo='Las cifras significativas y el redondeo en la medición';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',1,
      'Las cifras significativas y el redondeo en la medición',
      'Aborda las cifras significativas como los dígitos que aportan información real de una medida y las reglas de redondeo. Enseña a expresar resultados según la precisión del instrumento de medición.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de medir en la feria (la harina en la balanza, la estatura con la cinta métrica, la fiebre en el termómetro) y contamos cuántos dígitos de cada medida son confiables. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las CIFRAS SIGNIFICATIVAS: los dígitos con significado, la posición del cero y las reglas de redondeo, para expresar cada medida según la precisión del instrumento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en parejas una ficha redondeando medidas del contexto a las cifras correctas y elaboramos un cartel de reglas que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre las cifras significativas? ¿Cómo lo aprendí? ¿Para qué me sirve al medir con honestidad? ¿Qué dificultades tuve al redondear? Comprendemos que informar más dígitos de los medidos es engañar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actúa con honestidad al informar solo los dígitos que su instrumento permite medir.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las cifras significativas y las reglas de redondeo de una medida.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Determina las cifras significativas y redondea correctamente los resultados de una medición.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada dígito de una medida dice cuánto sabemos.',
      'Las cifras significativas revelan la precisión de lo que medimos.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La notación científica para números grandes y pequeños
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=1
      AND titulo='La notación científica para números grandes y pequeños';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',1,
      'La notación científica para números grandes y pequeños',
      'Presenta la notación científica para escribir cantidades muy grandes o muy pequeñas como un entero seguido de decimales por una potencia de diez. Facilita el manejo de datos del cosmos y del mundo microscópico.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de comparar magnitudes extremas (el radio de la Tierra, la distancia a la Luna, el tamaño de una bacteria) y notamos lo incómodo de escribirlas con tantos ceros. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la NOTACIÓN CIENTÍFICA: un entero seguido de decimales por una potencia de diez, con exponente positivo o negativo, para escribir números muy grandes o muy pequeños. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Convertimos en grupos cantidades del contexto a notación científica y elaboramos un afiche comparativo de tamaños del universo que compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la notación científica? ¿Cómo lo aprendí? ¿Para qué me sirve en la ciencia? ¿Qué dificultades tuve con los exponentes? Reconocemos que una potencia de diez encierra mucha información. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra orden y rigor al escribir cantidades muy grandes o muy pequeñas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la notación científica y el uso de potencias de diez.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Expresa números grandes y pequeños en notación científica desplazando la coma decimal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del radio de la Tierra al tamaño de una bacteria.',
      'Con potencias de diez escribimos lo inmenso y lo diminuto.',
      'creativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las operaciones con notación científica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=1
      AND titulo='Las operaciones con notación científica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',1,
      'Las operaciones con notación científica',
      'Desarrolla la suma, resta, multiplicación y división de cantidades en notación científica y las propiedades de los exponentes. Permite operar con datos físicos de escalas muy distintas.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de cálculos con datos reales (la masa de varios granos, la distancia que recorre la luz en segundos, la población de Bolivia) y buscamos cómo operarlos sin equivocarnos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las OPERACIONES CON NOTACIÓN CIENTÍFICA: la suma y resta con igual exponente, la multiplicación y división y las propiedades de los exponentes, para calcular con datos de toda escala. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en parejas problemas del contexto con la calculadora, verificamos los exponentes y armamos un cuadernillo de ejercicios resueltos para la clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí al operar en notación científica? ¿Cómo lo aprendí? ¿Para qué me sirve en los cálculos? ¿Qué dificultades tuve con las potencias? Valoramos el orden numérico para no equivocarnos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Demuestra perseverancia y cuidado al operar con potencias de diez.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las operaciones y las propiedades de los exponentes en notación científica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Opera cantidades en notación científica aplicando las propiedades de los exponentes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Calcular con lo inmenso y lo diminuto.',
      'Sumamos, multiplicamos y dividimos potencias de diez.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las magnitudes fundamentales y derivadas del Sistema Internacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=1
      AND titulo='Las magnitudes fundamentales y derivadas del Sistema Internacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',1,
      'Las magnitudes fundamentales y derivadas del Sistema Internacional',
      'Estudia las magnitudes físicas fundamentales y derivadas y sus unidades en el Sistema Internacional. Permite describir y comunicar los fenómenos de manera cuantitativa y objetiva.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de mediciones del cuerpo y del aula (la estatura y la masa para el IMC, el tiempo de una carrera, el área del pizarrón) y anotamos qué magnitud y unidad usamos en cada caso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las MAGNITUDES FÍSICAS: las siete fundamentales del Sistema Internacional, sus unidades y las magnitudes derivadas, para describir los fenómenos de forma cuantitativa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos una tabla mural de magnitudes y unidades con ejemplos del contexto y la usamos para registrar medidas del aula ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de las magnitudes y unidades? ¿Cómo lo aprendí? ¿Para qué me sirve al medir? ¿Qué dificultades tuve al clasificarlas? Comprendemos que un lenguaje común de medida evita confusiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora un lenguaje común de medida para la comunidad científica y productiva.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las magnitudes fundamentales y derivadas del Sistema Internacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Clasifica magnitudes físicas y asigna sus unidades correspondientes del SI.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir el mundo con un lenguaje común.',
      'Siete magnitudes fundamentales describen toda la física.',
      'integrada',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La conversión de unidades y los prefijos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=1
      AND titulo='La conversión de unidades y los prefijos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',1,
      'La conversión de unidades y los prefijos',
      'Aborda los factores de conversión y los prefijos del Sistema Internacional para pasar de una unidad a otra. Previene errores en el trabajo técnico, comercial y científico.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de conversiones necesarias en el oficio (arrobas y quintales a kilogramos, litros a mililitros, kilómetros a metros) y comparamos los resultados al cambiar de unidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la CONVERSIÓN DE UNIDADES: los factores de conversión, los prefijos del Sistema Internacional y su manejo, para pasar de una unidad a otra sin cometer errores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en grupos conversiones de un caso productivo del contexto, elaboramos una tabla de equivalencias y la presentamos como guía para el taller y el mercado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí al convertir unidades? ¿Cómo lo aprendí? ¿Para qué me sirve en el comercio y la técnica? ¿Qué dificultades tuve con los prefijos? Comprendemos que un error de conversión puede costar caro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asume responsabilidad al convertir unidades en tareas productivas y comerciales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende los factores de conversión y los prefijos del Sistema Internacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Convierte cantidades entre unidades usando factores de conversión y prefijos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pasar de una unidad a otra sin errores.',
      'Los factores de conversión traducen entre unidades.',
      'productiva',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El cálculo de perímetros, áreas y volúmenes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=1
      AND titulo='El cálculo de perímetros, áreas y volúmenes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',1,
      'El cálculo de perímetros, áreas y volúmenes',
      'Profundiza el cálculo de perímetros y áreas de figuras planas y volúmenes de cuerpos geométricos. Aplica la geometría a la construcción, la producción y la medición de terrenos.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de mediciones del entorno (el perímetro de la cancha, el área de un terreno de cultivo, el volumen de un turril de agua) y buscamos cómo calcular cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el CÁLCULO GEOMÉTRICO: los perímetros y áreas de figuras planas y los volúmenes de cuerpos, con sus fórmulas, para medir terrenos, superficies y capacidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos un espacio real de la unidad educativa, calculamos su perímetro, área y volumen y presentamos un plano a escala con los resultados al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del cálculo geométrico? ¿Cómo lo aprendí? ¿Para qué me sirve al construir y sembrar? ¿Qué dificultades tuve con las fórmulas? Reconocemos la utilidad de la geometría en la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Aprecia la utilidad de la geometría en las labores productivas de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las fórmulas de perímetro, área y volumen de figuras y cuerpos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula perímetros, áreas y volúmenes de espacios y objetos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La geometría que mide nuestro entorno.',
      'Contornos, superficies y capacidades del mundo real.',
      'creativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las mediciones y el tratamiento de errores en experiencias productivas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=1
      AND titulo='Las mediciones y el tratamiento de errores en experiencias productivas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',1,
      'Las mediciones y el tratamiento de errores en experiencias productivas',
      'Estudia los tipos de error, la incertidumbre y el promedio de varias medidas en las experiencias productivas. Forma para medir con criterio y comunicar resultados confiables.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de medir repetidamente un mismo objeto en el taller (el largo de una tabla, la masa de una fruta, el tiempo de un proceso) y notamos que los valores no coinciden. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las MEDICIONES Y ERRORES: el error absoluto y relativo, la incertidumbre y el promedio de varias medidas, para informar resultados productivos confiables. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos varias veces una magnitud, calculamos su promedio y su error y elaboramos un informe de laboratorio que socializamos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el error de medida? ¿Cómo lo aprendí? ¿Para qué me sirve en la producción? ¿Qué dificultades tuve al calcularlo? Valoramos que toda medida debe informarse con su margen. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actúa con rigor y honestidad al informar el error de sus mediciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende los tipos de error y la incertidumbre en una medición.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el promedio y el error de un conjunto de medidas experimentales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Toda medida tiene un margen de error.',
      'Medimos varias veces y estimamos la incertidumbre.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La trigonometría básica aplicada a la física
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=1
      AND titulo='La trigonometría básica aplicada a la física';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',1,
      'La trigonometría básica aplicada a la física',
      'Introduce las razones trigonométricas y el teorema de Pitágoras en triángulos rectángulos aplicados a situaciones físicas. Permite calcular distancias, alturas y ángulos inaccesibles.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de situaciones con ángulos del entorno (el tiro al arco en el fútbol callejero, la altura de un poste por su sombra, la inclinación de una rampa) y buscamos hallar lados y ángulos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la TRIGONOMETRÍA: el triángulo rectángulo, el teorema de Pitágoras y las razones seno, coseno y tangente, para calcular distancias, alturas y ángulos en la física. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en parejas problemas del contexto con un transportador y la calculadora, medimos una altura inaccesible y exponemos el procedimiento al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la trigonometría? ¿Cómo lo aprendí? ¿Para qué me sirve al medir alturas y distancias? ¿Qué dificultades tuve con las razones? Descubrimos que un triángulo resuelve problemas cotidianos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Disfruta y coopera al resolver situaciones con triángulos del entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las razones trigonométricas y el teorema de Pitágoras.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula lados y ángulos de triángulos rectángulos en situaciones físicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ángulos y lados para medir lo inalcanzable.',
      'Seno, coseno y tangente resuelven triángulos.',
      'ludica',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los vectores en el plano y su suma gráfica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=2
      AND titulo='Los vectores en el plano y su suma gráfica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',2,
      'Los vectores en el plano y su suma gráfica',
      'Presenta el vector como magnitud con módulo, dirección y sentido y la suma gráfica por el método del paralelogramo. Permite representar desplazamientos y fuerzas en el plano.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de un recorrido por el barrio (dos cuadras al norte y tres al este, empujar un carro entre dos personas) y dibujamos las flechas para hallar el resultado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos los VECTORES EN EL PLANO: el módulo, la dirección y el sentido, los vectores colineales y la suma por el método del paralelogramo, para representar desplazamientos y fuerzas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en parejas vectores a escala en papel milimetrado, hallamos gráficamente la resultante de un desplazamiento y la exponemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de los vectores en el plano? ¿Cómo lo aprendí? ¿Para qué me sirve al orientarme? ¿Qué dificultades tuve al graficar? Comprendemos que muchas cantidades físicas tienen dirección y sentido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Demuestra precisión y estética al representar vectores a escala.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el vector y su suma gráfica por el método del paralelogramo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Representa vectores en el plano y halla la resultante por método gráfico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Flechas que representan fuerzas y caminos.',
      'El método del paralelogramo halla la resultante.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La suma de vectores por el método analítico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=2
      AND titulo='La suma de vectores por el método analítico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',2,
      'La suma de vectores por el método analítico',
      'Desarrolla la descomposición de vectores en componentes rectangulares y su suma analítica. Permite hallar la resultante de varias fuerzas o desplazamientos con exactitud.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de fuerzas que actúan a la vez (varias personas jalando un objeto en distintas direcciones, el viento sobre una vela) y buscamos el efecto total con precisión. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MÉTODO ANALÍTICO: la descomposición en componentes rectangulares, la suma de componentes y el teorema de Pitágoras, para hallar la resultante con exactitud. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en grupos situaciones de varias fuerzas descomponiéndolas en componentes, calculamos la resultante y presentamos el procedimiento al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del método analítico? ¿Cómo lo aprendí? ¿Para qué me sirve al sumar fuerzas? ¿Qué dificultades tuve con las componentes? Valoramos la exactitud del cálculo frente al método gráfico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asume una actitud rigurosa al calcular la resultante de varios vectores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la descomposición de vectores en componentes rectangulares.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la resultante de vectores por el método analítico de componentes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descomponer para sumar con exactitud.',
      'Las componentes rectangulares dan la resultante exacta.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los vectores en el espacio tridimensional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=2
      AND titulo='Los vectores en el espacio tridimensional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',2,
      'Los vectores en el espacio tridimensional',
      'Extiende los vectores a las tres dimensiones con sus componentes, el módulo y los vectores unitarios. Permite describir posiciones y movimientos en el espacio real.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de describir objetos del aula en tres dimensiones (una caja, el vuelo de un dron, la posición de una lámpara) y notamos que dos datos no bastan para ubicarlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos los VECTORES EN TRES DIMENSIONES: las componentes en los ejes, el módulo por el teorema de Pitágoras y los vectores unitarios, para describir posiciones en el espacio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en parejas el módulo y el vector unitario de vectores en el espacio, los representamos en un modelo tridimensional y lo presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de los vectores en el espacio? ¿Cómo lo aprendí? ¿Para qué me sirve en la tecnología? ¿Qué dificultades tuve con las tres componentes? Comprendemos que el mundo real necesita tres dimensiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra interés por describir con precisión el espacio tridimensional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las componentes, el módulo y los vectores unitarios en tres dimensiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el módulo y el vector unitario de un vector en el espacio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ubicar un punto en el espacio real.',
      'Tres componentes describen todo movimiento en el espacio.',
      'integrada',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El producto escalar de vectores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=2
      AND titulo='El producto escalar de vectores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',2,
      'El producto escalar de vectores',
      'Presenta el producto escalar de dos vectores y su relación con el ángulo que forman. Permite calcular el trabajo de una fuerza y hallar ángulos entre direcciones.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de situaciones donde una fuerza actúa en cierta dirección (empujar un carrito en pendiente, arrastrar una carga con una cuerda inclinada) y nos preguntamos cuánto aporta al movimiento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el PRODUCTO ESCALAR: su forma geométrica con el coseno del ángulo y su forma por componentes, para calcular el trabajo y el ángulo entre dos vectores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en grupos el producto escalar de vectores dados, hallamos el ángulo que forman y elaboramos un cuadro de resultados que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del producto escalar? ¿Cómo lo aprendí? ¿Para qué me sirve al calcular trabajo? ¿Qué dificultades tuve con el ángulo? Comprendemos que el producto escalar mide cuánto se alinean dos direcciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Demuestra rigor y curiosidad al operar con vectores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el producto escalar y su relación con el ángulo entre vectores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el producto escalar de dos vectores y el ángulo que forman.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando dos vectores dan un número.',
      'El producto escalar mide cuánto se alinean dos vectores.',
      'investigativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El producto vectorial y el torque
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=2
      AND titulo='El producto vectorial y el torque';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',2,
      'El producto vectorial y el torque',
      'Desarrolla el producto vectorial de dos vectores mediante el determinante y su aplicación al torque. Explica el giro producido por una fuerza en herramientas y máquinas.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de acciones que hacen girar (aflojar una tuerca con llave, abrir una puerta, pedalear una bicicleta) y observamos que el efecto depende de la fuerza y de su distancia al eje. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el PRODUCTO VECTORIAL: su cálculo por el determinante, su dirección perpendicular y su aplicación al torque, para explicar el giro que produce una fuerza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en grupos el producto vectorial y el torque en una herramienta del taller, comprobamos el efecto de la distancia al eje y lo demostramos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del producto vectorial? ¿Cómo lo aprendí? ¿Para qué me sirve en las herramientas? ¿Qué dificultades tuve con el determinante? Comprendemos por qué una llave larga afloja mejor una tuerca. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Aprecia la aplicación del producto vectorial en las herramientas del trabajo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el producto vectorial y su relación con el torque.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el producto vectorial de dos vectores y el torque de una fuerza.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando dos vectores dan otro vector.',
      'El producto vectorial explica el giro y el torque.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El calor y la temperatura como energía
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=2
      AND titulo='El calor y la temperatura como energía';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',2,
      'El calor y la temperatura como energía',
      'Distingue el calor como energía en tránsito de la temperatura como energía cinética promedio de las partículas. Explica la fiebre, el flujo del calor y el equilibrio térmico.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de experiencias térmicas del cuerpo y el hogar (la fiebre que sube, la cuchara que se calienta en el té, el agua fría y caliente al tacto) y distinguimos calor de temperatura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el CALOR Y LA TEMPERATURA: el calor como energía que fluye del cuerpo caliente al frío y la temperatura como energía cinética promedio, para explicar el equilibrio térmico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Experimentamos en grupos mezclando agua a distintas temperaturas, medimos cómo llegan al equilibrio y elaboramos conclusiones que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre calor y temperatura? ¿Cómo lo aprendí? ¿Para qué me sirve al cuidar la salud? ¿Qué dificultades tuve al distinguirlos? Comprendemos que el calor siempre fluye hacia lo más frío. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Toma conciencia del papel del calor en la salud y el bienestar comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la diferencia entre calor y temperatura y el equilibrio térmico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Distingue calor de temperatura y observa el equilibrio térmico entre cuerpos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Calor y temperatura no son lo mismo.',
      'El calor fluye del cuerpo caliente al frío.',
      'integrada',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las escalas termométricas y sus conversiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=2
      AND titulo='Las escalas termométricas y sus conversiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',2,
      'Las escalas termométricas y sus conversiones',
      'Estudia las escalas Celsius, Fahrenheit, Kelvin y Rankine y las fórmulas de conversión entre ellas. Permite interpretar y comunicar temperaturas en distintos contextos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de temperaturas del contexto (los grados bajo cero de una helada en el altiplano, la fiebre en grados Celsius, un dato en Fahrenheit) y buscamos expresarlas en una misma escala. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las ESCALAS TERMOMÉTRICAS: la Celsius, la Fahrenheit, la Kelvin y la Rankine, con sus fórmulas de conversión y el cero absoluto, para interpretar cualquier temperatura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en parejas conversiones entre escalas con datos climáticos reales, elaboramos una tabla comparativa y la presentamos como referencia al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de las escalas de temperatura? ¿Cómo lo aprendí? ¿Para qué me sirve al leer datos? ¿Qué dificultades tuve al convertir? Comprendemos que existe una temperatura mínima, el cero absoluto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el uso de escalas comunes para comunicar temperaturas con claridad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las escalas termométricas y sus fórmulas de conversión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Convierte temperaturas entre las escalas Celsius, Fahrenheit y Kelvin.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una misma temperatura en varias escalas.',
      'Celsius, Kelvin y Fahrenheit miden el mismo calor.',
      'investigativa',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La dilatación térmica de los cuerpos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=2
      AND titulo='La dilatación térmica de los cuerpos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',2,
      'La dilatación térmica de los cuerpos',
      'Analiza la dilatación lineal, superficial y volumétrica de los cuerpos con el aumento de temperatura y sus coeficientes. Explica las juntas en puentes, rieles y estructuras.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de fenómenos térmicos del entorno (las juntas de un puente, una varilla de hierro al sol, una tapa metálica que se afloja con agua caliente) y observamos los cambios de tamaño. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la DILATACIÓN TÉRMICA: la dilatación lineal, superficial y volumétrica y sus coeficientes, para explicar las juntas de puentes, rieles y estructuras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en grupos la dilatación de una varilla al variar su temperatura, comparamos materiales por su coeficiente y elaboramos un afiche explicativo para el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la dilatación térmica? ¿Cómo lo aprendí? ¿Para qué me sirve en construcciones? ¿Qué dificultades tuve con los coeficientes? Comprendemos por qué las obras dejan espacios para el calor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra interés por explicar los efectos del calor en las estructuras de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la dilatación lineal, superficial y volumétrica y sus coeficientes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la dilatación de un cuerpo a partir de su coeficiente y el cambio de temperatura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El calor hace crecer los materiales.',
      'Con el calor los cuerpos se dilatan en largo, área y volumen.',
      'productiva',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La naturaleza y la clasificación de las ondas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=3
      AND titulo='La naturaleza y la clasificación de las ondas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',3,
      'La naturaleza y la clasificación de las ondas',
      'Presenta la onda como una perturbación que se propaga y su clasificación en mecánicas y electromagnéticas, longitudinales y transversales. Explica terremotos, sonido y luz.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de ondas de la naturaleza y el cosmos (el temblor de un terremoto como el de Aiquile, las olas en el agua, la luz de las estrellas) y observamos cómo se propaga cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las ONDAS: la perturbación que se propaga, su clasificación en mecánicas y electromagnéticas y en longitudinales y transversales, para explicar terremotos, sonido y luz. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Experimentamos en grupos generando ondas en una cuerda y en el agua, clasificamos lo observado y elaboramos un cuadro comparativo que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre las ondas? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la naturaleza? ¿Qué dificultades tuve al clasificarlas? Comprendemos que la onda transporta energía sin transportar materia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra asombro por los fenómenos ondulatorios de la naturaleza y el cosmos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la naturaleza de la onda y sus formas de clasificación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Clasifica ondas según su medio de propagación y su dirección de vibración.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Perturbaciones que viajan por el cosmos.',
      'Las ondas transportan energía sin transportar materia.',
      'investigativa',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las cantidades físicas que describen una onda
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=3
      AND titulo='Las cantidades físicas que describen una onda';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',3,
      'Las cantidades físicas que describen una onda',
      'Desarrolla la amplitud, la longitud de onda, el periodo, la frecuencia y la velocidad de propagación. Permite describir y medir cualquier movimiento ondulatorio.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de ondas observables (las olas que llegan a la orilla, la vibración de una cuerda de charango, el vaivén de un péndulo) y contamos cuántas pasan y qué tan altas son. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las CANTIDADES DE UNA ONDA: la amplitud, la longitud de onda, el periodo, la frecuencia y la velocidad de propagación, para describir cualquier movimiento ondulatorio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el periodo y la frecuencia de una onda generada en una cuerda, calculamos su velocidad y presentamos los datos en un cuadro al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de las cantidades de una onda? ¿Cómo lo aprendí? ¿Para qué me sirve al medir vibraciones? ¿Qué dificultades tuve con la frecuencia? Reconocemos que unos pocos números describen toda una onda. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la medición cuidadosa para describir los fenómenos ondulatorios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la amplitud, la longitud de onda, el periodo, la frecuencia y la velocidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la frecuencia, el periodo y la velocidad de propagación de una onda.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los números que retratan una onda.',
      'Amplitud, frecuencia y longitud describen toda onda.',
      'integrada',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las ondas de sonido y sus cualidades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=3
      AND titulo='Las ondas de sonido y sus cualidades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',3,
      'Las ondas de sonido y sus cualidades',
      'Estudia el sonido como onda longitudinal, su velocidad según el medio y las cualidades de tono, intensidad y timbre. Explica el eco, la resonancia y los instrumentos originarios.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de sonidos de nuestra cultura (la zampoña y el charango, el eco en la quebrada, el bullicio del mercado) y comparamos por qué unos son graves, agudos, fuertes o suaves. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el SONIDO: su naturaleza de onda longitudinal, su velocidad según el medio y las cualidades de tono, intensidad y timbre, para explicar el eco, la resonancia y la música. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un instrumento sonoro con materiales del entorno, variamos sus tonos e intensidades y lo presentamos con una breve explicación al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el sonido? ¿Cómo lo aprendí? ¿Para qué me sirve en la música? ¿Qué dificultades tuve con las cualidades? Valoramos nuestros instrumentos originarios como expresión de la cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la música originaria como patrimonio sonoro de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el sonido como onda longitudinal y sus cualidades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construye un instrumento y varía las cualidades del sonido producido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El mundo contado por las ondas sonoras.',
      'Tono, intensidad y timbre distinguen cada sonido.',
      'cultural',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La intensidad del sonido y la salud auditiva
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=3
      AND titulo='La intensidad del sonido y la salud auditiva';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',3,
      'La intensidad del sonido y la salud auditiva',
      'Profundiza la intensidad sonora, su medida en decibelios y los efectos del ruido en la audición. Forma para prevenir la contaminación acústica y cuidar los oídos.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de sonidos intensos del entorno (un concierto como el de Kalamarca, el claxon del transporte, la música a alto volumen) y notamos molestias en los oídos tras la exposición. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la INTENSIDAD DEL SONIDO: la potencia por unidad de área, su medida en decibelios y los niveles de riesgo, para prevenir la contaminación acústica y el daño auditivo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos niveles de ruido del entorno con una aplicación de decibelios, comparamos con los límites seguros y elaboramos recomendaciones de cuidado auditivo para el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la intensidad del sonido? ¿Cómo lo aprendí? ¿Para qué me sirve al cuidar mi salud? ¿Qué dificultades tuve con los decibelios? Tomamos conciencia de proteger nuestros oídos del ruido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asume el cuidado de la audición y la prevención de la contaminación acústica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la intensidad sonora, los decibelios y sus efectos en la audición.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Mide niveles de ruido y evalúa su riesgo para la salud auditiva.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando el sonido fuerte daña los oídos.',
      'Los decibelios miden cuánto puede dañar un sonido.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La luz como onda y su naturaleza dual
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=3
      AND titulo='La luz como onda y su naturaleza dual';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',3,
      'La luz como onda y su naturaleza dual',
      'Presenta la luz como onda electromagnética y su dualidad onda-partícula, evidenciada en la interferencia, la difracción y el efecto fotoeléctrico. Explica la iluminación y la tecnología LED.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la evolución de la luz artificial (del fuego a la vela, del foco de Edison al LED) y nos preguntamos qué es en realidad la luz que nos ilumina. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la LUZ COMO ONDA: su naturaleza electromagnética, la dualidad onda-partícula y los fenómenos de interferencia y difracción, para explicar la iluminación y la tecnología moderna. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Experimentamos en grupos con la difracción de la luz a través de una rendija o un disco, registramos lo observado y elaboramos un afiche explicativo para el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la naturaleza de la luz? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la tecnología? ¿Qué dificultades tuve con la dualidad? Comprendemos que la luz es onda y partícula a la vez. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra curiosidad por la naturaleza de la luz y los avances tecnológicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la luz como onda electromagnética y su dualidad onda-partícula.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Identifica fenómenos ondulatorios de la luz como la interferencia y la difracción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La luz, onda y partícula a la vez.',
      'La luz se comporta como onda y como fotón.',
      'integrada',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La óptica geométrica y el índice de refracción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=3
      AND titulo='La óptica geométrica y el índice de refracción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',3,
      'La óptica geométrica y el índice de refracción',
      'Introduce la propagación de la luz mediante rayos, el índice de refracción y la velocidad de la luz en distintos medios. Fundamenta el estudio de espejos, lentes y dispositivos ópticos.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de fenómenos luminosos cotidianos (la cuchara quebrada en el vaso, un lápiz que parece doblarse en el agua, el brillo del vidrio) y nos preguntamos por qué la luz cambia al pasar de un medio a otro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ÓPTICA GEOMÉTRICA: la propagación de la luz en rayos, el índice de refracción y la velocidad de la luz en cada medio, para fundamentar el estudio de espejos y lentes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en parejas el índice de refracción de distintos medios a partir de la velocidad de la luz, elaboramos una tabla comparativa y la exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la óptica geométrica? ¿Cómo lo aprendí? ¿Para qué me sirve al entender las lentes? ¿Qué dificultades tuve con el índice? Comprendemos que cada medio frena la luz de manera distinta. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra curiosidad por explicar el comportamiento de la luz en los medios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la propagación de la luz por rayos y el índice de refracción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el índice de refracción de un medio a partir de la velocidad de la luz.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La luz que viaja en línea recta.',
      'El índice de refracción mide cuánto frena la luz un medio.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La reflexión de la luz y los espejos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=3
      AND titulo='La reflexión de la luz y los espejos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',3,
      'La reflexión de la luz y los espejos',
      'Desarrolla la ley de la reflexión y la formación de imágenes en espejos planos y esféricos. Explica el reflejo cotidiano, los retrovisores y los espejos cóncavos y convexos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de reflejos del entorno (nuestra imagen en el espejo, el retrovisor del auto, la superficie del agua quieta) y observamos cómo se forma la imagen en cada caso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la REFLEXIÓN: la ley de igualdad entre el ángulo de incidencia y el de reflexión y la formación de imágenes en espejos planos, cóncavos y convexos, para explicar los reflejos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Experimentamos en grupos con espejos y un rayo de luz, trazamos los rayos reflejados y elaboramos un afiche con la formación de imágenes que compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la reflexión? ¿Cómo lo aprendí? ¿Para qué me sirve al usar espejos? ¿Qué dificultades tuve al trazar rayos? Comprendemos por qué los retrovisores nos muestran lo que viene detrás. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Demuestra creatividad y precisión al trazar la trayectoria de la luz.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la ley de la reflexión y la formación de imágenes en espejos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Traza rayos reflejados y describe la imagen formada por un espejo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La luz que rebota y forma imágenes.',
      'El ángulo de incidencia iguala al de reflexión.',
      'creativa',6,'mixto','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La refracción de la luz y las lentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°' AND trimestre=3
      AND titulo='La refracción de la luz y las lentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','3°',3,
      'La refracción de la luz y las lentes',
      'Profundiza la ley de Snell, la refracción de la luz y la formación de imágenes en lentes convergentes y divergentes. Explica los lentes correctores, la lupa y los instrumentos ópticos.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del uso de lentes en la vida diaria (los anteojos que corrigen la vista, la lupa que agranda, la cámara del celular) y observamos cómo desvían y enfocan la luz. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la REFRACCIÓN: la ley de Snell, el cambio de dirección de la luz y la formación de imágenes en lentes convergentes y divergentes, para explicar los lentes correctores y la lupa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Experimentamos en grupos con una lente y un rayo de luz, trazamos los rayos refractados y elaboramos un afiche sobre los lentes correctores que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la refracción? ¿Cómo lo aprendí? ¿Para qué me sirve al cuidar mi vista? ¿Qué dificultades tuve con la ley de Snell? Comprendemos cómo los lentes ayudan a ver mejor a muchas personas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra cuidado por la salud visual y valora los lentes correctores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la ley de Snell y la formación de imágenes en lentes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Traza rayos refractados y describe la imagen formada por una lente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La luz que se quiebra al cambiar de medio.',
      'La ley de Snell gobierna la luz en las lentes.',
      'investigativa',6,'mixto','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

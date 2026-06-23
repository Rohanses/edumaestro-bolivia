-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3c — Secundaria · Matemática · 1° Grado · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: ecuaciones de primer grado, geometría (ángulos y
--   polígonos), perímetros y áreas, y estadística y probabilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','1°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante la resolución de ecuaciones de primer grado, el estudio de la geometría plana y la estadística, aplicándolos a la resolución de problemas de la vida productiva y comunitaria, para fortalecer el razonamiento, la modelización y la interpretación de datos.',
 1, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante A: énfasis en álgebra, geometría y estadística. Verbo: Desarrollamos.'),
('Secundaria','Matemática','1°',3,1,
 'Aplicamos la resolución de ecuaciones de primer grado, el cálculo de perímetros y áreas y la organización e interpretación de datos estadísticos en situaciones del contexto, desarrollando el cálculo, el razonamiento geométrico y el análisis de la información con autonomía.',
 2, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante B: énfasis en aplicación geométrica y análisis de datos. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','1°',3,
 'Ecuaciones de primer grado con una incógnita',
 'La igualdad y la ecuación. Elementos de una ecuación. Las propiedades de la igualdad (transposición de términos). Resolución de ecuaciones de primer grado con una incógnita (con paréntesis y denominadores sencillos). Verificación de la solución. Planteo y resolución de problemas del contexto mediante ecuaciones (modelización algebraica).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','1°',3,
 'Geometría: ángulos, triángulos y polígonos',
 'Elementos geométricos: punto, recta, semirrecta, segmento, plano. Rectas paralelas, perpendiculares y secantes. Ángulos: clasificación, complementarios y suplementarios; ángulos entre paralelas. Triángulos: clasificación y propiedades (suma de ángulos interiores = 180°). Polígonos: elementos, clasificación y suma de ángulos interiores. Construcciones con regla, compás y transportador.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','1°',3,
 'Perímetros y áreas de figuras planas',
 'El perímetro de polígonos y la longitud de la circunferencia (número pi). El área de triángulos, cuadriláteros (cuadrado, rectángulo, paralelogramo, rombo, trapecio) y del círculo. Áreas de figuras compuestas (descomposición). Unidades de superficie y conversiones. Resolución de problemas de medición de terrenos, construcciones y producción del contexto.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','1°',3,
 'Estadística y probabilidad',
 'La estadística: población y muestra, variables. Recolección y organización de datos en tablas de frecuencia. Gráficos estadísticos (barras, líneas, circular, histograma). Medidas de tendencia central: media, mediana y moda. Interpretación crítica de la información. Introducción a la probabilidad: espacio muestral, sucesos y cálculo de probabilidades sencillas. Uso de datos del contexto boliviano.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Resolvemos lo desconocido"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Ecuaciones de primer grado con una incógnita';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Retomamos las adivinanzas numéricas y los problemas del trimestre anterior y los planteamos como igualdades con una incógnita ("un número más 5 es igual a 12"). Usamos una balanza (real o dibujada) para representar el equilibrio de una ecuación. Los estudiantes exploran cómo "despejar" la incógnita manteniendo el equilibrio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Definimos la ECUACIÓN de primer grado con una incógnita y sus elementos. Estudiamos las PROPIEDADES de la igualdad y la transposición de términos para despejar. Resolvemos ecuaciones con paréntesis y denominadores sencillos, y VERIFICAMOS la solución sustituyendo. Aprendemos a PLANTEAR ecuaciones a partir de enunciados (modelización). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven una colección de ecuaciones de primer grado y verifican sus soluciones. Plantean y resuelven problemas del contexto (edades, precios, producción, repartos) mediante ecuaciones. Cada grupo crea un problema real que se modele con una ecuación, lo resuelve y reta a otro grupo a plantearlo y resolverlo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ecuaciones de primer grado? ¿Cómo lo aprendí? ¿Por qué verificar la solución es importante? ¿Cómo me ayuda el álgebra a resolver problemas de la vida? ¿Qué fue lo más difícil de plantear la ecuación? Valoramos el álgebra como herramienta para resolver lo desconocido. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor, perseverancia y verificación en la resolución de ecuaciones y valora el álgebra para resolver problemas reales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la ecuación de primer grado, las propiedades de la igualdad y la transposición de términos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve y verifica ecuaciones de primer grado y plantea y resuelve problemas del contexto mediante ecuaciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Resolvemos lo desconocido',
    'Resolución de ecuaciones de primer grado con la analogía de la balanza y la modelización de problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El mundo de las formas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Geometría: ángulos, triángulos y polígonos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos formas geométricas en la arquitectura, los tejidos y la naturaleza de Bolivia (la Puerta del Sol, los aguayos, los panales). Los estudiantes identifican ángulos, triángulos y polígonos y miden ángulos con transportador. Plantean: ¿cuánto suman los ángulos de un triángulo? Lo comprueban recortando y juntando los tres ángulos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los ELEMENTOS geométricos (punto, recta, segmento, plano) y las rectas paralelas, perpendiculares y secantes. Estudiamos los ÁNGULOS (clasificación, complementarios, suplementarios, entre paralelas), los TRIÁNGULOS (clasificación y la suma de ángulos = 180°) y los POLÍGONOS (elementos, clasificación y suma de ángulos interiores). Practicamos CONSTRUCCIONES con regla, compás y transportador. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven ejercicios de cálculo de ángulos (en triángulos, polígonos y entre paralelas) y construyen con instrumentos triángulos y polígonos dados. Cada grupo diseña una figura o un motivo geométrico inspirado en el arte boliviano usando las propiedades estudiadas, e identifica los ángulos y polígonos que lo componen. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ángulos, triángulos y polígonos? ¿Cómo lo aprendí? ¿Cómo compruebo que los ángulos de un triángulo suman 180°? ¿Dónde veo geometría en el arte y la arquitectura de Bolivia? Valoramos la geometría como lenguaje de las formas y la cultura. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y aprecio por la geometría presente en el arte y la cultura boliviana y trabaja con cuidado los instrumentos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los elementos geométricos, la clasificación y propiedades de los ángulos, triángulos y polígonos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula ángulos aplicando las propiedades y construye triángulos y polígonos con regla, compás y transportador.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de las formas',
    'Estudio de ángulos, triángulos y polígonos y sus propiedades con construcciones inspiradas en el arte boliviano.',
    'investigativa', 6, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Medimos el espacio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Perímetros y áreas de figuras planas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos situaciones reales: cuánto alambre se necesita para cercar un terreno (perímetro) y cuánta superficie tiene para sembrar (área). Los estudiantes miden espacios reales del colegio y estiman su perímetro y área. Plantean: ¿cómo calculamos el área de figuras que no son cuadrados? Surge la necesidad de las fórmulas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el PERÍMETRO de polígonos y la longitud de la CIRCUNFERENCIA (con el número pi). Deducimos y aplicamos las fórmulas del ÁREA del triángulo, los cuadriláteros (cuadrado, rectángulo, paralelogramo, rombo, trapecio) y el CÍRCULO. Aprendemos a calcular áreas de FIGURAS COMPUESTAS por descomposición y las UNIDADES de superficie y sus conversiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan perímetros y áreas de figuras simples y compuestas, y resuelven problemas reales de medición (terrenos, ambientes, materiales de construcción, producción agrícola). Cada grupo realiza un "proyecto de medición": calcular el área y el perímetro de un espacio del colegio o un terreno y estimar materiales o costos, y presenta sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los perímetros y las áreas? ¿Cómo lo aprendí midiendo? ¿En qué se diferencian el perímetro y el área y cuándo uso cada uno? ¿Dónde aplico esto en la construcción y la agricultura? Valoramos la geometría como herramienta para el trabajo productivo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y sentido práctico al medir y calcular, y valora la geometría aplicada al trabajo productivo de la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el perímetro y el área de las figuras planas, del círculo y de figuras compuestas y las unidades de superficie.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula perímetros y áreas de figuras simples y compuestas y resuelve problemas de medición del contexto productivo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medimos el espacio',
    'Cálculo de perímetros y áreas de figuras planas y compuestas con un proyecto de medición de espacios reales.',
    'productiva', 6, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Leemos la realidad con datos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Estadística y probabilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos gráficos estadísticos reales de periódicos o del INE sobre Bolivia (población, producción, deportes). Los estudiantes los interpretan: ¿qué muestra?, ¿cuál es el mayor dato?, ¿se entiende bien? Plantean una pregunta de interés del curso para investigar y deciden cómo recoger los datos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Estudiamos la ESTADÍSTICA: población y muestra, variables, y la organización de datos en TABLAS DE FRECUENCIA. Conocemos los GRÁFICOS (barras, líneas, circular, histograma) y cuándo usar cada uno. Calculamos las MEDIDAS DE TENDENCIA CENTRAL (media, mediana y moda) e interpretamos su significado. Introducimos la PROBABILIDAD: espacio muestral, sucesos y cálculo de probabilidades sencillas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Cada grupo realiza una investigación estadística completa: recoge datos con una encuesta, los organiza en una tabla de frecuencia, construye un gráfico adecuado, calcula la media, la mediana y la moda y redacta conclusiones. Realizan también un experimento de probabilidad (dado, moneda) y calculan probabilidades. Presentan su informe estadístico al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre la estadística y la probabilidad? ¿Cómo lo aprendí investigando? ¿Por qué es importante leer críticamente los gráficos y datos? ¿Cómo me ayuda la estadística a entender la realidad de mi comunidad y el país? Valoramos los datos como herramienta para decidir y para no dejarnos engañar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra honestidad en el manejo de datos y pensamiento crítico al interpretar la información estadística de su entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la organización de datos, los gráficos, las medidas de tendencia central y las nociones básicas de probabilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Realiza una investigación estadística (datos, tablas, gráficos y medidas), la interpreta y calcula probabilidades sencillas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leemos la realidad con datos',
    'Investigación estadística completa (datos, tablas, gráficos, medidas) y probabilidad con datos del contexto boliviano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '1°' AND c.trimestre = 3;

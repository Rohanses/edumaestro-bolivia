-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3u — Secundaria · Matemática · 2° Grado · Trimestre 3
-- MONO-ÁREA (Secundaria: un PDC por materia/especialidad).
-- Patrón seeds/ (bloques DO $$ por secuencia, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: ecuaciones de primer grado y sistemas 2×2,
--   congruencia de triángulos y teorema de Pitágoras, cuerpos
--   geométricos (área y volumen) y estadística y probabilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','2°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante la resolución de ecuaciones de primer grado y sistemas de dos ecuaciones, el estudio de la congruencia y el teorema de Pitágoras, los cuerpos geométricos y la estadística, aplicándolos a la resolución de problemas de la vida productiva y comunitaria, para fortalecer la modelización, el razonamiento geométrico y el análisis de datos.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en álgebra, geometría del espacio y estadística. Verbo: Desarrollamos.'),
('Secundaria','Matemática','2°',3,1,
 'Aplicamos la resolución de sistemas de ecuaciones, el teorema de Pitágoras, el cálculo de áreas y volúmenes de cuerpos geométricos y el análisis estadístico y probabilístico en situaciones del contexto, desarrollando la modelización, el cálculo geométrico y la interpretación crítica de la información con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en la aplicación geométrica y el análisis de datos. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','2°',3,
 'Ecuaciones de primer grado y sistemas de dos ecuaciones',
 'Repaso de la ecuación de primer grado con una incógnita (con paréntesis y denominadores). Las inecuaciones de primer grado (introducción). Los sistemas de dos ecuaciones lineales con dos incógnitas: solución como par ordenado. Métodos de resolución: sustitución, igualación y reducción. Interpretación gráfica del sistema. Planteo y resolución de problemas del contexto mediante sistemas (modelización algebraica).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','2°',3,
 'Congruencia de triángulos y teorema de Pitágoras',
 'Congruencia de figuras y criterios de congruencia de triángulos (LLL, LAL, ALA). El triángulo rectángulo: catetos e hipotenusa. El teorema de Pitágoras: enunciado, demostración geométrica y verificación. Aplicación del teorema al cálculo de distancias, alturas y diagonales. Ternas pitagóricas. Resolución de problemas de medición y construcción del contexto.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','2°',3,
 'Cuerpos geométricos: área y volumen',
 'Los cuerpos geométricos: poliedros (prismas y pirámides) y cuerpos redondos (cilindro, cono y esfera). Elementos: caras, aristas, vértices y desarrollo plano. Área lateral y total de prismas, pirámides, cilindros y conos. Volumen de prismas, pirámides, cilindros y conos. Unidades de volumen y capacidad y sus conversiones. Resolución de problemas de envases, depósitos, construcción y producción.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','2°',3,
 'Estadística y probabilidad',
 'Repaso de la organización de datos y las medidas de tendencia central (media, mediana, moda). Las medidas de dispersión: rango, varianza y desviación estándar (noción y cálculo sencillo). Tablas de frecuencia con datos agrupados y gráficos estadísticos. Interpretación crítica de la información. Probabilidad: espacio muestral, sucesos, regla de Laplace y probabilidad de sucesos simples y compuestos sencillos. Uso de datos del contexto boliviano.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Dos incógnitas, una solución"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Ecuaciones de primer grado y sistemas de dos ecuaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos problemas con dos datos desconocidos: "En una feria se vendieron entradas de adulto y de niño; se vendieron 200 entradas y se recaudaron tantos bolivianos, ¿cuántas de cada tipo?". Los estudiantes intentan resolverlo con una sola incógnita y se les complica; descubren que conviene usar DOS incógnitas y DOS ecuaciones a la vez: nace el sistema de ecuaciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos la ECUACIÓN de primer grado e introducimos las INECUACIONES. Definimos el SISTEMA de dos ecuaciones lineales con dos incógnitas y su solución como par ordenado. Sistematizamos los métodos de SUSTITUCIÓN, IGUALACIÓN y REDUCCIÓN y la INTERPRETACIÓN GRÁFICA (dos rectas que se cortan en la solución). Establecemos los pasos para plantear un sistema a partir de un problema. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven sistemas por los tres métodos y verifican la solución, y la representan gráficamente en algunos casos. Plantean y resuelven problemas reales del contexto (mezclas, precios, edades, producción) mediante sistemas. Cada grupo crea un problema que se modele con un sistema 2×2, lo resuelve por el método que prefiera y lo intercambia con otro grupo para su verificación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas de ecuaciones? ¿Cómo lo aprendí? ¿Por qué a veces necesito dos ecuaciones para hallar dos incógnitas? ¿Qué método me resultó más cómodo y por qué? ¿Dónde modelo con sistemas situaciones de mi entorno? Valoramos el álgebra como herramienta para resolver problemas de la vida real. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra perseverancia y autonomía al modelar y resolver problemas y valora el álgebra como herramienta para decidir con fundamento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el sistema de dos ecuaciones con dos incógnitas, su solución y los métodos de sustitución, igualación y reducción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve sistemas 2×2 por distintos métodos, verifica la solución y plantea y resuelve problemas del contexto mediante sistemas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Dos incógnitas, una solución',
    'Estudio de los sistemas de dos ecuaciones lineales y sus métodos de resolución aplicados a la modelización de problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El teorema que mide el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Congruencia de triángulos y teorema de Pitágoras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Pedimos calcular la longitud de una rampa, la altura de un poste a partir de su sombra y un punto, o la diagonal de una cancha, sin poder medir directamente. Los estudiantes, con escuadras y un terreno cuadriculado, comprueban con casos (3-4-5) que en el triángulo rectángulo los lados guardan una relación constante. Descubren empíricamente el teorema de Pitágoras. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la CONGRUENCIA de figuras y los CRITERIOS de congruencia de triángulos (LLL, LAL, ALA). Definimos el TRIÁNGULO RECTÁNGULO (catetos e hipotenusa) y enunciamos el TEOREMA DE PITÁGORAS con una DEMOSTRACIÓN GEOMÉTRICA con áreas. Estudiamos su aplicación para hallar un lado desconocido, las TERNAS PITAGÓRICAS y el cálculo de distancias, alturas y diagonales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes aplican el teorema de Pitágoras para calcular lados de triángulos rectángulos y resuelven problemas reales de medición (alturas, distancias, diagonales, escaleras y rampas) del contexto. En grupos, realizan una medición indirecta en la escuela o la comunidad (la altura de un árbol o un muro) usando Pitágoras y semejanza, documentan el procedimiento y presentan sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la congruencia y el teorema de Pitágoras? ¿Cómo lo aprendí? ¿Por qué el teorema de Pitágoras permite medir lo que no puedo medir directamente? ¿Cómo verifico que mi resultado tiene sentido? ¿Dónde veo triángulos rectángulos en construcciones y herramientas? Valoramos la geometría como saber práctico de los pueblos para construir y medir. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y trabajo colaborativo en la medición y valora la geometría como saber práctico de los pueblos para construir.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los criterios de congruencia de triángulos y el teorema de Pitágoras con su fundamento geométrico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Aplica el teorema de Pitágoras para calcular lados y distancias y resuelve problemas de medición indirecta del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El teorema que mide el mundo',
    'Estudio de la congruencia de triángulos y el teorema de Pitágoras aplicados a la medición indirecta de distancias y alturas del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El espacio: cuerpos, área y volumen"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Cuerpos geométricos: área y volumen';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Llevamos al aula envases reales: una caja, una lata, un cono de papel, una pelota. Los estudiantes preguntan: ¿cuánto cartón se necesita para hacer la caja? ¿cuánto líquido cabe en la lata? Manipulan los cuerpos, los desarman en su desarrollo plano y descubren que el área (superficie) y el volumen (capacidad) son cosas distintas que se pueden calcular. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los CUERPOS GEOMÉTRICOS: poliedros (PRISMAS y PIRÁMIDES) y cuerpos redondos (CILINDRO, CONO y ESFERA), sus elementos y su DESARROLLO PLANO. Deducimos las fórmulas del ÁREA LATERAL y TOTAL y del VOLUMEN de prismas, pirámides, cilindros y conos, relacionándolas con las áreas de figuras planas ya conocidas. Estudiamos las UNIDADES de volumen y capacidad y sus conversiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan el área y el volumen de prismas, pirámides, cilindros y conos y resuelven problemas reales (material para un envase, capacidad de un depósito de agua, volumen de un silo). En grupos, construyen un cuerpo geométrico a partir de su desarrollo plano, miden sus dimensiones, calculan su área y volumen y presentan el procedimiento al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cuerpos geométricos, el área y el volumen? ¿Cómo lo aprendí? ¿Cuál es la diferencia entre el área (superficie) y el volumen (capacidad)? ¿Para qué me sirve calcular volúmenes en la producción y la construcción? ¿Cómo ayuda esto a no desperdiciar material? Valoramos la geometría del espacio como saber útil para producir y construir. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y cuidado del material en el trabajo geométrico y valora el cálculo de áreas y volúmenes para producir sin desperdicio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los cuerpos geométricos, su desarrollo plano y las fórmulas del área y el volumen de prismas, pirámides, cilindros y conos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula el área y el volumen de cuerpos geométricos, convierte unidades y resuelve problemas de envases, depósitos y construcción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El espacio: cuerpos, área y volumen',
    'Estudio de los cuerpos geométricos y el cálculo de su área y volumen aplicados a envases, depósitos y construcción del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Datos que cuentan: dispersión y azar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Estadística y probabilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Comparamos dos cursos con la misma nota promedio pero notas muy distintas: en uno casi todos sacaron cerca del promedio y en otro hubo notas muy altas y muy bajas. Los estudiantes notan que la media no lo dice todo y se preguntan cómo medir cuán "dispersos" están los datos. También exploran juegos de azar (dados, monedas) y se preguntan qué tan probable es cada resultado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos la organización de datos y las MEDIDAS DE TENDENCIA CENTRAL e introducimos las MEDIDAS DE DISPERSIÓN: RANGO, VARIANZA y DESVIACIÓN ESTÁNDAR (noción y cálculo sencillo). Trabajamos TABLAS DE FRECUENCIA con datos agrupados y gráficos. En PROBABILIDAD definimos el espacio muestral y los sucesos, la REGLA DE LAPLACE y el cálculo de probabilidades de sucesos simples y compuestos sencillos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'En grupos, los estudiantes realizan una pequeña investigación estadística sobre un tema del contexto (consumo, transporte, deporte): recogen datos, los organizan en tablas, calculan medidas de tendencia central y de dispersión y los grafican. Además calculan probabilidades de experimentos sencillos (dados, monedas, sorteos). Presentan un informe con conclusiones e interpretación crítica. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la dispersión de los datos y la probabilidad? ¿Cómo lo aprendí? ¿Por qué dos conjuntos con la misma media pueden ser muy distintos? ¿Para qué me sirve interpretar datos y probabilidades en la vida y en las decisiones colectivas? ¿Cómo me ayuda esto a no dejarme engañar por estadísticas? Valoramos el análisis crítico de la información para una ciudadanía consciente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra honestidad y sentido crítico en el manejo de datos y valora la estadística para una ciudadanía consciente e informada.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las medidas de tendencia central y de dispersión y la probabilidad de sucesos mediante la regla de Laplace.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Organiza datos, calcula medidas de dispersión y probabilidades sencillas e interpreta críticamente la información del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Datos que cuentan: dispersión y azar',
    'Estudio de las medidas de dispersión y la probabilidad mediante una investigación estadística sobre datos del contexto boliviano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '2°' AND c.trimestre = 3;

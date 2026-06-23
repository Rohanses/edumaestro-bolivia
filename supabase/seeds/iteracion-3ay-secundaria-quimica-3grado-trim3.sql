-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ay — Secundaria · Química · 3° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: las biomoléculas (bioquímica), la electroquímica (pilas,
--   baterías, litio), la química y la industria y los recursos de Bolivia, y
--   la química, el ambiente y la salud.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','3°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las biomoléculas, la electroquímica, la química en la industria y la química ambiental, a través de la investigación, para comprender la química de la vida y promover su aprovechamiento responsable y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en bioquímica, electroquímica e industria. Verbo: Desarrollamos.'),
('Secundaria','Química','3°',3,1,
 'Investigamos las biomoléculas de la vida, las pilas y la electroquímica del litio, la química industrial y los recursos de Bolivia y los problemas ambientales, mediante experimentos, para relacionar la química con la salud, la producción y el cuidado del medio ambiente al concluir el tercer grado.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','3°',3,
 'Las biomoléculas y la química de la vida',
 'La bioquímica como la química de los seres vivos. Las biomoléculas y su estructura química: los carbohidratos (mono, di y polisacáridos), los lípidos (grasas, aceites), las proteínas (aminoácidos) y los ácidos nucleicos (ADN, ARN). Las vitaminas y las enzimas. La función de cada biomolécula en el organismo. Los alimentos de Bolivia y su composición. La alimentación saludable desde la química.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','3°',3,
 'La electroquímica: pilas, baterías y litio',
 'La electroquímica: la relación entre las reacciones químicas (redox) y la electricidad. La pila o celda galvánica (generación de corriente a partir de una reacción). Las baterías recargables. La electrólisis (uso de electricidad para producir reacciones, como el galvanizado). El litio y las baterías de litio: importancia y futuro. El litio de Bolivia (salar de Uyuni) y su industrialización. La electroquímica en la tecnología.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','3°',3,
 'La química en la industria y los recursos de Bolivia',
 'La química aplicada a la industria: los procesos químicos en la producción de alimentos, materiales, medicamentos, fertilizantes y combustibles. La industria química y la transformación de las materias primas. Los recursos de Bolivia y su industrialización (gas, litio, minerales, biodiversidad). El valor agregado y la soberanía productiva. La química al servicio del desarrollo con responsabilidad social y ambiental.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','3°',3,
 'La química, el ambiente y la salud',
 'La química y el cuidado del ambiente. La contaminación química del agua, el aire y el suelo y sus efectos en la salud. Los residuos peligrosos y su manejo. La química verde y los procesos sostenibles. La química en los alimentos (aditivos, conservantes) y en los medicamentos: uso responsable. La automedicación y sus riesgos. La química al servicio de la salud y el Vivir Bien con conciencia crítica.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La química de la vida: las biomoléculas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=3 AND titulo='Las biomoléculas y la química de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Leemos la etiqueta nutricional de alimentos bolivianos (quinua, papa, leche) y clasificamos los nutrientes. Los estudiantes hacen pruebas sencillas (el yodo con el almidón, la grasa que mancha el papel) para detectar biomoléculas. Recuperan la química orgánica de 3° T2 y la bioquímica de Bio-Geo, y profundizan en las biomoléculas como química de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la BIOQUÍMICA y las BIOMOLÉCULAS y su estructura: los CARBOHIDRATOS (mono, di y polisacáridos), los LÍPIDOS (grasas, aceites), las PROTEÍNAS (aminoácidos) y los ÁCIDOS NUCLEICOS (ADN, ARN), además de las VITAMINAS y las ENZIMAS. Relacionamos la FUNCIÓN de cada biomolécula con el organismo, la composición de los alimentos de Bolivia y la alimentación saludable. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan pruebas de identificación de biomoléculas en alimentos (almidón, grasas, proteínas) y registran sus resultados. Analizan la composición química de alimentos nativos de Bolivia (quinua, amaranto, tarwi) y su valor nutritivo, y proponen una dieta equilibrada basada en la química de las biomoléculas, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las biomoléculas? ¿Cómo lo aprendí? ¿Cómo se relaciona lo que como con la química de mi cuerpo? ¿Por qué los alimentos nativos de Bolivia son tan valiosos? ¿Qué cambiaré en mi alimentación? Valoramos la química de la vida y los alimentos de nuestros pueblos para cuidar la salud. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química de la vida y los alimentos nativos de Bolivia y asume hábitos de alimentación saludable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las biomoléculas (carbohidratos, lípidos, proteínas, ácidos nucleicos) y su función en los seres vivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica biomoléculas en alimentos, analiza la composición de alimentos nativos y propone una dieta equilibrada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la vida: las biomoléculas',
    'Estudio de las biomoléculas con pruebas de identificación en alimentos y el análisis de alimentos nativos de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Química y electricidad: pilas y litio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=3 AND titulo='La electroquímica: pilas, baterías y litio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Conectamos electrodos a una fruta ácida o a una solución y encendemos un LED, observando que una reacción química produce electricidad. Hablamos de las baterías del celular y del litio de Bolivia. Los estudiantes recuperan las reacciones redox de 3° T1 y descubren la electroquímica: la química convertida en electricidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ELECTROQUÍMICA: la relación entre las reacciones REDOX y la electricidad. Estudiamos la PILA o celda galvánica (genera corriente a partir de una reacción), las BATERÍAS recargables y la ELECTRÓLISIS (usa electricidad para producir reacciones, como el galvanizado). Destacamos el LITIO y las baterías de litio, el litio del SALAR DE UYUNI y su industrialización, y la electroquímica en la tecnología. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen una pila casera (con frutas o metales y una solución) y miden o comprueban la corriente que genera, explicando la reacción redox que ocurre. Investigan la importancia del litio de Bolivia para las baterías y la transición energética, analizando los desafíos de su industrialización, y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electroquímica y el litio? ¿Cómo lo aprendí? ¿Cómo una reacción química produce electricidad? ¿Por qué el litio de Bolivia es tan importante para el mundo? ¿Por qué conviene industrializarlo? Valoramos la electroquímica y el litio como oportunidad para el desarrollo soberano y sostenible de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el litio y la electroquímica como oportunidad para el desarrollo soberano y sostenible de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la electroquímica, la pila galvánica, las baterías, la electrólisis y la importancia del litio de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye una pila casera explicando su reacción redox e investiga la industrialización del litio de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química y electricidad: pilas y litio',
    'Estudio de la electroquímica con la construcción de una pila casera y la investigación del litio de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La química en la industria de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=3 AND titulo='La química en la industria y los recursos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Seguimos la transformación de una materia prima en un producto: de la caña al azúcar, del gas a la urea (fertilizante), del litio a la batería. Los estudiantes conversan sobre la diferencia entre exportar materia prima e industrializarla. Recuperan los recursos de Bolivia ya vistos y descubren el papel de la química industrial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA aplicada a la INDUSTRIA: los procesos químicos en la producción de alimentos, materiales, medicamentos, FERTILIZANTES y combustibles, y la transformación de las MATERIAS PRIMAS. Analizamos los RECURSOS de Bolivia y su INDUSTRIALIZACIÓN (gas, litio, minerales, biodiversidad), el VALOR AGREGADO y la SOBERANÍA PRODUCTIVA, con responsabilidad social y ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes investigan un proceso de la industria química en Bolivia (la planta de urea, la de litio, una industria de alimentos) y elaboran un diagrama de la transformación de la materia prima en producto, con su valor agregado. Analizan los beneficios y los retos ambientales de industrializar un recurso y presentan sus propuestas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química en la industria de Bolivia? ¿Cómo lo aprendí? ¿Por qué conviene dar valor agregado a nuestras materias primas? ¿Cómo equilibrar producción y cuidado ambiental? ¿Qué papel puede tener la química en el desarrollo de Bolivia? Valoramos la química como motor del desarrollo productivo y soberano con responsabilidad ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química como motor del desarrollo productivo y soberano de Bolivia con responsabilidad social y ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química industrial, la transformación de materias primas, el valor agregado y la industrialización de los recursos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un proceso de la industria química de Bolivia y elabora un diagrama de transformación con su valor agregado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química en la industria de Bolivia',
    'Estudio de la química industrial y la industrialización de los recursos de Bolivia con un diagrama de transformación y valor agregado.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Química, ambiente y salud"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=3 AND titulo='La química, el ambiente y la salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Revisamos las etiquetas de productos cotidianos (alimentos con aditivos, medicamentos, productos de limpieza) y casos de contaminación química de la región (minería, agroquímicos, residuos). Los estudiantes conversan sobre los beneficios y los riesgos de la química. Cierran el año relacionando la química con el ambiente y la salud de manera crítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la relación entre la QUÍMICA, el AMBIENTE y la SALUD: la CONTAMINACIÓN química del agua, el aire y el suelo y sus efectos, los RESIDUOS PELIGROSOS y su manejo, y la QUÍMICA VERDE y los procesos sostenibles. Estudiamos la química en los ALIMENTOS (aditivos, conservantes) y en los MEDICAMENTOS (uso responsable, riesgos de la AUTOMEDICACIÓN), con conciencia crítica al servicio de la salud y el Vivir Bien. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes investigan un problema de química y salud o ambiente de su comunidad (contaminación minera, agroquímicos, mal manejo de medicamentos o residuos) y elaboran una campaña informativa o una propuesta de solución con criterios de química verde y uso responsable, que difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química, el ambiente y la salud? ¿Cómo lo aprendí? ¿Por qué la química puede ayudar o dañar según cómo se use? ¿Por qué es peligrosa la automedicación? ¿Cómo uso los productos químicos con responsabilidad? Valoramos la química al servicio de la salud y el ambiente con conciencia crítica y responsabilidad al cerrar el tercer grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el uso responsable de los productos químicos y medicamentos y el compromiso con la química verde y el cuidado de la salud y el ambiente.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la contaminación química, la química verde y el uso responsable de los aditivos y medicamentos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un problema de química y salud o ambiente de su comunidad y elabora una campaña o propuesta de solución responsable.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química, ambiente y salud',
    'Estudio de la química ambiental y de la salud con una campaña sobre un problema de química y salud o ambiente de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '3°' AND c.trimestre = 3;

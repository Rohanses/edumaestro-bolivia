-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bq — Secundaria · Química · 4° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: la electroquímica cuantitativa, las reacciones orgánicas,
--   la bioquímica y la química, la industria y la sostenibilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','4°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la electroquímica, las reacciones orgánicas, la bioquímica y la química industrial sostenible, a través de la investigación, para comprender las transformaciones de la materia y promover su aprovechamiento responsable y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en electroquímica, química orgánica, bioquímica e industria. Verbo: Desarrollamos.'),
('Secundaria','Química','4°',3,1,
 'Investigamos las celdas y la electrólisis, las reacciones de los compuestos orgánicos, las biomoléculas y los procesos de la vida y la química industrial sostenible, mediante experimentos, para relacionar la química con la energía, la salud, la producción y el ambiente al concluir el cuarto grado.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','4°',3,
 'La electroquímica',
 'La relación entre las reacciones redox y la electricidad. Las celdas galvánicas o pilas: los electrodos (ánodo y cátodo), el puente salino y la generación de corriente. Los potenciales de reducción y la espontaneidad de las reacciones (noción). La electrólisis y las celdas electrolíticas. Las leyes de Faraday (noción). Las aplicaciones: las baterías, el galvanizado, la electrometalurgia. El litio y las baterías de litio y su industrialización en Bolivia. La corrosión y su prevención.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','4°',3,
 'Las reacciones orgánicas',
 'La reactividad de los compuestos orgánicos. Los principales tipos de reacciones orgánicas: sustitución, adición, eliminación, oxidación y combustión. La esterificación (formación de ésteres) y la saponificación (los jabones). La polimerización y la formación de polímeros. La importancia de las reacciones orgánicas en la industria (plásticos, fármacos, alimentos, combustibles) y en los procesos de la vida. La química orgánica al servicio de la producción.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','4°',3,
 'La bioquímica y los procesos de la vida',
 'La bioquímica como la química de los seres vivos. Las biomoléculas y su estructura química: carbohidratos, lípidos, proteínas y ácidos nucleicos. Las enzimas como catalizadores biológicos. El metabolismo: el anabolismo y el catabolismo. La química de la respiración celular y la fotosíntesis. La nutrición desde la química. Las vitaminas y los minerales. La bioquímica de la salud y la alimentación con los alimentos de Bolivia.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','4°',3,
 'La química, la industria y la sostenibilidad',
 'La química industrial y los grandes procesos de producción. La química verde y los principios de la sostenibilidad: prevención, eficiencia, energías limpias, materiales renovables. La industrialización de los recursos de Bolivia con valor agregado (litio, gas, minerales, biodiversidad). La gestión de los residuos químicos y la economía circular. La química, la ética y la responsabilidad ambiental y social. La química al servicio del Vivir Bien y el desarrollo sostenible.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Química y electricidad: la electroquímica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=3 AND titulo='La electroquímica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Armamos una pila casera con metales y una fruta o solución y encendemos un LED; hablamos de las baterías del celular y del litio del salar de Uyuni. Los estudiantes ven que una reacción química genera electricidad y viceversa. Recuperan las reacciones redox y la electroquímica básica de 3° y las profundizan. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ELECTROQUÍMICA: la relación entre las reacciones REDOX y la electricidad, las CELDAS GALVÁNICAS o pilas (ÁNODO, CÁTODO, puente salino), los POTENCIALES de reducción y la ESPONTANEIDAD, la ELECTRÓLISIS y las celdas electrolíticas y las LEYES DE FARADAY. Estudiamos las aplicaciones (BATERÍAS, galvanizado, electrometalurgia), el LITIO de Bolivia y la CORROSIÓN y su prevención. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen una celda galvánica e identifican el ánodo, el cátodo y el sentido de la corriente, explicando las semirreacciones redox. Investigan la electroquímica del litio y la importancia de su industrialización para Bolivia, o realizan un galvanizado/electrólisis sencillo, y presentan sus resultados y análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electroquímica? ¿Cómo lo aprendí? ¿Cómo una reacción química produce electricidad? ¿Por qué el litio de Bolivia es tan estratégico para las baterías y la transición energética? ¿Cómo prevengo la corrosión? Valoramos la electroquímica y el litio como oportunidad para el desarrollo soberano y sostenible de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la electroquímica y el litio como oportunidad para el desarrollo soberano y sostenible de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las celdas galvánicas, los potenciales de reducción, la electrólisis, las leyes de Faraday y la importancia del litio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye una celda galvánica explicando sus semirreacciones e investiga la electroquímica e industrialización del litio de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química y electricidad: la electroquímica',
    'Estudio de la electroquímica (celdas, electrólisis, Faraday) con la construcción de una celda y la electroquímica del litio.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cuando el carbono reacciona: reacciones orgánicas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=3 AND titulo='Las reacciones orgánicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de procesos conocidos: la elaboración de jabón a partir de grasa, el aroma de un éster en una fruta, la fabricación de plásticos, la combustión de un combustible. Los estudiantes ven que los compuestos del carbono reaccionan de maneras características. Recuperan la química orgánica de 3° y profundizan en las reacciones orgánicas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la reactividad de los compuestos orgánicos y los tipos de REACCIONES ORGÁNICAS: SUSTITUCIÓN, ADICIÓN, ELIMINACIÓN, oxidación y COMBUSTIÓN. Estudiamos la ESTERIFICACIÓN (formación de ésteres), la SAPONIFICACIÓN (los jabones) y la POLIMERIZACIÓN. Reconocemos la importancia de estas reacciones en la industria (plásticos, fármacos, alimentos, combustibles) y en los procesos de la vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican y clasifican reacciones orgánicas en ejemplos dados y realizan o documentan una reacción orgánica sencilla (la elaboración de un jabón por saponificación, o un éster aromático), explicando el proceso. Investigan un producto de la industria orgánica (un plástico, un fármaco, un biocombustible) y su química, presentando sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones orgánicas? ¿Cómo lo aprendí? ¿Cómo se transforma la materia orgánica en jabones, plásticos o medicamentos? ¿Qué reacciones orgánicas ocurren en mi cuerpo y en la industria? Valoramos la química orgánica como base de innumerables productos y procesos de la vida y la producción. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora la química orgánica como base de los productos y procesos de la vida y la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los tipos de reacciones orgánicas (sustitución, adición, eliminación, esterificación, saponificación, polimerización).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica reacciones orgánicas y realiza una reacción sencilla (jabón o éster) explicando el proceso químico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuando el carbono reacciona: reacciones orgánicas',
    'Estudio de las reacciones orgánicas con la elaboración de un jabón o un éster y la investigación de un producto industrial.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La química de la vida: bioquímica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=3 AND titulo='La bioquímica y los procesos de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hacemos pruebas sencillas en alimentos (el yodo con el almidón, la grasa que mancha el papel) y conversamos sobre cómo el cuerpo transforma la comida en energía. Los estudiantes relacionan la química con la vida. Recuperan las biomoléculas de Química 3° y de Biología 4° y las integran en la bioquímica de los procesos de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la BIOQUÍMICA y las BIOMOLÉCULAS y su estructura química (CARBOHIDRATOS, LÍPIDOS, PROTEÍNAS, ÁCIDOS NUCLEICOS), las ENZIMAS como BIOCATALIZADORES y el METABOLISMO (ANABOLISMO y CATABOLISMO). Estudiamos la química de la RESPIRACIÓN celular y la FOTOSÍNTESIS, la NUTRICIÓN desde la química, las VITAMINAS y minerales, y la bioquímica de la salud y los alimentos de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan pruebas de identificación de biomoléculas en alimentos y analizan la composición bioquímica de alimentos nativos de Bolivia (quinua, tarwi, cañahua) y su valor nutritivo. Investigan cómo actúa una enzima (la digestión de un alimento) y proponen una dieta equilibrada con base bioquímica, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la bioquímica? ¿Cómo lo aprendí? ¿Cómo la química explica los procesos de la vida? ¿Cómo se relaciona lo que como con mi metabolismo? ¿Por qué son valiosos los alimentos nativos de Bolivia? Valoramos la bioquímica para comprender y cuidar la vida y la salud con la riqueza alimentaria de nuestros pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la bioquímica para cuidar la vida y la salud y aprecia la riqueza alimentaria de los pueblos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las biomoléculas, las enzimas, el metabolismo y la química de la respiración y la fotosíntesis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica biomoléculas en alimentos, analiza la bioquímica de alimentos nativos y propone una dieta equilibrada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la vida: bioquímica',
    'Estudio de la bioquímica y el metabolismo con pruebas en alimentos y el análisis bioquímico de alimentos nativos de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Química verde: industria y sostenibilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=3 AND titulo='La química, la industria y la sostenibilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos dos formas de producir: una que contamina y desperdicia y otra que reutiliza, ahorra energía y reduce residuos. Hablamos de la industrialización del litio y el gas de Bolivia. Los estudiantes integran toda la química del año para pensar una industria sostenible. Cierran el cuarto grado con la mirada en la química verde. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA INDUSTRIAL y los grandes procesos de producción, y la QUÍMICA VERDE y sus principios (prevención, EFICIENCIA, energías limpias, materiales renovables). Estudiamos la INDUSTRIALIZACIÓN de los recursos de Bolivia con VALOR AGREGADO (litio, gas, minerales, biodiversidad), la gestión de RESIDUOS químicos y la ECONOMÍA CIRCULAR, y la química, la ética y la responsabilidad para el Vivir Bien. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes analizan un proceso productivo de su contexto o de Bolivia (la industrialización del litio, una industria local) y proponen mejoras según los principios de la química verde (reducir residuos, ahorrar energía, usar materiales renovables). Elaboran una propuesta de industria sostenible con valor agregado para Bolivia y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química industrial y la sostenibilidad? ¿Cómo lo aprendí? ¿Por qué la industria debe ser sostenible? ¿Cómo dar valor agregado a nuestros recursos cuidando el ambiente? ¿Qué papel puede tener la química en el futuro de Bolivia? Valoramos la química verde como camino para un desarrollo productivo, soberano y sostenible, al cerrar el cuarto grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química verde como camino para un desarrollo productivo, soberano y sostenible y asume la responsabilidad ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química industrial, los principios de la química verde, la industrialización con valor agregado y la economía circular.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Analiza un proceso productivo y propone mejoras de química verde y una industria sostenible con valor agregado para Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química verde: industria y sostenibilidad',
    'Estudio de la química industrial y la química verde con una propuesta de industria sostenible con valor agregado para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '4°' AND c.trimestre = 3;

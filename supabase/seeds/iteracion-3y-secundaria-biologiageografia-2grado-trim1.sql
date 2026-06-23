-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3y — Secundaria · Biología-Geografía · 2° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec: la química de la vida (biomoléculas), la célula
--   y la división celular, la geografía física del mundo y la geografía
--   física de América.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','2°',1,1,
 'Desarrollamos la comprensión científica de la vida y del planeta mediante el estudio de la composición química de los seres vivos, la célula y su división, y la geografía física del mundo y de América, para fortalecer el pensamiento científico y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en biomoléculas, división celular y geografía física. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','2°',1,1,
 'Investigamos las biomoléculas de la vida, los procesos de la división celular y el relieve, la hidrografía y los climas del mundo y de América, relacionando la biología y la geografía con la conservación de la vida y el territorio, para asumir una conciencia ambiental crítica.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y relación vida-territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','2°',1,
 'La composición química de los seres vivos',
 'La materia viva y los bioelementos (primarios y secundarios, oligoelementos). Las biomoléculas inorgánicas: el agua y sus propiedades para la vida, y las sales minerales. Las biomoléculas orgánicas: glúcidos (carbohidratos), lípidos, proteínas y ácidos nucleicos (ADN y ARN). La función de cada biomolécula en el organismo. La relación entre la alimentación y los nutrientes.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','2°',1,
 'La célula y la división celular',
 'Repaso de la estructura celular y profundización en las funciones de los organelos. La membrana celular y el transporte (difusión, ósmosis, transporte activo). El ciclo celular. La división celular: la mitosis (fases y función de crecimiento y reparación) y la meiosis (formación de gametos y variabilidad). La importancia de la división celular para el crecimiento, la reproducción y la herencia.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','2°',1,
 'La geografía física del mundo',
 'La geografía física y sus ramas. Los continentes y los océanos. El relieve mundial: las grandes cordilleras, mesetas y llanuras. La hidrografía mundial: los principales ríos, lagos y cuencas. Los grandes conjuntos climáticos del planeta (cálidos, templados, fríos) y los biomas. La representación cartográfica del mundo y la interpretación de mapas físicos.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','2°',1,
 'La geografía física de América',
 'América como continente: su ubicación, división (del Norte, Central, del Sur y el Caribe) y extensión. El relieve de América: las grandes cadenas montañosas (Rocosas y Andes), escudos, mesetas y llanuras. La hidrografía americana (Amazonas, Paraná, Misisipi). Los climas y las regiones naturales de América. La ubicación de Bolivia en el continente y su relación con los países vecinos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La química de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=1 AND titulo='La composición química de los seres vivos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de una pregunta cotidiana: ¿de qué estamos hechos los seres vivos? Leemos la etiqueta nutricional de un alimento (carbohidratos, grasas, proteínas) y conversamos sobre por qué necesitamos cada nutriente. Los estudiantes recuperan lo que saben de la célula de 1° y descubren que la vida también se explica desde las sustancias químicas que la forman. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los BIOELEMENTOS y las BIOMOLÉCULAS. Estudiamos las inorgánicas: el AGUA y sus propiedades para la vida y las SALES MINERALES. Y las orgánicas: GLÚCIDOS (energía), LÍPIDOS (reserva y estructura), PROTEÍNAS (estructura y enzimas) y ÁCIDOS NUCLEICOS (ADN y ARN, información genética). Relacionamos cada biomolécula con su función en el organismo y con los nutrientes de la alimentación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes elaboran un cuadro o infografía de las biomoléculas (tipo, función, ejemplos y alimentos donde se encuentran). Analizan menús reales de su alimentación identificando qué biomoléculas aportan y proponen una dieta equilibrada para la adolescencia. Presentan sus trabajos relacionando la química de la vida con la salud. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las biomoléculas de la vida? ¿Cómo lo aprendí? ¿Por qué el agua es tan importante para los seres vivos? ¿Cómo se relaciona lo que como con las biomoléculas que mi cuerpo necesita? ¿Qué cambiaría en mi alimentación? Valoramos el conocimiento científico para cuidar la vida y la salud propia y comunitaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento científico de la vida para cuidar la salud propia y comunitaria y asume hábitos de alimentación saludable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los bioelementos y las biomoléculas inorgánicas y orgánicas y la función de cada una en los seres vivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Clasifica las biomoléculas según su función, las relaciona con los alimentos y propone una alimentación equilibrada con base científica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la vida',
    'Estudio de los bioelementos y las biomoléculas con una infografía y el análisis de la alimentación equilibrada en la adolescencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La célula que se multiplica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=1 AND titulo='La célula y la división celular';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo cicatriza una herida, cómo crece una planta desde una semilla o cómo un niño se convierte en adolescente. Los estudiantes se preguntan: ¿de dónde salen las nuevas células? Recuperan la teoría celular de 1° ("toda célula proviene de otra célula") y descubren que las células se dividen, y que no todas las divisiones son iguales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Profundizamos las funciones de los ORGANELOS y la MEMBRANA y el TRANSPORTE (difusión, ósmosis, transporte activo). Estudiamos el CICLO CELULAR y la DIVISIÓN CELULAR: la MITOSIS (sus fases y su función de crecimiento y reparación, originando células idénticas) y la MEIOSIS (la formación de gametos y la variabilidad). Relacionamos la división celular con el crecimiento, la reproducción y la herencia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema o modelo (con plastilina, papel o dibujo) de las fases de la mitosis y comparan mitosis y meiosis en un cuadro (número de células, cromosomas, función). Relacionan la mitosis con la cicatrización y el crecimiento y la meiosis con la reproducción, y presentan sus modelos explicando el proceso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la célula y la división celular? ¿Cómo lo aprendí? ¿Por qué es importante que las células se dividan? ¿Qué diferencia hay entre la mitosis y la meiosis y para qué sirve cada una? ¿Cómo se relaciona esto con mi propio crecimiento? Valoramos la maravilla de los procesos de la vida y el conocimiento que nos ayuda a comprenderla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro y rigor científico ante los procesos de la vida y valora el conocimiento de la célula para comprender el cuerpo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el transporte de membrana, el ciclo celular y las diferencias y funciones de la mitosis y la meiosis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa y explica las fases de la mitosis, compara mitosis y meiosis y relaciona la división celular con el crecimiento y la herencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La célula que se multiplica',
    'Estudio de la división celular (mitosis y meiosis) con modelos de las fases y la comparación de ambos procesos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El rostro físico del planeta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=1 AND titulo='La geografía física del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapamundi físico y un planisferio. Los estudiantes localizan continentes y océanos, identifican zonas de montaña, desierto y selva por sus colores y se preguntan por qué el planeta tiene formas tan distintas. Recuperan lo aprendido sobre el relieve de Bolivia en 1° y amplían la mirada al mundo entero. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOGRAFÍA FÍSICA y sus ramas. Estudiamos los CONTINENTES y OCÉANOS, el RELIEVE mundial (grandes cordilleras, mesetas y llanuras) y la HIDROGRAFÍA mundial (principales ríos, lagos y cuencas). Presentamos los grandes CONJUNTOS CLIMÁTICOS del planeta (cálidos, templados, fríos) y los BIOMAS, y la interpretación de los mapas físicos y la cartografía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes rotulan un mapamundi físico mudo con los continentes, océanos, principales cordilleras y ríos, y elaboran una ficha de un bioma o conjunto climático (ubicación, clima, vegetación, fauna). En grupos, comparan dos regiones del mundo muy diferentes y explican por qué el clima y el relieve condicionan la vida. Presentan sus mapas y fichas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física del mundo? ¿Cómo lo aprendí? ¿Por qué el relieve y el clima varían tanto en el planeta? ¿Cómo me ayuda saber leer un mapa físico? ¿Qué relación hay entre el medio físico y las formas de vida? Valoramos el planeta como nuestra casa común y la geografía para comprenderlo y cuidarlo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el planeta como casa común y la geografía como medio para comprender y cuidar la diversidad física de la Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los continentes y océanos, el relieve y la hidrografía mundial y los grandes conjuntos climáticos y biomas del planeta.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Localiza y rotula elementos físicos en mapas mundiales, interpreta mapas físicos y relaciona el medio físico con las formas de vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El rostro físico del planeta',
    'Estudio de la geografía física del mundo (relieve, hidrografía y climas) con el rotulado de mapas y fichas de biomas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "América, nuestro continente"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=1 AND titulo='La geografía física de América';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa de América y ubicamos Bolivia. Los estudiantes trazan con el dedo la cordillera de los Andes desde Venezuela hasta el sur y el recorrido del río Amazonas, y conversan sobre la enorme variedad de paisajes del continente. Recuperan la ubicación de Bolivia en Sudamérica vista en 1° y amplían al conjunto de América. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la geografía de AMÉRICA: su ubicación, división (del Norte, Central, del Sur y el Caribe) y extensión. Estudiamos el RELIEVE americano (las Rocosas y los Andes, escudos, mesetas y llanuras), la HIDROGRAFÍA (Amazonas, Paraná, Misisipi) y los CLIMAS y REGIONES NATURALES de América. Situamos a BOLIVIA en el continente y su relación con los países vecinos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa físico de América rotulando relieve, ríos y regiones naturales, y una ficha comparativa de dos regiones (por ejemplo la Amazonía y los Andes). Analizan cómo la posición de Bolivia (sin litoral, andino-amazónica) influye en su geografía y su producción, y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física de América? ¿Cómo lo aprendí? ¿Cómo influye el relieve y el clima de América en la vida de sus pueblos? ¿Qué significa para Bolivia su ubicación en el continente? ¿Por qué es importante conocer nuestro continente? Valoramos a América como espacio de unidad, diversidad y hermandad de los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora a América como espacio de diversidad y hermandad de los pueblos y reconoce la ubicación de Bolivia en el continente.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la división, el relieve, la hidrografía y las regiones naturales de América y la posición geográfica de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora mapas físicos de América, compara regiones naturales y analiza la influencia de la ubicación de Bolivia en su geografía.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'América, nuestro continente',
    'Estudio de la geografía física de América con mapas físicos y el análisis de la ubicación geográfica de Bolivia en el continente.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '2°' AND c.trimestre = 1;

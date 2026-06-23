-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3af — Secundaria · Química · 2° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1 (estructura/enlace) → FUNCIONES QUÍMICAS
--   INORGÁNICAS y NOMENCLATURA: números de oxidación y funciones, óxidos,
--   hidróxidos y ácidos, y sales.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','2°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de los números de oxidación y las funciones químicas inorgánicas —óxidos, hidróxidos, ácidos y sales—, su formulación y nomenclatura, a través de la experimentación, para comprender la composición de la materia y su aplicación en la vida y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en funciones químicas y nomenclatura inorgánica. Verbo: Desarrollamos.'),
('Secundaria','Química','2°',2,1,
 'Investigamos las funciones químicas inorgánicas y aplicamos los números de oxidación a la formulación y nomenclatura de óxidos, hidróxidos, ácidos y sales, mediante experimentos, para relacionar la química con la salud, la industria y los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','2°',2,
 'Números de oxidación y funciones químicas',
 'El número o estado de oxidación: concepto y reglas para asignarlo. Los números de oxidación más comunes de los elementos. La valencia y su relación con el número de oxidación. Las funciones químicas inorgánicas como familias de compuestos con propiedades comunes. El panorama de las funciones: óxidos, hidróxidos, ácidos y sales. La importancia de la nomenclatura como lenguaje universal de la química.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',2,
 'Los óxidos',
 'La función óxido: combinación de un elemento con el oxígeno. Los óxidos básicos o metálicos (metal + oxígeno) y los óxidos ácidos o anhídridos (no metal + oxígeno). La formulación de óxidos a partir de los números de oxidación. La nomenclatura (tradicional y de uso común). Los óxidos en la vida cotidiana: la corrosión, la cal, el dióxido de carbono. La relación de los óxidos con el ambiente.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',2,
 'Hidróxidos y ácidos',
 'La función hidróxido o base: óxido básico + agua (grupo OH). La formulación y nomenclatura de los hidróxidos. La función ácido: los hidrácidos (H + no metal) y los oxácidos (óxido ácido + agua). La formulación y nomenclatura de los ácidos. Los ácidos y las bases en la vida diaria (ácido del estómago, jabones, limpieza). La escala de pH (repaso) y la seguridad en su manejo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',2,
 'Las sales',
 'La función sal: producto de la reacción de un ácido con una base (neutralización) o un metal. Las sales y su composición (catión metálico + anión). La formulación y nomenclatura de las sales más comunes. Las sales en la vida cotidiana: la sal de mesa (NaCl), el bicarbonato, los fertilizantes, el salar de Uyuni. La importancia de las sales en la salud, la alimentación y la producción de Bolivia.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El lenguaje de los compuestos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=2 AND titulo='Números de oxidación y funciones químicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Leemos etiquetas de productos cotidianos (hidróxido de sodio en un destapador, ácido cítrico en un jugo, óxido de zinc en una crema) y notamos que los compuestos tienen nombres con un patrón. Los estudiantes se preguntan cómo se nombran las sustancias y por qué. Recuperan el enlace químico de 2° T1 y descubren que existe un "lenguaje" ordenado para nombrar los compuestos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el NÚMERO o ESTADO DE OXIDACIÓN: su concepto y las REGLAS para asignarlo, y los números de oxidación más comunes. Relacionamos la VALENCIA con el número de oxidación. Presentamos las FUNCIONES QUÍMICAS INORGÁNICAS como familias de compuestos con propiedades comunes (ÓXIDOS, HIDRÓXIDOS, ÁCIDOS y SALES) y destacamos la NOMENCLATURA como lenguaje universal de la química. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes determinan el número de oxidación de elementos en distintos compuestos aplicando las reglas, y clasifican una lista de compuestos cotidianos según su función química. Elaboran un esquema o mapa de las cuatro funciones inorgánicas con ejemplos del entorno y lo presentan, explicando para qué sirve la nomenclatura. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números de oxidación y las funciones químicas? ¿Cómo lo aprendí? ¿Por qué la química necesita un lenguaje universal para nombrar los compuestos? ¿Cómo me ayuda a entender las etiquetas de los productos? ¿Qué me costó de las reglas? Valoramos el lenguaje preciso de la química como herramienta para comunicarnos en la ciencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el lenguaje preciso de la química como herramienta de comunicación científica y demuestra rigor al aplicar las reglas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el número de oxidación, sus reglas y las cuatro funciones químicas inorgánicas como familias de compuestos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Determina números de oxidación aplicando las reglas y clasifica compuestos cotidianos según su función química.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El lenguaje de los compuestos',
    'Estudio de los números de oxidación y las funciones químicas inorgánicas con la clasificación de compuestos cotidianos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los óxidos: el oxígeno se combina"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=2 AND titulo='Los óxidos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos un clavo oxidado, la cal de la construcción y el aire que exhalamos (con CO₂). Los estudiantes notan que en todos hay oxígeno combinado con otro elemento. Recuperan la oxidación vista en 1° y descubren la función óxido y la diferencia entre los que se forman con metales y con no metales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la función ÓXIDO (elemento + OXÍGENO). Distinguimos los ÓXIDOS BÁSICOS o metálicos (metal + oxígeno) y los ÓXIDOS ÁCIDOS o anhídridos (no metal + oxígeno). Aprendemos a FORMULAR óxidos a partir de los números de oxidación (cruzando valencias) y su NOMENCLATURA (tradicional y de uso común). Relacionamos los óxidos con la corrosión, la cal y el CO₂ y su efecto en el ambiente. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes formulan y nombran óxidos básicos y ácidos a partir de distintos elementos y sus números de oxidación, y clasifican óxidos dados en básicos o ácidos. Investigan un óxido del contexto (el óxido de hierro de la corrosión o el CO₂ del efecto invernadero) y su impacto, y presentan sus formulaciones y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los óxidos? ¿Cómo lo aprendí? ¿Por qué se forman óxidos distintos con metales y no metales? ¿Cómo se relaciona la corrosión o el CO₂ con la química y el ambiente? ¿Qué me costó al formular? Valoramos la química para comprender fenómenos cotidianos y cuidar el ambiente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química para comprender fenómenos cotidianos y asume una actitud de cuidado ambiental frente a la contaminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la función óxido, la diferencia entre óxidos básicos y ácidos y su formulación y nomenclatura.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Formula y nombra óxidos básicos y ácidos a partir de los números de oxidación y los relaciona con fenómenos del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los óxidos: el oxígeno se combina',
    'Estudio de los óxidos básicos y ácidos con su formulación y nomenclatura y la relación con la corrosión y el ambiente.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Ácidos y bases: dos familias opuestas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=2 AND titulo='Hidróxidos y ácidos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Probamos con un indicador natural (col morada o papel indicador) varias sustancias caseras: limón, vinagre, jabón, bicarbonato disuelto. Los estudiantes observan los cambios de color y agrupan las sustancias en dos familias: las ácidas y las básicas. Recuperan los ácidos y bases de 1° y avanzan hacia su formulación química. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la función HIDRÓXIDO o BASE (óxido básico + agua, grupo OH) y su formulación y NOMENCLATURA. Estudiamos la función ÁCIDO: los HIDRÁCIDOS (H + no metal) y los OXÁCIDOS (óxido ácido + agua) y su formulación y nomenclatura. Relacionamos ácidos y bases con la vida diaria (ácido estomacal, jabones, limpieza), repasamos la escala de pH y la SEGURIDAD en su manejo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes formulan y nombran hidróxidos y ácidos sencillos a partir de los elementos y sus números de oxidación, y construyen una escala de pH con los resultados de su prueba con indicadores. Relacionan cada sustancia probada con su función y su pH, y proponen recomendaciones de manejo seguro de ácidos y bases del hogar, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los hidróxidos y los ácidos? ¿Cómo lo aprendí? ¿Por qué es importante conocer si una sustancia es ácida o básica? ¿Cómo manejo con seguridad estos productos en casa? ¿Dónde están presentes en la salud y la limpieza? Valoramos la química para usar con seguridad y responsabilidad las sustancias de la vida cotidiana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el manejo seguro y responsable de ácidos y bases del hogar y valora la química para el cuidado de la salud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las funciones hidróxido y ácido (hidrácidos y oxácidos), su formulación, nomenclatura y la escala de pH.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Formula y nombra hidróxidos y ácidos, identifica sustancias ácidas y básicas con indicadores y construye una escala de pH.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ácidos y bases: dos familias opuestas',
    'Estudio de los hidróxidos y los ácidos con indicadores naturales, la escala de pH y su formulación y nomenclatura.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Las sales: del laboratorio al salar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=2 AND titulo='Las sales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de la sal de mesa, el bicarbonato y los fertilizantes, y de la imagen del salar de Uyuni. Los estudiantes conversan sobre el valor de las sales en la alimentación, la salud y la economía de Bolivia. Recuperan la neutralización ácido-base de 1° y descubren que de esa reacción nacen las sales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la función SAL como producto de la reacción de un ÁCIDO con una BASE (NEUTRALIZACIÓN: ácido + base → sal + agua) o de un metal con un ácido. Estudiamos la composición de las sales (catión metálico + anión) y su FORMULACIÓN y NOMENCLATURA. Destacamos las sales cotidianas (NaCl, bicarbonato, fertilizantes) y la importancia del SALAR DE UYUNI y el litio para Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes escriben ecuaciones de neutralización sencillas y formulan y nombran las sales resultantes, y realizan o documentan una neutralización casera (vinagre + bicarbonato) observando los productos. Investigan la importancia económica de las sales del salar de Uyuni para Bolivia y presentan sus formulaciones y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las sales? ¿Cómo lo aprendí? ¿Cómo se forma una sal a partir de un ácido y una base? ¿Por qué las sales del salar de Uyuni son tan importantes para Bolivia? ¿Dónde uso sales en mi vida diaria? Valoramos la química y los recursos de Bolivia como base para un desarrollo productivo con responsabilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora los recursos químicos de Bolivia (salar de Uyuni, litio) y su aprovechamiento para un desarrollo productivo responsable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la formación de las sales por neutralización, su composición y su formulación y nomenclatura.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Escribe ecuaciones de neutralización, formula y nombra sales e investiga la importancia de las sales de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las sales: del laboratorio al salar',
    'Estudio de las sales y la neutralización con su formulación y nomenclatura y la importancia del salar de Uyuni para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '2°' AND c.trimestre = 2;

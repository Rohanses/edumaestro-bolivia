-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bo — Secundaria · Química · 4° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec (mol, estequiometría básica, soluciones) →
--   química cuantitativa: los gases ideales, las soluciones y la
--   concentración, las propiedades coligativas y la estequiometría avanzada.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','4°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de los gases ideales, las soluciones y su concentración, las propiedades coligativas y la estequiometría avanzada, a través de la experimentación y la resolución de problemas, para comprender cuantitativamente la materia y su aplicación en la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en gases, soluciones cuantitativas y estequiometría. Verbo: Desarrollamos.'),
('Secundaria','Química','4°',1,1,
 'Investigamos el comportamiento de los gases, la concentración de las soluciones, las propiedades coligativas y los cálculos estequiométricos con reactivo limitante y rendimiento, mediante experimentos, para relacionar la química cuantitativa con la industria, la salud y el ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','4°',1,
 'El estado gaseoso y los gases ideales',
 'La teoría cinético-molecular de los gases. Las variables de estado (presión, volumen, temperatura, cantidad de sustancia). Las leyes de los gases (Boyle, Charles, Gay-Lussac y la ley combinada). La ley de Avogadro y el volumen molar. La ecuación de estado de los gases ideales (PV = nRT) y la constante R. Las mezclas de gases y las presiones parciales (noción). La resolución de problemas con gases en condiciones normales y del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','4°',1,
 'Las soluciones y la concentración',
 'Las soluciones y el proceso de disolución. La solubilidad y los factores que la afectan. Las unidades de concentración: porcentaje en masa (% m/m) y en volumen (% m/V), partes por millón (ppm), molaridad (M), molalidad (m) y normalidad (N, noción). La preparación de soluciones de concentración conocida y la dilución. Las soluciones en la salud, la industria y el ambiente. La resolución de problemas de concentración.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','4°',1,
 'Las propiedades coligativas',
 'Las propiedades coligativas de las soluciones: dependen de la cantidad de soluto, no de su naturaleza. El descenso de la presión de vapor. El aumento del punto de ebullición (ascenso ebulloscópico). El descenso del punto de congelación (descenso crioscópico). La presión osmótica y la ósmosis. Las aplicaciones: los anticongelantes, la conservación de alimentos (salazón), la diálisis, el suero fisiológico. Resolución de problemas sencillos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','4°',1,
 'La estequiometría avanzada',
 'Repaso de los cálculos estequiométricos. El reactivo limitante y el reactivo en exceso. El rendimiento de una reacción (teórico, real y porcentual). La pureza de los reactivos y su efecto en los cálculos. Los cálculos estequiométricos con masas, moles, volúmenes de gases y soluciones. La aplicación de la estequiometría a la producción industrial (dosificación, eficiencia, costos). La resolución de problemas integrados del contexto.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Los gases y sus leyes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=1 AND titulo='El estado gaseoso y los gases ideales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos cómo se infla un globo con aire caliente, cómo cuesta comprimir una jeringa tapada y cómo una lata sellada se deforma al cambiar la temperatura. Los estudiantes relacionan presión, volumen y temperatura de un gas. Recuperan las leyes de los gases de Física 3° y las profundizan con la ecuación de estado de los gases ideales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la TEORÍA CINÉTICO-MOLECULAR y las VARIABLES DE ESTADO (presión, volumen, temperatura, cantidad de sustancia). Estudiamos las LEYES DE LOS GASES (Boyle, Charles, Gay-Lussac y la ley combinada), la LEY DE AVOGADRO y el VOLUMEN MOLAR, la ECUACIÓN DE ESTADO de los gases ideales (PV = nRT) y la constante R, y las PRESIONES PARCIALES. Aplicamos todo a problemas en condiciones normales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas con las leyes de los gases y con la ecuación PV = nRT (calcular presión, volumen, temperatura o moles). Realizan una experiencia sencilla con un gas (un globo, una jeringa, la producción de CO₂ con bicarbonato y vinagre) y la interpretan con las leyes estudiadas, presentando sus cálculos y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los gases ideales? ¿Cómo lo aprendí? ¿Cómo se relacionan la presión, el volumen y la temperatura? ¿Qué me dice la ecuación PV = nRT? ¿Dónde aplico esto (neumáticos, globos, gas)? Valoramos la química cuantitativa para describir y predecir el comportamiento de la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y precisión en el cálculo y valora la química cuantitativa para describir y predecir el comportamiento de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las leyes de los gases, la ley de Avogadro, el volumen molar y la ecuación de estado de los gases ideales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas con las leyes de los gases y la ecuación PV = nRT e interpreta una experiencia con gases.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los gases y sus leyes',
    'Estudio de los gases ideales y la ecuación PV = nRT con problemas y una experiencia con gases del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Soluciones: medir la concentración"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=1 AND titulo='Las soluciones y la concentración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Leemos etiquetas que indican concentraciones: un suero "al 0,9 %", un desinfectante, un fertilizante con ppm. Los estudiantes notan que la concentración se mide de varias maneras y que importa mucho (un medicamento mal dosificado es peligroso). Recuperan las soluciones de 3° y profundizan en las unidades de concentración cuantitativas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las SOLUCIONES, el proceso de DISOLUCIÓN y la SOLUBILIDAD. Estudiamos las UNIDADES DE CONCENTRACIÓN: porcentaje en MASA (% m/m) y en VOLUMEN (% m/V), PARTES POR MILLÓN (ppm), MOLARIDAD (M), MOLALIDAD (m) y NORMALIDAD (N). Aprendemos a PREPARAR soluciones de concentración conocida y a realizar DILUCIONES, con aplicaciones en la salud, la industria y el ambiente. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas de concentración (calcular molaridad, % m/m, ppm) y de dilución, y preparan en el laboratorio o el aula una solución de molaridad conocida midiendo el soluto y el solvente. Investigan la concentración de una solución de uso real (un suero, un desinfectante) y verifican los cálculos, presentando su solución preparada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la concentración de las soluciones? ¿Cómo lo aprendí? ¿Por qué importa medir bien la concentración (en un medicamento, un suero)? ¿Qué unidad uso según el caso? ¿Cómo preparo una solución con precisión? Valoramos la química cuantitativa de las soluciones para la salud, la industria y el cuidado del ambiente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra precisión y responsabilidad al preparar soluciones y valora su importancia para la salud y la industria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las unidades de concentración (% m/m, ppm, molaridad, molalidad, normalidad) y la preparación y dilución de soluciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas de concentración y dilución y prepara una solución de molaridad conocida midiendo soluto y solvente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Soluciones: medir la concentración',
    'Estudio de las unidades de concentración con la resolución de problemas y la preparación de una solución de molaridad conocida.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las propiedades coligativas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=1 AND titulo='Las propiedades coligativas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Conversamos sobre por qué se echa sal a las calles con hielo en los países fríos, por qué el agua con sal hierve distinto y por qué se conservan los alimentos en salmuera. Los estudiantes notan que agregar un soluto cambia las propiedades del agua. Recuperan las soluciones y descubren las propiedades coligativas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las PROPIEDADES COLIGATIVAS (dependen de la CANTIDAD de soluto, no de su naturaleza): el descenso de la PRESIÓN DE VAPOR, el ASCENSO EBULLOSCÓPICO (aumento del punto de ebullición), el DESCENSO CRIOSCÓPICO (descenso del punto de congelación) y la PRESIÓN OSMÓTICA y la ÓSMOSIS. Estudiamos sus aplicaciones (anticongelantes, conservación por salazón, diálisis, suero fisiológico). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan o documentan una experiencia que muestre una propiedad coligativa (cómo cambia el punto de congelación o de ebullición del agua al agregar sal) y la interpretan. Investigan una aplicación real (la conservación de alimentos por salazón, el anticongelante, la ósmosis en las células) y la explican con las propiedades coligativas, presentándola. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las propiedades coligativas? ¿Cómo lo aprendí? ¿Por qué agregar un soluto cambia el punto de ebullición o congelación? ¿Cómo aprovechan esto la conservación de alimentos y la medicina? ¿Qué relación tiene con las células? Valoramos la química para entender y aprovechar fenómenos cotidianos de las soluciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra curiosidad científica y valora la química para comprender y aprovechar fenómenos cotidianos de las soluciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las propiedades coligativas (ebulloscopía, crioscopía, presión osmótica) y su dependencia de la cantidad de soluto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza una experiencia sobre una propiedad coligativa y explica una aplicación real con base en ellas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las propiedades coligativas',
    'Estudio de las propiedades coligativas con una experiencia sobre el punto de congelación/ebullición y una aplicación real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Estequiometría avanzada: límite y rendimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=1 AND titulo='La estequiometría avanzada';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Usamos una analogía: para armar bicicletas necesitamos 2 ruedas por cuadro; si tenemos 10 cuadros y 12 ruedas, ¿cuántas bicicletas salen y qué sobra? Los estudiantes ven que un ingrediente "limita" la producción. Recuperan la estequiometría de 3° y la profundizan con el reactivo limitante, el rendimiento y la pureza. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ESTEQUIOMETRÍA avanzada: el REACTIVO LIMITANTE y el reactivo en EXCESO, el RENDIMIENTO de una reacción (teórico, real y PORCENTUAL) y la PUREZA de los reactivos y su efecto. Realizamos cálculos con masas, moles, VOLÚMENES DE GASES y SOLUCIONES, y aplicamos la estequiometría a la PRODUCCIÓN INDUSTRIAL (dosificación, eficiencia, costos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas estequiométricos avanzados (identificar el reactivo limitante, calcular el rendimiento porcentual, considerar la pureza) integrando masas, moles, gases y soluciones. Aplican la estequiometría a un caso de producción del contexto (cuánto producto se obtiene y cuánto reactivo se necesita), y presentan sus cálculos justificados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estequiometría avanzada? ¿Cómo lo aprendí? ¿Por qué un reactivo limita la cantidad de producto? ¿Por qué el rendimiento real suele ser menor al teórico? ¿Cómo ayuda esto a no desperdiciar en la producción? Valoramos la química cuantitativa para una producción eficiente, económica y responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química cuantitativa para una producción eficiente y responsable y demuestra rigor en la resolución de problemas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el reactivo limitante, el rendimiento (teórico, real, porcentual) y la pureza en los cálculos estequiométricos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas estequiométricos con reactivo limitante, rendimiento y pureza integrando masas, gases y soluciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Estequiometría avanzada: límite y rendimiento',
    'Estudio de la estequiometría avanzada (reactivo limitante, rendimiento, pureza) con problemas integrados de producción.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '4°' AND c.trimestre = 1;

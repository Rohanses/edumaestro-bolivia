-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ag — Secundaria · Química · 2° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: las reacciones químicas y el balanceo de ecuaciones,
--   la cantidad de sustancia (el mol y la masa molar), la estequiometría y
--   las soluciones y la concentración.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','2°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las reacciones químicas y su balanceo, la cantidad de sustancia, la estequiometría y las soluciones, a través de la experimentación y la resolución de problemas, para comprender las transformaciones de la materia y su aplicación en la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en reacciones, mol, estequiometría y soluciones. Verbo: Desarrollamos.'),
('Secundaria','Química','2°',3,1,
 'Investigamos las reacciones químicas, el concepto de mol, los cálculos estequiométricos y la concentración de las soluciones, mediante experimentos y la resolución de problemas, para relacionar la química con la industria, la salud y los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','2°',3,
 'Las reacciones químicas y el balanceo',
 'La reacción química: reactivos y productos. La ecuación química y su significado. La ley de conservación de la masa (Lavoisier). El balanceo de ecuaciones por tanteo (igualar el número de átomos de cada elemento). Los tipos de reacciones: combinación, descomposición, sustitución y doble sustitución. Las reacciones en la vida cotidiana y la producción (combustión, fermentación, neutralización).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',3,
 'La cantidad de sustancia: el mol',
 'La necesidad de contar partículas muy pequeñas. El mol como unidad de cantidad de sustancia. El número de Avogadro (6,02 × 10²³). La masa atómica y la masa molecular. La masa molar (g/mol) y su cálculo a partir de la fórmula. La relación entre masa, mol y número de partículas. La aplicación de la notación científica (Matemática 2°) a las magnitudes químicas.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',3,
 'Introducción a la estequiometría',
 'La estequiometría como cálculo de las cantidades en las reacciones. Las relaciones molares en una ecuación balanceada (coeficientes). Los cálculos sencillos: de mol a mol y de masa a masa. La interpretación cuantitativa de una reacción química. La importancia de la estequiometría en la industria y la producción (rendimiento, dosificación). Resolución de problemas del contexto.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','2°',3,
 'Las soluciones y la concentración',
 'Las soluciones: soluto y solvente. Soluciones diluidas, concentradas y saturadas. La solubilidad y los factores que la afectan (temperatura, agitación). La concentración de una solución: porcentaje en masa (% m/m) y la molaridad (noción y cálculo sencillo). La preparación de soluciones. Las soluciones en la vida cotidiana, la salud (sueros) y la industria. La dilución.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las ecuaciones de la materia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=3 AND titulo='Las reacciones químicas y el balanceo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Realizamos o vemos una reacción sencilla (vinagre + bicarbonato, o la oxidación de un metal) y la describimos: qué había antes (reactivos) y qué se formó (productos). Pesamos, si es posible, antes y después en un sistema cerrado. Los estudiantes recuperan los cambios químicos de 1° y descubren que una reacción se puede escribir como una ecuación que debe "cuadrar". (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la REACCIÓN QUÍMICA (reactivos → productos) y la ECUACIÓN QUÍMICA. Enunciamos la LEY DE CONSERVACIÓN DE LA MASA (Lavoisier) y aprendemos el BALANCEO por TANTEO (igualar átomos de cada elemento ajustando coeficientes). Estudiamos los TIPOS DE REACCIONES (combinación, descomposición, sustitución y doble sustitución) con ejemplos cotidianos (combustión, fermentación, neutralización). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes balancean por tanteo una colección de ecuaciones químicas y clasifican cada reacción según su tipo. Escriben la ecuación de una reacción cotidiana observada y la balancean, verificando que se conserva el número de átomos. Presentan sus ecuaciones explicando cómo el balanceo refleja la conservación de la masa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones químicas y el balanceo? ¿Cómo lo aprendí? ¿Por qué la materia no se crea ni se destruye en una reacción? ¿Cómo me ayuda el balanceo a entender lo que ocurre? ¿Qué me costó al balancear? Valoramos las leyes de la química como expresión del orden de la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora las leyes de la química como expresión del orden de la naturaleza y demuestra rigor y perseverancia al balancear.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la reacción química, la ley de conservación de la masa, el balanceo por tanteo y los tipos de reacciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Balancea ecuaciones químicas por tanteo y clasifica las reacciones según su tipo verificando la conservación de los átomos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las ecuaciones de la materia',
    'Estudio de las reacciones químicas, la conservación de la masa y el balanceo por tanteo con ecuaciones de reacciones cotidianas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El mol: contando lo invisible"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=3 AND titulo='La cantidad de sustancia: el mol';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de cómo contamos en grupos: una docena son 12, una resma 500 hojas. Los estudiantes se preguntan cómo contar átomos, que son tan pequeños e innumerables. Recuperan la notación científica de Matemática 2° y descubren que la química usa una "unidad de conteo" enorme para las partículas: el mol. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el MOL como unidad de cantidad de sustancia y el NÚMERO DE AVOGADRO (6,02 × 10²³). Distinguimos la MASA ATÓMICA y la MASA MOLECULAR y definimos la MASA MOLAR (g/mol) y su cálculo a partir de la fórmula. Establecemos la RELACIÓN entre masa, mol y número de partículas y aplicamos la notación científica a estas magnitudes muy grandes y muy pequeñas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan la masa molar de varios compuestos a partir de sus fórmulas y resuelven conversiones entre masa, mol y número de partículas (por ejemplo, cuántas moléculas hay en cierta masa de agua). Resuelven problemas del contexto y presentan sus cálculos explicando la relación entre el mundo de los átomos y las cantidades que podemos pesar. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el mol y la masa molar? ¿Cómo lo aprendí? ¿Por qué la química necesita el mol para contar partículas? ¿Cómo conecto la masa que peso con el número de átomos? ¿Cómo me sirvió la notación científica? Valoramos el ingenio de la ciencia para medir y contar lo que no podemos ver. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el ingenio de la ciencia para medir lo invisible y demuestra rigor y precisión en los cálculos químicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el mol, el número de Avogadro, la masa molar y la relación entre masa, mol y número de partículas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula masas molares y realiza conversiones entre masa, mol y número de partículas aplicando la notación científica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mol: contando lo invisible',
    'Estudio del mol, el número de Avogadro y la masa molar con conversiones entre masa, mol y número de partículas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las cuentas de las reacciones: estequiometría"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=3 AND titulo='Introducción a la estequiometría';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Usamos una analogía de cocina: para una receta necesitamos cantidades exactas de cada ingrediente; si falta uno, no alcanza para todo. Los estudiantes ven que una reacción química es como una "receta" con proporciones fijas. Recuperan el balanceo y el mol y descubren que los coeficientes de una ecuación indican en qué proporción reaccionan las sustancias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ESTEQUIOMETRÍA como el cálculo de las cantidades en las reacciones. Interpretamos las RELACIONES MOLARES en una ecuación balanceada (los COEFICIENTES como proporción). Aprendemos los cálculos sencillos de MOL A MOL y de MASA A MASA, usando la masa molar. Destacamos la importancia de la estequiometría en la industria y la producción (rendimiento, dosificación, no desperdiciar reactivos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas estequiométricos sencillos a partir de ecuaciones balanceadas (calcular cuántos mol o gramos de un producto se obtienen de cierta cantidad de reactivo). Aplican la estequiometría a un caso del contexto (la cantidad de un reactivo necesaria en una producción) y presentan sus cálculos justificando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estequiometría? ¿Cómo lo aprendí? ¿Por qué las sustancias reaccionan en proporciones fijas? ¿Cómo ayuda este cálculo a no desperdiciar materiales en la producción? ¿Qué relación tiene con las proporciones de Matemática? Valoramos la química cuantitativa como herramienta para una producción eficiente y responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química cuantitativa para una producción eficiente y responsable y demuestra rigor en la resolución de problemas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las relaciones molares en una ecuación balanceada y los cálculos estequiométricos de mol a mol y de masa a masa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas estequiométricos sencillos a partir de ecuaciones balanceadas y los aplica a casos de producción del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las cuentas de las reacciones: estequiometría',
    'Estudio de la estequiometría con cálculos de mol a mol y de masa a masa aplicados a casos de producción del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Soluciones: la química disuelta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=3 AND titulo='Las soluciones y la concentración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Preparamos agua con poca y con mucha azúcar o sal y comparamos su sabor y cuánto soluto se disuelve. Probamos disolver en agua fría y caliente. Los estudiantes observan que hay soluciones más "fuertes" o "débiles" y que la temperatura influye. Recuperan las disoluciones de 1° y avanzan a medir la concentración de una solución. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las SOLUCIONES (soluto y solvente) y los tipos (DILUIDA, CONCENTRADA, SATURADA). Estudiamos la SOLUBILIDAD y los factores que la afectan (temperatura, agitación). Definimos la CONCENTRACIÓN: el PORCENTAJE EN MASA (% m/m) y la MOLARIDAD (noción y cálculo sencillo), la PREPARACIÓN de soluciones y la DILUCIÓN. Relacionamos las soluciones con la vida diaria, la salud (sueros) y la industria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan el porcentaje en masa y la concentración de soluciones a partir de datos, y preparan una solución de concentración conocida (por ejemplo, una solución salina) midiendo el soluto y el solvente. Investigan una solución de uso común (el suero fisiológico, un desinfectante) y su concentración, y presentan sus cálculos y la solución preparada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las soluciones y la concentración? ¿Cómo lo aprendí? ¿Por qué es importante conocer la concentración de una solución (en un medicamento, un suero, un producto de limpieza)? ¿Cómo preparo una solución con cuidado? ¿Dónde uso soluciones a diario? Valoramos la química de las soluciones para la salud, la higiene y la producción responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química de las soluciones para la salud y la higiene y demuestra cuidado y precisión al preparar soluciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las soluciones, la solubilidad y la concentración (porcentaje en masa y molaridad) y la preparación de soluciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula la concentración de soluciones y prepara una solución de concentración conocida midiendo soluto y solvente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Soluciones: la química disuelta',
    'Estudio de las soluciones y la concentración con el cálculo de concentraciones y la preparación de una solución de concentración conocida.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '2°' AND c.trimestre = 3;

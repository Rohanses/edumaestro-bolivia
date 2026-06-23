-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3al — Secundaria · Matemática · 3° Grado · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (funciones y cuadráticas) → sistemas de
--   ecuaciones, inecuaciones, progresiones aritméticas y progresiones
--   geométricas e interés compuesto.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','3°',2,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de los sistemas de ecuaciones, las inecuaciones y las progresiones aritméticas y geométricas, aplicándolos a la modelización y la resolución de problemas de la vida productiva y financiera, para fortalecer el razonamiento, el cálculo y la toma de decisiones.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en sistemas, inecuaciones y progresiones. Verbo: Desarrollamos.'),
('Secundaria','Matemática','3°',2,1,
 'Aplicamos la resolución de sistemas de ecuaciones e inecuaciones y el cálculo con progresiones aritméticas y geométricas y el interés compuesto en situaciones del contexto, desarrollando la modelización, el razonamiento y la educación financiera con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, modelización y educación financiera. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','3°',2,
 'Sistemas de ecuaciones',
 'Repaso del sistema de dos ecuaciones lineales con dos incógnitas (métodos de sustitución, igualación y reducción). La interpretación gráfica (rectas: solución única, sistema compatible, incompatible o indeterminado). Los sistemas de tres ecuaciones con tres incógnitas (método de reducción/eliminación). Los sistemas mixtos (una lineal y una cuadrática, noción). El planteo y la resolución de problemas del contexto mediante sistemas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','3°',2,
 'Inecuaciones',
 'La desigualdad y la inecuación. Las propiedades de las desigualdades. Las inecuaciones de primer grado con una incógnita y su resolución; el conjunto solución y su representación en la recta y por intervalos. Los sistemas de inecuaciones lineales. La introducción a las inecuaciones de segundo grado (con apoyo de la parábola). La resolución de problemas con restricciones del contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','3°',2,
 'Progresiones aritméticas',
 'Las sucesiones numéricas y su regularidad. La progresión aritmética: el término general y la diferencia común (an = a1 + (n−1)d). El cálculo de un término cualquiera. La suma de los n primeros términos (Sn). La aplicación de las progresiones aritméticas a situaciones del contexto (ahorro constante, producción creciente, filas y patrones). La modelización de regularidades.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','3°',2,
 'Progresiones geométricas e interés compuesto',
 'La progresión geométrica: el término general y la razón común (an = a1·r^(n−1)). El cálculo de un término y la suma de los n primeros términos. La diferencia entre el crecimiento aritmético y el geométrico (lineal vs. exponencial). El interés simple y el interés compuesto como aplicación de las progresiones. La educación financiera: ahorro, préstamos y crecimiento. Problemas del contexto económico.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Varias ecuaciones a la vez"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=2 AND titulo='Sistemas de ecuaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos un problema con tres datos desconocidos (las cantidades de tres productos comprados con tres pistas distintas). Los estudiantes ven que con una sola ecuación no alcanza y recuerdan los sistemas 2×2 de 2°. Descubren que para tres incógnitas hacen falta tres ecuaciones y se preguntan cómo resolver un sistema más grande. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos el SISTEMA 2×2 (sustitución, igualación, reducción) y su INTERPRETACIÓN GRÁFICA (solución única, compatible, incompatible o indeterminado). Estudiamos los SISTEMAS 3×3 con el método de REDUCCIÓN/ELIMINACIÓN escalonada y presentamos los sistemas MIXTOS (una lineal y una cuadrática, noción). Establecemos los pasos para plantear un sistema a partir de un problema. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven sistemas 2×2 y 3×3 por reducción y verifican las soluciones. Plantean y resuelven problemas del contexto (mezclas, precios, producción de tres rubros) mediante sistemas, e interpretan gráficamente algunos casos 2×2. Crean un problema que se modele con un sistema 3×3 y lo presentan al curso justificando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas de ecuaciones? ¿Cómo lo aprendí? ¿Por qué necesito tantas ecuaciones como incógnitas? ¿Qué método me resulta más eficiente? ¿Dónde modelo con sistemas situaciones reales? Valoramos el álgebra como herramienta poderosa para resolver problemas con varias condiciones a la vez. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra perseverancia y orden al resolver sistemas y valora el álgebra para resolver problemas con varias condiciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los sistemas de ecuaciones 2×2 y 3×3, sus métodos de resolución y su interpretación gráfica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve sistemas 2×2 y 3×3 por reducción, verifica las soluciones y plantea y resuelve problemas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Varias ecuaciones a la vez',
    'Estudio de los sistemas de ecuaciones 2×2 y 3×3 y sus métodos de resolución con la modelización de problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cuando no todo es igual: las inecuaciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=2 AND titulo='Inecuaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos situaciones con límites: "necesito al menos 60 puntos para aprobar", "el peso no debe superar los 20 kg", "con mi presupuesto puedo gastar como máximo cierta cantidad". Los estudiantes notan que muchas situaciones no son de igualdad sino de "mayor o menor que". Recuperan las ecuaciones de 1° y descubren las inecuaciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la DESIGUALDAD y la INECUACIÓN y las PROPIEDADES de las desigualdades (en especial el cambio de sentido al multiplicar por un negativo). Resolvemos INECUACIONES de primer grado, expresamos el CONJUNTO SOLUCIÓN en la recta y por INTERVALOS, y abordamos los SISTEMAS de inecuaciones lineales y una introducción a las inecuaciones de SEGUNDO GRADO con apoyo de la parábola. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven inecuaciones de primer grado y sistemas sencillos, representan las soluciones en la recta y por intervalos, y cuidan el cambio de sentido al multiplicar por negativos. Plantean y resuelven problemas con restricciones del contexto (presupuestos, capacidades, calificaciones) y presentan sus soluciones interpretando el conjunto solución. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las inecuaciones? ¿Cómo lo aprendí? ¿Qué diferencia hay entre una ecuación y una inecuación? ¿Por qué cambia el sentido al multiplicar por un negativo? ¿Dónde modelo con inecuaciones límites de la vida real? Valoramos la matemática para representar las condiciones y los límites de las situaciones cotidianas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra atención y rigor al manejar desigualdades y valora la matemática para representar límites y condiciones reales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la inecuación, las propiedades de las desigualdades, el conjunto solución y su representación por intervalos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve inecuaciones y sistemas de inecuaciones, representa el conjunto solución y modela problemas con restricciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuando no todo es igual: las inecuaciones',
    'Estudio de las inecuaciones y su conjunto solución con la representación por intervalos y problemas con restricciones del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Patrones que crecen: progresiones aritméticas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=2 AND titulo='Progresiones aritméticas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos patrones que crecen de forma regular: las butacas de un teatro que aumentan de fila en fila, un ahorro de la misma cantidad cada semana, los peldaños de una construcción. Los estudiantes continúan las secuencias y buscan "la regla" para hallar cualquier término sin contar uno por uno. Descubren las sucesiones y las progresiones aritméticas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las SUCESIONES y la PROGRESIÓN ARITMÉTICA: la DIFERENCIA COMÚN (d) y el TÉRMINO GENERAL (an = a1 + (n−1)·d) para hallar cualquier término. Deducimos la fórmula de la SUMA de los n primeros términos (Sn). Aplicamos las progresiones aritméticas a situaciones del contexto (ahorro constante, producción creciente, patrones y filas) y a la modelización de regularidades. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan términos y sumas de progresiones aritméticas con las fórmulas, y resuelven problemas del contexto (cuánto ahorra alguien en un año aumentando un monto fijo, cuántos elementos hay en un patrón). Crean su propia progresión a partir de una situación real, la modelan y la presentan justificando el uso de las fórmulas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las progresiones aritméticas? ¿Cómo lo aprendí? ¿Por qué una fórmula me ahorra contar término a término? ¿Dónde veo crecimientos regulares en mi vida? ¿Cómo me ayuda esto a planificar un ahorro? Valoramos la matemática para descubrir patrones y planificar con anticipación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática para descubrir patrones y planificar con anticipación y demuestra rigor en el uso de las fórmulas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las sucesiones, la progresión aritmética, su término general y la suma de los n primeros términos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula términos y sumas de progresiones aritméticas y modela situaciones de crecimiento regular del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Patrones que crecen: progresiones aritméticas',
    'Estudio de las progresiones aritméticas (término general y suma) con la modelización de crecimientos regulares del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Crecer multiplicando: progresiones geométricas e interés"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=2 AND titulo='Progresiones geométricas e interés compuesto';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Comparamos dos ahorros: uno que suma siempre lo mismo y otro que cada período se multiplica por un factor. Planteamos la leyenda del tablero de ajedrez con granos que se duplican. Los estudiantes se asombran de lo rápido que crece lo segundo. Recuperan las progresiones aritméticas y descubren las geométricas y el crecimiento exponencial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la PROGRESIÓN GEOMÉTRICA: la RAZÓN COMÚN (r) y el TÉRMINO GENERAL (an = a1·r^(n−1)), y la SUMA de los n primeros términos. Distinguimos el crecimiento ARITMÉTICO (lineal) del GEOMÉTRICO (exponencial). Presentamos el INTERÉS SIMPLE y el INTERÉS COMPUESTO como aplicación de las progresiones y abordamos la EDUCACIÓN FINANCIERA (ahorro, préstamos, crecimiento). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan términos y sumas de progresiones geométricas y comparan, con una tabla y un gráfico, el interés simple y el compuesto sobre un mismo capital. Analizan un caso real de ahorro o de préstamo y calculan el monto final, reflexionando sobre el costo de un crédito, y presentan sus conclusiones con educación financiera. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las progresiones geométricas y el interés compuesto? ¿Cómo lo aprendí? ¿Por qué el crecimiento exponencial es tan rápido? ¿Cómo me ayuda entender el interés compuesto a decidir sobre ahorros y préstamos? ¿Qué cuidados tendré con los créditos? Valoramos la matemática financiera para tomar decisiones económicas responsables. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Asume decisiones económicas responsables y valora la matemática financiera para el ahorro y el manejo prudente del crédito.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la progresión geométrica, su término general y suma y el interés compuesto como crecimiento exponencial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula progresiones geométricas, compara interés simple y compuesto y resuelve problemas de ahorro y crédito del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Crecer multiplicando: progresiones geométricas e interés',
    'Estudio de las progresiones geométricas y el interés compuesto con la comparación de crecimientos y la educación financiera.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '3°' AND c.trimestre = 2;

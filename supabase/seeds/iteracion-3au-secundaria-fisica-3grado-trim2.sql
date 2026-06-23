-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3au — Secundaria · Física · 3° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (movimiento 2D y gravitación) → el trabajo, la
--   energía y la potencia, la hidrodinámica, la termodinámica y los gases,
--   y las máquinas térmicas y la energía.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','3°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio del trabajo y la energía, la hidrodinámica, la termodinámica y las máquinas térmicas, a través de la experimentación y la resolución de problemas, para comprender las transformaciones de la energía y su aplicación en la tecnología y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en energía, fluidos y termodinámica. Verbo: Desarrollamos.'),
('Secundaria','Física','3°',2,1,
 'Investigamos la conservación de la energía, el movimiento de los fluidos, las leyes de los gases y la termodinámica y el funcionamiento de las máquinas térmicas, mediante experimentos, para relacionar la física con la tecnología, el uso eficiente de la energía y el ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y uso eficiente de la energía. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','3°',2,
 'Trabajo, energía y potencia',
 'Repaso y profundización del trabajo mecánico (W = F·d) y la potencia (P = W/t). La energía cinética (½m·v²) y la energía potencial gravitatoria (m·g·h) y elástica. El teorema del trabajo y la energía. El principio de conservación de la energía mecánica y su aplicación a sistemas reales (con rozamiento). El rendimiento de las máquinas. El uso eficiente de la energía y las fuentes de energía de Bolivia.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','3°',2,
 'La hidrodinámica',
 'Los fluidos en movimiento. El caudal y la ecuación de continuidad (a menor sección, mayor velocidad). El principio de Bernoulli (relación entre presión y velocidad de un fluido) y sus aplicaciones (el vuelo de un avión, el atomizador, las tuberías). La viscosidad (noción). La aplicación de la hidrodinámica al riego, el agua potable y la producción. Resolución de problemas del contexto.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','3°',2,
 'La termodinámica y los gases',
 'La teoría cinético-molecular y la temperatura. Las variables de estado de un gas (presión, volumen, temperatura). Las leyes de los gases (Boyle, Charles, Gay-Lussac) y la ley general de los gases ideales (noción). La primera ley de la termodinámica (conservación de la energía: calor, trabajo y energía interna). La segunda ley de la termodinámica (noción) y la dirección de los procesos. Aplicaciones.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',2,
 'Las máquinas térmicas y la energía',
 'La conversión de calor en trabajo: las máquinas térmicas (motor de combustión, máquina de vapor). El rendimiento y las pérdidas de energía. Las fuentes de energía: renovables (solar, eólica, hidroeléctrica, biomasa) y no renovables (combustibles fósiles). La matriz energética de Bolivia. El impacto ambiental de la energía y la transición energética. El uso eficiente y el ahorro de energía.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La energía no se pierde, se transforma"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=2 AND titulo='Trabajo, energía y potencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos una montaña rusa o un péndulo: la energía pasa de altura a velocidad y viceversa, y poco a poco se "pierde" por el rozamiento. Los estudiantes describen estas transformaciones. Recuperan el trabajo y la energía mecánica de 2° y profundizan en la conservación de la energía en sistemas reales y el rendimiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Profundizamos el TRABAJO (W = F·d) y la POTENCIA (P = W/t), la energía CINÉTICA (½m·v²) y POTENCIAL (m·g·h y elástica). Aplicamos el TEOREMA DEL TRABAJO Y LA ENERGÍA y el principio de CONSERVACIÓN de la energía mecánica a sistemas reales (con ROZAMIENTO, donde parte se disipa como calor). Estudiamos el RENDIMIENTO de las máquinas y el uso eficiente de la energía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de conservación de la energía con y sin rozamiento y calculan el rendimiento de una máquina sencilla. Analizan un caso real de transformación de energía (una hidroeléctrica, una bicicleta) siguiendo la energía y sus pérdidas, y proponen mejoras de eficiencia, presentando sus cálculos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el trabajo, la energía y la potencia? ¿Cómo lo aprendí? ¿Por qué la energía se conserva pero parte se "pierde" como calor? ¿Por qué importa el rendimiento y la eficiencia? ¿Cómo ahorro energía? Valoramos la conservación de la energía como principio fundamental y el uso eficiente como responsabilidad ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la conservación de la energía como principio fundamental y asume el uso eficiente y el ahorro de energía como responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el trabajo, la potencia, las formas de energía mecánica, su conservación en sistemas reales y el rendimiento.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de conservación de la energía con rozamiento, calcula el rendimiento y propone mejoras de eficiencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía no se pierde, se transforma',
    'Estudio del trabajo, la energía y el rendimiento con la conservación de la energía en sistemas reales y mejoras de eficiencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los fluidos en movimiento: hidrodinámica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=2 AND titulo='La hidrodinámica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Tapamos parcialmente la salida de una manguera y vemos que el agua sale con más fuerza y llega más lejos. Soplamos entre dos hojas de papel y, en lugar de separarse, se juntan. Los estudiantes se sorprenden y conversan sobre estos efectos. Recuperan la hidrostática de 2° y descubren la hidrodinámica: los fluidos en movimiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos los FLUIDOS EN MOVIMIENTO: el CAUDAL y la ECUACIÓN DE CONTINUIDAD (a menor sección, mayor velocidad) y el PRINCIPIO DE BERNOULLI (a mayor velocidad de un fluido, menor presión) con sus aplicaciones (el vuelo de un avión, el atomizador, las tuberías). Presentamos la VISCOSIDAD y aplicamos la hidrodinámica al riego, el agua potable y la producción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de caudal y continuidad (cómo cambia la velocidad al variar la sección de una tubería) y explican con Bernoulli fenómenos cotidianos (por qué un techo puede volar con viento fuerte). Analizan un sistema real de su entorno (el riego, una red de agua) aplicando la hidrodinámica y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la hidrodinámica? ¿Cómo lo aprendí? ¿Por qué el agua sale más rápido por una abertura más pequeña? ¿Cómo explica Bernoulli el vuelo o el viento? ¿Cómo se aplica al agua y al riego de mi comunidad? Valoramos la física de los fluidos para comprender y mejorar el manejo del agua, vital para la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física de los fluidos para el manejo del agua como recurso vital y demuestra curiosidad experimental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el caudal, la ecuación de continuidad y el principio de Bernoulli y sus aplicaciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de caudal y continuidad y explica con Bernoulli fenómenos y sistemas hidráulicos del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los fluidos en movimiento: hidrodinámica',
    'Estudio de la hidrodinámica (caudal, continuidad, Bernoulli) con el análisis de un sistema hidráulico del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Calor, gases y termodinámica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=2 AND titulo='La termodinámica y los gases';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos cómo se infla un globo al calentarlo, cómo sube la tapa de una olla con vapor y cómo una jeringa tapada cuesta más comprimir. Los estudiantes relacionan presión, volumen y temperatura de un gas. Recuperan el calor y la temperatura de 2° y profundizan en las leyes de los gases y la termodinámica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la TEORÍA CINÉTICO-MOLECULAR y la TEMPERATURA, y las VARIABLES DE ESTADO de un gas (presión, volumen, temperatura). Estudiamos las LEYES DE LOS GASES (Boyle, Charles, Gay-Lussac) y la ley general de los gases ideales. Enunciamos la PRIMERA LEY de la termodinámica (calor, trabajo y energía interna) y la SEGUNDA LEY (dirección de los procesos) con sus aplicaciones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con las leyes de los gases (cómo cambia el volumen o la presión al variar la temperatura) y explican con la primera ley una transformación de energía (calor en trabajo). Realizan una experiencia sencilla con gases (un globo, una jeringa) y la interpretan con las leyes estudiadas, presentando su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los gases y la termodinámica? ¿Cómo lo aprendí? ¿Cómo se relacionan la presión, el volumen y la temperatura? ¿Qué dice la primera ley sobre la energía? ¿Dónde veo estas leyes (ollas, motores, neumáticos)? Valoramos las leyes de la termodinámica como fundamento de muchas tecnologías de la vida diaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor científico y valora las leyes de la termodinámica como fundamento de las tecnologías cotidianas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las leyes de los gases, las variables de estado y la primera y segunda ley de la termodinámica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con las leyes de los gases e interpreta una experiencia con la primera ley de la termodinámica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Calor, gases y termodinámica',
    'Estudio de las leyes de los gases y la termodinámica con problemas y una experiencia con gases del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Máquinas térmicas y energía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=2 AND titulo='Las máquinas térmicas y la energía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Pensamos cómo el calor mueve cosas: el vapor que empuja la tapa de una olla, el motor de un auto que quema combustible para avanzar. Los estudiantes conversan sobre de dónde viene la energía que usamos y qué problemas trae quemar combustibles. Recuperan la termodinámica y enlazan con las máquinas térmicas y las fuentes de energía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las MÁQUINAS TÉRMICAS (conversión de calor en trabajo: motor de combustión, máquina de vapor), su RENDIMIENTO y las pérdidas de energía. Estudiamos las FUENTES DE ENERGÍA renovables (solar, eólica, hidroeléctrica, biomasa) y no renovables (combustibles fósiles), la MATRIZ ENERGÉTICA de Bolivia, el IMPACTO AMBIENTAL de la energía, la TRANSICIÓN ENERGÉTICA y el ahorro. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes investigan una fuente de energía (la hidroeléctrica, la solar, el gas) y su importancia para Bolivia, analizando ventajas, desventajas e impacto ambiental. Comparan las fuentes renovables y no renovables y proponen, en un afiche o informe, ideas para una matriz energética más limpia y eficiente, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las máquinas térmicas y la energía? ¿Cómo lo aprendí? ¿Por qué ninguna máquina aprovecha el 100 % de la energía? ¿Por qué conviene transitar a energías limpias? ¿Cómo ahorro energía en mi vida? Valoramos las energías renovables y el uso eficiente como compromiso con el ambiente y el futuro de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora las energías renovables y el uso eficiente como compromiso con el ambiente y el futuro energético de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las máquinas térmicas, su rendimiento y las fuentes de energía renovables y no renovables y su impacto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga una fuente de energía, compara fuentes renovables y no renovables y propone ideas para una matriz energética limpia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Máquinas térmicas y energía',
    'Estudio de las máquinas térmicas y las fuentes de energía con la investigación de una fuente y propuestas de energía limpia para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '3°' AND c.trimestre = 2;

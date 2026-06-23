-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cv — Secundaria · Física · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la TERMODINÁMICA: el calor y la temperatura, las
--   leyes de la termodinámica, los gases y la teoría cinética y las máquinas
--   térmicas y la entropía. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','6°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio del calor y la temperatura, las leyes de la termodinámica, la teoría cinética de los gases y las máquinas térmicas, a través de la experimentación y la resolución de problemas, para comprender la energía térmica y su aprovechamiento tecnológico y productivo.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en termodinámica y máquinas térmicas. Verbo: Desarrollamos.'),
('Secundaria','Física','6°',1,1,
 'Investigamos el calor, las leyes de la termodinámica, el comportamiento de los gases y el funcionamiento de las máquinas térmicas, mediante experimentos y problemas, para comprender la energía térmica y relacionarla con la tecnología, la industria y el ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','6°',1,
 'El calor, la temperatura y la dilatación',
 'La diferencia entre calor y temperatura. Las escalas termométricas (Celsius, Kelvin, Fahrenheit) y su conversión. El equilibrio térmico y la ley cero. El calor específico y la capacidad calorífica. La calorimetría y el intercambio de calor. Los cambios de estado y el calor latente. La dilatación de los sólidos, líquidos y gases. La transmisión del calor (conducción, convección, radiación). La resolución de problemas de calorimetría y dilatación del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',1,
 'Las leyes de la termodinámica',
 'El sistema termodinámico y las variables de estado. La energía interna. El trabajo y el calor en los procesos termodinámicos. La primera ley de la termodinámica (conservación de la energía). Los procesos termodinámicos (isotérmico, isobárico, isócoro, adiabático). La segunda ley de la termodinámica y la dirección de los procesos. La resolución de problemas de la primera ley. La importancia de la termodinámica en la energía y los procesos naturales e industriales.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',1,
 'Los gases y la teoría cinética',
 'El estado gaseoso y sus variables (presión, volumen, temperatura). Las leyes de los gases (Boyle, Charles, Gay-Lussac) y la ley general. La ecuación de estado del gas ideal. La teoría cinético-molecular de los gases. La relación entre la temperatura y la energía cinética de las moléculas. La presión como resultado de los choques moleculares. La resolución de problemas con la ecuación de los gases. La explicación microscópica de los fenómenos térmicos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',1,
 'Las máquinas térmicas y la entropía',
 'Las máquinas térmicas y su funcionamiento. El ciclo termodinámico y el ciclo de Carnot. El rendimiento de una máquina térmica. El motor de combustión, el refrigerador y la bomba de calor. La segunda ley y la imposibilidad del móvil perpetuo. La entropía y el desorden. La degradación de la energía. Las aplicaciones de las máquinas térmicas en la industria y el transporte. La eficiencia energética y el impacto ambiental de las máquinas térmicas.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Calor y temperatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=1 AND titulo='El calor, la temperatura y la dilatación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Mezclamos agua caliente y fría y medimos cómo llegan al equilibrio, y observamos cómo se dilata un metal al calentarlo. Los estudiantes distinguen calor de temperatura. Recuperan el calor y la temperatura de 2° y los retoman con rigor cuantitativo: calorimetría y dilatación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la diferencia entre CALOR y TEMPERATURA, las ESCALAS termométricas (CELSIUS, KELVIN, FAHRENHEIT) y su CONVERSIÓN, el EQUILIBRIO TÉRMICO y la LEY CERO, el CALOR ESPECÍFICO, la CALORIMETRÍA y el intercambio de calor, los CAMBIOS DE ESTADO y el CALOR LATENTE, la DILATACIÓN y la TRANSMISIÓN del calor (CONDUCCIÓN, CONVECCIÓN, RADIACIÓN). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de calorimetría (calor cedido y absorbido, equilibrio térmico, cambios de estado con calor latente) y de dilatación. Realizan una experiencia de calorimetría (determinar el equilibrio térmico o un calor específico) y comparan el resultado con el cálculo, presentando su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el calor y la temperatura? ¿Cómo lo aprendí? ¿En qué se diferencian calor y temperatura? ¿Cómo calculo el calor intercambiado? ¿Cómo se transmite el calor? Valoramos la física térmica para comprender y aprovechar la energía calorífica con rigor cuantitativo en la vida y la tecnología. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor cuantitativo y valora la física térmica para comprender y aprovechar la energía calorífica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el calor, la temperatura, las escalas, la calorimetría, el calor latente, la dilatación y la transmisión del calor.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de calorimetría y dilatación y realiza una experiencia de calorimetría comparándola con el cálculo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Calor y temperatura',
    'Estudio del calor, la temperatura y la dilatación con problemas de calorimetría y una experiencia de equilibrio térmico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las leyes de la termodinámica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=1 AND titulo='Las leyes de la termodinámica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos cómo un gas al calentarse empuja un pistón (realiza trabajo) y cómo el calor siempre fluye del cuerpo caliente al frío y nunca al revés solo. Los estudiantes intuyen las leyes de la termodinámica. Aplican la energía y el calor de C1 a los procesos termodinámicos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el SISTEMA TERMODINÁMICO y las VARIABLES DE ESTADO, la ENERGÍA INTERNA, el TRABAJO y el CALOR en los procesos, la PRIMERA LEY (CONSERVACIÓN de la energía), los PROCESOS (ISOTÉRMICO, ISOBÁRICO, ISÓCORO, ADIABÁTICO) y la SEGUNDA LEY y la DIRECCIÓN de los procesos, con su importancia en la energía y los procesos naturales e industriales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de la primera ley (relacionando calor, trabajo y energía interna en distintos procesos) e interpretan procesos termodinámicos en diagramas presión-volumen. Analizan un proceso real (un motor, una olla a presión) aplicando las leyes y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las leyes de la termodinámica? ¿Cómo lo aprendí? ¿Qué dice la primera ley sobre la energía? ¿Por qué los procesos tienen una dirección? ¿Cómo se aplican? Valoramos la termodinámica como una de las grandes teorías de la física que rige la energía en el universo y la tecnología. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y valora la termodinámica como gran teoría que rige la energía en el universo y la tecnología.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las variables de estado, la energía interna, la primera y la segunda ley y los procesos termodinámicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de la primera ley, interpreta procesos en diagramas P-V y analiza un proceso termodinámico real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las leyes de la termodinámica',
    'Estudio de las leyes de la termodinámica con problemas de la primera ley y el análisis de un proceso termodinámico real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los gases y la teoría cinética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=1 AND titulo='Los gases y la teoría cinética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Comprimimos un gas en una jeringa y observamos cómo cambian presión y volumen, y cómo al calentarlo se expande. Los estudiantes relacionan las variables de un gas. Recuperan los estados de la materia de 2°-4° y los explican con las leyes de los gases y la teoría cinética. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el ESTADO GASEOSO y sus variables (PRESIÓN, VOLUMEN, TEMPERATURA), las LEYES DE LOS GASES (BOYLE, CHARLES, GAY-LUSSAC) y la LEY GENERAL, la ECUACIÓN del GAS IDEAL, la TEORÍA CINÉTICO-MOLECULAR, la relación entre la TEMPERATURA y la ENERGÍA CINÉTICA de las moléculas y la PRESIÓN como resultado de los CHOQUES moleculares. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con las leyes de los gases y la ecuación del gas ideal (relacionando presión, volumen, temperatura y cantidad). Verifican experimentalmente una ley de los gases (Boyle o Charles con materiales simples) y explican un fenómeno con la teoría cinética, presentando sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los gases y la teoría cinética? ¿Cómo lo aprendí? ¿Cómo se relacionan presión, volumen y temperatura? ¿Qué explica la teoría cinética? ¿Por qué la temperatura es energía cinética molecular? Valoramos la teoría cinética por explicar a nivel microscópico los fenómenos térmicos que observamos a nivel macroscópico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y valora la teoría cinética por explicar a nivel microscópico los fenómenos térmicos macroscópicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las leyes de los gases, la ecuación del gas ideal y la teoría cinético-molecular.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con las leyes de los gases, verifica una ley experimentalmente y explica un fenómeno con la teoría cinética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los gases y la teoría cinética',
    'Estudio de las leyes de los gases y la teoría cinética con problemas y la verificación experimental de una ley de los gases.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Máquinas térmicas y entropía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=1 AND titulo='Las máquinas térmicas y la entropía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Analizamos cómo un motor convierte calor en movimiento y por qué siempre desperdicia parte de la energía. Los estudiantes ven que ninguna máquina es perfecta. Recuperan la energía y la termodinámica de C2 y descubren las máquinas térmicas, su rendimiento y la entropía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las MÁQUINAS TÉRMICAS y su funcionamiento, el CICLO termodinámico y el CICLO DE CARNOT, el RENDIMIENTO, el MOTOR de combustión, el REFRIGERADOR y la bomba de calor, la SEGUNDA LEY y la imposibilidad del MÓVIL PERPETUO, la ENTROPÍA y el DESORDEN, la DEGRADACIÓN de la energía y la EFICIENCIA energética y el impacto AMBIENTAL de las máquinas térmicas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes calculan el rendimiento de máquinas térmicas (incluido el límite de Carnot) y analizan el funcionamiento de un motor o un refrigerador real, identificando dónde se degrada la energía. Elaboran una propuesta de eficiencia energética y reducción del impacto ambiental, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las máquinas térmicas y la entropía? ¿Cómo lo aprendí? ¿Por qué ninguna máquina tiene rendimiento total? ¿Qué es la entropía? ¿Cómo mejoro la eficiencia y reduzco el impacto ambiental? Valoramos la termodinámica para comprender los límites de la energía y promover su uso eficiente y responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la termodinámica para comprender los límites de la energía y promueve su uso eficiente y responsable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las máquinas térmicas, el ciclo de Carnot, el rendimiento, la segunda ley y la entropía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Calcula el rendimiento de máquinas térmicas, analiza un motor o refrigerador real y propone mejoras de eficiencia energética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Máquinas térmicas y entropía',
    'Estudio de las máquinas térmicas, el rendimiento y la entropía con el análisis de un motor y una propuesta de eficiencia energética.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '6°' AND c.trimestre = 1;

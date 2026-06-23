-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cb — Secundaria · Biología-Geografía · 5° · Trimestre 2
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 → la anatomía y fisiología humana II (los
--   sistemas de relación, control y reproducción) y la geografía humana de
--   Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','5°',2,1,
 'Desarrollamos la comprensión científica del cuerpo humano y del territorio mediante el estudio de los sistemas de relación, control y reproducción y la geografía humana de Bolivia, a través de la investigación, para fortalecer el autocuidado, el pensamiento científico y la comprensión de la población.',
 1, ARRAY['Educación científica y tecnológica','Educación inclusiva'],
 'Variante A: énfasis en relación, control, reproducción y geografía humana. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','5°',2,1,
 'Investigamos la fisiología de los sistemas nervioso, endocrino, locomotor y reproductor y la dinámica de la población boliviana, relacionando la biología y la geografía con la salud y la sociedad, para asumir el autocuidado y una conciencia social y científica.',
 2, ARRAY['Educación científica y tecnológica','Educación inclusiva'],
 'Variante B: énfasis en investigación, salud y sociedad. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','5°',2,
 'El sistema nervioso y los sentidos',
 'La anatomía del sistema nervioso: el sistema nervioso central (encéfalo y médula espinal) y periférico. La neurona y el impulso nervioso (la sinapsis). El arco reflejo y los actos voluntarios e involuntarios. Las funciones del encéfalo. Los órganos de los sentidos (vista, oído, olfato, gusto, tacto) y la percepción. El sistema nervioso y la salud mental. Las adicciones y su efecto en el sistema nervioso. El cuidado del sistema nervioso.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','5°',2,
 'El sistema endocrino y la regulación',
 'El sistema endocrino y las glándulas (hipófisis, tiroides, suprarrenales, páncreas, gónadas). Las hormonas y su acción. La regulación hormonal y el equilibrio interno (homeostasis). La coordinación entre el sistema nervioso y el endocrino. Los cambios hormonales de la adolescencia. Los trastornos endocrinos comunes (diabetes, tiroides) y su prevención. La importancia del equilibrio hormonal para la salud.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','5°',2,
 'El sistema locomotor y la reproducción',
 'El sistema locomotor: el sistema óseo (huesos, articulaciones) y el muscular y el movimiento. El cuidado de la postura y la actividad física. El sistema reproductor masculino y femenino: anatomía y fisiología. El ciclo menstrual y la fecundación. El embarazo y el desarrollo. La salud sexual y reproductiva responsable. La prevención del embarazo adolescente y de las infecciones de transmisión sexual. Los derechos sexuales y reproductivos.',
 4, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',2,
 'La geografía humana de Bolivia',
 'La población de Bolivia: composición, distribución, densidad y crecimiento. La estructura de la población (pirámides). La diversidad étnica y cultural. Las migraciones internas y externas. La urbanización y las ciudades de Bolivia. La población rural y las comunidades. La división política-administrativa. Los indicadores sociodemográficos (esperanza de vida, alfabetización). La relación entre la población, el territorio y el desarrollo.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La red de la mente: sistema nervioso y sentidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=2 AND titulo='El sistema nervioso y los sentidos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Probamos reflejos (la rodilla, retirar la mano del calor) e ilusiones de los sentidos, y conversamos sobre cómo el cerebro controla todo y cómo percibimos el mundo. Los estudiantes recuperan la función de relación de 2°-3° y profundizan en la anatomía y la fisiología del sistema nervioso y los sentidos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ANATOMÍA del sistema NERVIOSO CENTRAL (ENCÉFALO, MÉDULA) y periférico, la NEURONA y el IMPULSO nervioso (SINAPSIS), el ARCO REFLEJO y los actos voluntarios e involuntarios y las funciones del encéfalo. Estudiamos los ÓRGANOS DE LOS SENTIDOS y la percepción, la SALUD MENTAL, el efecto de las ADICCIONES y el cuidado del sistema nervioso. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del sistema nervioso y del arco reflejo, e investigan cómo las adicciones (alcohol, drogas) afectan el sistema nervioso. Elaboran una campaña de cuidado de la salud mental y de prevención de adicciones para la adolescencia, que presentan con información veraz. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema nervioso y los sentidos? ¿Cómo lo aprendí? ¿Cómo controla el cerebro mi cuerpo y mi percepción? ¿Cómo dañan las adicciones el sistema nervioso? ¿Cómo cuido mi salud mental? Valoramos el cuidado del sistema nervioso y la salud mental como parte esencial del autocuidado integral. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el cuidado del sistema nervioso y la salud mental y asume la prevención de las adicciones como autocuidado integral.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la anatomía y fisiología del sistema nervioso, la neurona, el arco reflejo y los órganos de los sentidos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el sistema nervioso y el arco reflejo e investiga el efecto de las adicciones elaborando una campaña preventiva.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La red de la mente: sistema nervioso y sentidos',
    'Estudio del sistema nervioso y los sentidos con una campaña de cuidado de la salud mental y prevención de adicciones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los mensajeros químicos: el sistema endocrino"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=2 AND titulo='El sistema endocrino y la regulación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre los cambios del cuerpo en la adolescencia, el estrés, el azúcar en la sangre: todos controlados por "mensajeros químicos". Los estudiantes se preguntan qué los regula. Recuperan la función de relación y descubren el sistema endocrino y las hormonas como segundo gran sistema de control del cuerpo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el sistema ENDOCRINO y las GLÁNDULAS (HIPÓFISIS, TIROIDES, suprarrenales, PÁNCREAS, gónadas), las HORMONAS y su acción, la REGULACIÓN hormonal y la HOMEOSTASIS, y la COORDINACIÓN entre el sistema nervioso y el endocrino. Estudiamos los cambios hormonales de la ADOLESCENCIA, los trastornos endocrinos (DIABETES, tiroides) y su prevención. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de las glándulas endocrinas y sus hormonas, y explican un ejemplo de regulación (el azúcar en la sangre por la insulina). Investigan un trastorno endocrino frecuente (la diabetes) con sus causas, síntomas y prevención, y elaboran recomendaciones de hábitos saludables, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema endocrino? ¿Cómo lo aprendí? ¿Cómo regulan las hormonas mi cuerpo? ¿Cómo se coordinan el sistema nervioso y el endocrino? ¿Cómo prevengo la diabetes? Valoramos el conocimiento de la regulación del cuerpo para mantener la salud y prevenir enfermedades. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento de la regulación del cuerpo para mantener la salud y asume hábitos de prevención de trastornos endocrinos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el sistema endocrino, las hormonas, la regulación, la homeostasis y la coordinación nervioso-endocrina.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa las glándulas y hormonas, explica un mecanismo de regulación e investiga un trastorno endocrino y su prevención.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los mensajeros químicos: el sistema endocrino',
    'Estudio del sistema endocrino y la regulación hormonal con la investigación de un trastorno endocrino y su prevención.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Movimiento y vida: locomotor y reproducción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=2 AND titulo='El sistema locomotor y la reproducción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos cómo nos movemos (huesos y músculos trabajando juntos) y conversamos con respeto sobre los cambios y la reproducción humana. Los estudiantes reconocen la importancia del movimiento y de la salud sexual y reproductiva. Recuperan el sistema locomotor y la reproducción de 2°-3° y los profundizan con responsabilidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el sistema LOCOMOTOR (ÓSEO: huesos y articulaciones; y MUSCULAR) y el movimiento, con el cuidado de la POSTURA y la actividad física. Estudiamos el sistema REPRODUCTOR masculino y femenino (anatomía y fisiología), el CICLO MENSTRUAL, la FECUNDACIÓN, el EMBARAZO, la salud sexual y reproductiva RESPONSABLE, la prevención del embarazo adolescente y las ITS y los DERECHOS sexuales y reproductivos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del sistema locomotor y de los aparatos reproductores. En grupos, preparan una campaña de salud sexual y reproductiva responsable para adolescentes (prevención del embarazo adolescente y de las ITS, derechos, autocuidado) con información veraz y respeto, y la difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema locomotor y la reproducción? ¿Cómo lo aprendí? ¿Cómo cuido mi sistema locomotor con actividad física? ¿Cómo tomo decisiones responsables sobre mi salud sexual? ¿Por qué importa la información veraz? Valoramos el autocuidado, la salud sexual y reproductiva responsable y el respeto al propio cuerpo y al de los demás. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el autocuidado, la salud sexual y reproductiva responsable y el respeto al propio cuerpo y al de los demás.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el sistema locomotor y el reproductor, el ciclo menstrual, la fecundación y la salud sexual y reproductiva.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el sistema locomotor y reproductor y elabora una campaña de salud sexual y reproductiva responsable.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Movimiento y vida: locomotor y reproducción',
    'Estudio del sistema locomotor y reproductor con una campaña de salud sexual y reproductiva responsable para la adolescencia.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La población de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=2 AND titulo='La geografía humana de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos datos del último censo de Bolivia: cuánta gente vive en cada departamento, en el campo y la ciudad, su diversidad. Los estudiantes notan cómo cambia la población. Recuperan la geografía humana de 1° y la población mundial de 2° y profundizan en la geografía humana de Bolivia con datos reales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la POBLACIÓN de Bolivia: composición, distribución, DENSIDAD y crecimiento, su ESTRUCTURA (PIRÁMIDES) y la DIVERSIDAD étnica y cultural. Estudiamos las MIGRACIONES internas y externas, la URBANIZACIÓN y las ciudades, la población RURAL y las comunidades, la división política-administrativa y los INDICADORES sociodemográficos (esperanza de vida, alfabetización) y su relación con el territorio y el desarrollo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes interpretan pirámides de población y mapas de densidad de Bolivia y elaboran un perfil sociodemográfico de su departamento o región con datos reales. Investigan un proceso de su contexto (la migración campo-ciudad, el crecimiento urbano) con sus causas y consecuencias y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la población de Bolivia? ¿Cómo lo aprendí? ¿Cómo es y cómo cambia nuestra población? ¿Por qué la gente migra del campo a la ciudad? ¿Cómo se relaciona la población con el desarrollo? Valoramos la comprensión de la población de Bolivia para construir un desarrollo equilibrado y una convivencia diversa y solidaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la comprensión de la población de Bolivia para un desarrollo equilibrado y una convivencia diversa y solidaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la composición, distribución, estructura y dinámica de la población boliviana y los indicadores sociodemográficos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Interpreta pirámides y mapas de población, elabora un perfil sociodemográfico regional e investiga un proceso poblacional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La población de Bolivia',
    'Estudio de la geografía humana de Bolivia con un perfil sociodemográfico regional y el análisis de un proceso poblacional.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '5°' AND c.trimestre = 2;

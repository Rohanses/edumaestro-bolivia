-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ar — Secundaria · Biología-Geografía · 3° · Trimestre 2
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (genética y evolución) → la salud integral y
--   las enfermedades, la biotecnología y la bioética, y los recursos y la
--   gestión ambiental de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','3°',2,1,
 'Desarrollamos la comprensión científica de la vida mediante el estudio de la salud integral y las enfermedades, la biotecnología y la bioética y los recursos y la gestión ambiental de Bolivia, a través de la investigación, para fortalecer el autocuidado, el pensamiento crítico y la responsabilidad ambiental.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en salud, biotecnología-bioética y recursos. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','3°',2,1,
 'Investigamos la salud integral y la prevención de enfermedades, los avances de la biotecnología y sus implicaciones éticas, y la gestión sostenible de los recursos de Bolivia, asumiendo el autocuidado y compromisos de responsabilidad ambiental con la Madre Tierra.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en salud, bioética y gestión ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','3°',2,
 'La salud integral y la prevención de enfermedades',
 'La salud integral (física, mental, social) y los determinantes de la salud. Las enfermedades: infecciosas (causadas por microorganismos, su transmisión y prevención), no transmisibles (diabetes, hipertensión, cáncer) y su relación con el estilo de vida. El sistema inmunológico y las vacunas. La salud sexual y reproductiva responsable. La salud mental en la adolescencia. La prevención de adicciones. La salud comunitaria y la medicina tradicional.',
 1, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','3°',2,
 'La biotecnología y la bioética',
 'La biotecnología: el uso de seres vivos para obtener productos y procesos. La biotecnología tradicional (fermentación, mejoramiento de cultivos) y moderna (ingeniería genética, clonación, organismos transgénicos, nociones). Las aplicaciones en la salud, la agricultura y el ambiente. La bioética: los límites éticos de la manipulación de la vida. Los beneficios y los riesgos. El debate informado y responsable sobre la ciencia y la vida.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','3°',2,
 'Los recursos naturales y su gestión en Bolivia',
 'Los recursos naturales de Bolivia: renovables (agua, suelo, bosques, biodiversidad) y no renovables (minerales, gas, litio). La distribución y el aprovechamiento por ecorregiones. La gestión sostenible de los recursos. La degradación del suelo, la deforestación y la sobreexplotación. Las áreas protegidas de Bolivia y la conservación. El manejo integral de cuencas y del agua. El derecho de la Madre Tierra (Ley 071) y el Vivir Bien.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','3°',2,
 'La contaminación y la gestión ambiental',
 'La contaminación del agua, el aire y el suelo: fuentes, efectos y casos en Bolivia (minería, residuos, agroquímicos). La gestión ambiental: el monitoreo, la normativa y la responsabilidad compartida. La gestión de residuos sólidos (clasificación, las 3R, reciclaje). El saneamiento básico y el agua segura. La educación ambiental y la participación ciudadana. La química verde y las tecnologías limpias. La acción local frente a los problemas ambientales.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Cuidar la salud integral"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=2 AND titulo='La salud integral y la prevención de enfermedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre qué entendemos por estar "sano": ¿es solo no estar enfermo? Los estudiantes mencionan enfermedades comunes en su comunidad y cómo se previenen. Comparten qué hábitos cuidan o dañan la salud física y mental. Recuperan la anatomía y la salud de 2° y profundizan en la salud integral y la prevención. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la SALUD INTEGRAL (física, mental, social) y sus determinantes. Clasificamos las ENFERMEDADES: INFECCIOSAS (microorganismos, transmisión y prevención) y NO TRANSMISIBLES (diabetes, hipertensión, cáncer) y su relación con el ESTILO DE VIDA. Estudiamos el SISTEMA INMUNOLÓGICO y las VACUNAS, la salud sexual y reproductiva responsable, la salud MENTAL en la adolescencia, la prevención de adicciones y la medicina tradicional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes investigan una enfermedad relevante en su comunidad (causa, transmisión o factores de riesgo, prevención) y elaboran una campaña de salud (afiche, charla, dramatización) con medidas concretas de prevención y autocuidado. La presentan a la comunidad educativa con información veraz y respeto. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la salud integral y la prevención? ¿Cómo lo aprendí? ¿Por qué la salud es más que ausencia de enfermedad? ¿Qué hábitos voy a cambiar para cuidarme? ¿Cómo cuido también mi salud mental? Valoramos el autocuidado y la salud como un derecho y una responsabilidad personal y comunitaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el autocuidado y la salud como derecho y responsabilidad personal y comunitaria con hábitos saludables.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la salud integral, los tipos de enfermedades, el sistema inmunológico, las vacunas y la prevención.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una enfermedad de su comunidad y elabora una campaña de prevención y autocuidado con información veraz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuidar la salud integral',
    'Estudio de la salud integral y la prevención de enfermedades con una campaña de salud para la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La biotecnología y los límites de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=2 AND titulo='La biotecnología y la bioética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de hechos conocidos: el yogur y el pan (fermentación), la insulina producida por bacterias, las semillas transgénicas, la clonación de animales. Los estudiantes conversan sobre los beneficios y los temores que generan estas tecnologías. Recuperan la genética de 3° T1 y descubren la biotecnología y las preguntas éticas que plantea. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIOTECNOLOGÍA (uso de seres vivos para obtener productos y procesos): la TRADICIONAL (fermentación, mejoramiento de cultivos) y la MODERNA (ingeniería genética, clonación, organismos TRANSGÉNICOS). Estudiamos sus APLICACIONES en la salud, la agricultura y el ambiente, y la BIOÉTICA: los límites éticos de la manipulación de la vida, los beneficios y los riesgos y el debate informado. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan una aplicación de la biotecnología (un medicamento, un cultivo transgénico, una vacuna) con sus beneficios y riesgos, y organizan un debate sobre un dilema bioético (por ejemplo, los transgénicos o la clonación) defendiendo posturas con argumentos. Elaboran conclusiones equilibradas y las presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biotecnología y la bioética? ¿Cómo lo aprendí? ¿Por qué la ciencia necesita límites éticos? ¿Cómo sopeso los beneficios y los riesgos de una tecnología? ¿Cómo formo una opinión informada? Valoramos la ciencia al servicio de la vida con responsabilidad ética y respeto por la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la ciencia al servicio de la vida con responsabilidad ética y asume una posición informada ante los dilemas bioéticos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biotecnología tradicional y moderna, sus aplicaciones y los principios de la bioética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una aplicación biotecnológica y argumenta en un debate bioético sopesando beneficios y riesgos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La biotecnología y los límites de la vida',
    'Estudio de la biotecnología y la bioética con la investigación de una aplicación y un debate sobre un dilema bioético.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los recursos de Bolivia y su gestión"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=2 AND titulo='Los recursos naturales y su gestión en Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Identificamos los recursos de cada ecorregión de Bolivia (el agua del altiplano, los bosques amazónicos, los minerales, el gas, el litio). Los estudiantes conversan sobre cómo se aprovechan y qué pasa cuando se explotan sin cuidado. Recuperan los recursos naturales de 2° y la geografía física de Bolivia de 3° T1, y abordan su gestión sostenible. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los RECURSOS NATURALES de Bolivia (RENOVABLES y NO RENOVABLES) y su distribución por ECORREGIONES. Estudiamos la GESTIÓN SOSTENIBLE, la DEGRADACIÓN del suelo, la DEFORESTACIÓN y la sobreexplotación, las ÁREAS PROTEGIDAS y la conservación, el manejo integral de CUENCAS y del AGUA, y los DERECHOS DE LA MADRE TIERRA (Ley 071) y el Vivir Bien. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes analizan un recurso o un área protegida de su región (su importancia, las amenazas y las medidas de conservación) y elaboran un plan o propuesta de gestión sostenible. Construyen un mapa de los recursos y las áreas protegidas de Bolivia y presentan sus propuestas con compromiso ambiental. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los recursos de Bolivia y su gestión? ¿Cómo lo aprendí? ¿Por qué debemos aprovechar los recursos de forma sostenible? ¿Qué amenaza a los recursos de mi región? ¿Qué puedo hacer para conservarlos? Valoramos los recursos como bienes de la Madre Tierra y asumimos su gestión responsable para las futuras generaciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora los recursos como bienes de la Madre Tierra y asume su gestión sostenible y responsable para las futuras generaciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los recursos naturales de Bolivia, su gestión sostenible, las áreas protegidas y los derechos de la Madre Tierra.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza un recurso o área protegida de su región y elabora una propuesta de gestión sostenible y un mapa de recursos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los recursos de Bolivia y su gestión',
    'Estudio de los recursos naturales de Bolivia y su gestión sostenible con un mapa de recursos y una propuesta de conservación.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Contaminación y gestión ambiental"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=2 AND titulo='La contaminación y la gestión ambiental';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Recorremos (real o con imágenes) el entorno e identificamos problemas de contaminación: basura, aguas contaminadas, humo, agroquímicos. Los estudiantes describen casos cercanos (un río, un botadero) y sus efectos. Recuperan la química ambiental y los problemas ambientales ya vistos y los enfocan en la gestión ambiental y la acción local. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la CONTAMINACIÓN del agua, el aire y el suelo (fuentes, efectos y casos en Bolivia: minería, residuos, agroquímicos). Estudiamos la GESTIÓN AMBIENTAL (monitoreo, normativa, responsabilidad compartida), la GESTIÓN DE RESIDUOS (clasificación, las 3R, reciclaje), el SANEAMIENTO básico y el agua segura, la EDUCACIÓN AMBIENTAL, la química verde y las tecnologías limpias, y la acción local. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes diagnostican un problema ambiental de su comunidad educativa o barrio y diseñan y ejecutan un proyecto de acción ambiental: una campaña de gestión de residuos (las 3R), un punto de reciclaje, una jornada de limpieza o de cuidado del agua. Documentan el proceso y los resultados y los presentan a la comunidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la contaminación y la gestión ambiental? ¿Cómo lo aprendí? ¿Qué problema ambiental afecta a mi comunidad y por qué? ¿Cómo puedo ser parte de la solución? ¿Por qué la gestión ambiental es responsabilidad de todos? Valoramos la acción ambiental y la ciudadanía responsable en convivencia con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume una ciudadanía ambiental responsable y participa activamente en la gestión y el cuidado del ambiente de su comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los tipos y fuentes de contaminación, la gestión ambiental, la gestión de residuos y las tecnologías limpias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Diagnostica un problema ambiental de su comunidad y diseña y ejecuta un proyecto de acción ambiental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Contaminación y gestión ambiental',
    'Estudio de la contaminación y la gestión ambiental con un proyecto de acción ambiental en la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '3°' AND c.trimestre = 2;

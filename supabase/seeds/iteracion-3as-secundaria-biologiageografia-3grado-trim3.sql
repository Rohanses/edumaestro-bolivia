-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3as — Secundaria · Biología-Geografía · 3° · Trimestre 3
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: la ecología y el desarrollo sostenible, el cambio
--   climático, el ordenamiento territorial y la geopolítica de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','3°',3,1,
 'Desarrollamos la comprensión científica de la vida y del territorio mediante el estudio de la ecología y el desarrollo sostenible, el cambio climático y el ordenamiento territorial y la geopolítica de Bolivia, para fortalecer la conciencia ambiental y el compromiso con la Madre Tierra y el territorio.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante A: énfasis en sostenibilidad, cambio climático y territorio. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','3°',3,1,
 'Investigamos los principios del desarrollo sostenible, las causas y los efectos del cambio climático y el ordenamiento del territorio boliviano, asumiendo compromisos de conservación, resiliencia y desarrollo en armonía con la Madre Tierra al concluir el tercer grado.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en sostenibilidad, resiliencia y territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','3°',3,
 'La ecología y el desarrollo sostenible',
 'Profundización en la ecología: la biósfera y los grandes ecosistemas (biomas). Los servicios ambientales de los ecosistemas. La huella ecológica y la capacidad de carga. El desarrollo sostenible: equilibrio entre lo ambiental, lo social y lo económico. Los Objetivos de Desarrollo Sostenible (ODS). El Vivir Bien y los saberes de los pueblos sobre la convivencia con la naturaleza. La economía circular.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','3°',3,
 'El cambio climático',
 'El clima y su variabilidad. El efecto invernadero natural y su intensificación. El cambio climático global: causas (gases de efecto invernadero, deforestación) y evidencias. Los impactos en Bolivia: el retroceso de los glaciares, las sequías, las inundaciones y los incendios forestales. La mitigación y la adaptación. La resiliencia de las comunidades. Los acuerdos internacionales (noción) y la acción climática local.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','3°',3,
 'El ordenamiento territorial y los riesgos',
 'El espacio geográfico como construcción social. El ordenamiento territorial: el uso del suelo (urbano, rural, productivo, de conservación). La urbanización y el crecimiento de las ciudades en Bolivia. La gestión del riesgo de desastres: amenazas, vulnerabilidad y prevención (sismos, inundaciones, deslizamientos, heladas). Los mapas de riesgo. La planificación territorial para el Vivir Bien. La participación comunitaria en el territorio.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','3°',3,
 'Bolivia en el mundo: geopolítica e integración',
 'La geopolítica: el territorio, las fronteras y los intereses de los Estados. Bolivia en el contexto sudamericano y mundial. La condición mediterránea y la reivindicación marítima desde la geografía. Los recursos estratégicos de Bolivia (gas, litio, agua, biodiversidad) y su importancia geopolítica. La integración regional (CAN, MERCOSUR, UNASUR/CELAC). La soberanía territorial y la cooperación entre los pueblos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Vivir bien con la naturaleza: desarrollo sostenible"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=3 AND titulo='La ecología y el desarrollo sostenible';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Calculamos de forma sencilla nuestra "huella" (cuánta agua, energía y residuos generamos) y nos preguntamos qué pasaría si todo el mundo consumiera como los países más ricos. Los estudiantes conversan sobre cómo vivían en equilibrio con la naturaleza nuestros pueblos. Recuperan la ecología de 2° y descubren el desarrollo sostenible y el Vivir Bien. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Profundizamos la ECOLOGÍA: la BIÓSFERA y los grandes BIOMAS y los SERVICIOS AMBIENTALES. Estudiamos la HUELLA ECOLÓGICA y la capacidad de carga, y el DESARROLLO SOSTENIBLE (equilibrio ambiental, social y económico) y los OBJETIVOS DE DESARROLLO SOSTENIBLE (ODS). Relacionamos el VIVIR BIEN y los saberes de los pueblos sobre la convivencia con la naturaleza y la ECONOMÍA CIRCULAR. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan su comunidad o su escuela a la luz de los ODS y del Vivir Bien, identifican prácticas sostenibles e insostenibles y proponen un plan de acciones sostenibles (consumo responsable, reciclaje, huerto, ahorro). Comparan el desarrollo sostenible con los saberes ancestrales de equilibrio con la naturaleza y presentan sus propuestas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ecología y el desarrollo sostenible? ¿Cómo lo aprendí? ¿Por qué no podemos consumir sin límites? ¿Qué relación hay entre el Vivir Bien y la sostenibilidad? ¿Qué hábitos sostenibles asumo? Valoramos el Vivir Bien y el desarrollo sostenible como camino de equilibrio entre la vida humana y la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el Vivir Bien y el desarrollo sostenible y asume hábitos de consumo responsable y equilibrio con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los biomas, los servicios ambientales, la huella ecológica, el desarrollo sostenible, los ODS y el Vivir Bien.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza su comunidad según los ODS y propone un plan de acciones sostenibles vinculadas al Vivir Bien.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Vivir bien con la naturaleza: desarrollo sostenible',
    'Estudio del desarrollo sostenible, los ODS y el Vivir Bien con un plan de acciones sostenibles para la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El planeta se calienta: el cambio climático"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=3 AND titulo='El cambio climático';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre cambios que la gente mayor nota en el clima: lluvias más irregulares, más calor, glaciares que retroceden, incendios. Los estudiantes recogen percepciones de su comunidad sobre el clima de antes y de ahora. Recuperan la atmósfera y la contaminación del aire ya vistas y descubren el cambio climático y sus impactos en Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el EFECTO INVERNADERO natural y su INTENSIFICACIÓN, y el CAMBIO CLIMÁTICO global: sus CAUSAS (gases de efecto invernadero, deforestación) y evidencias. Estudiamos los IMPACTOS en Bolivia (retroceso de GLACIARES, sequías, inundaciones, incendios), la MITIGACIÓN y la ADAPTACIÓN, la RESILIENCIA de las comunidades y la acción climática local y los acuerdos internacionales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan un impacto del cambio climático en su región (sequía, retroceso glaciar, inundación, incendio) con datos y testimonios, y proponen medidas de mitigación (reducir emisiones, reforestar) y de adaptación (gestión del agua, cultivos resistentes). Elaboran una campaña o propuesta de acción climática local y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el cambio climático? ¿Cómo lo aprendí? ¿Por qué Bolivia es vulnerable al cambio climático pese a contaminar poco? ¿Qué diferencia hay entre mitigar y adaptarse? ¿Qué acción asumo yo? Valoramos la responsabilidad y la acción frente al cambio climático como compromiso con la vida y la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume la responsabilidad y la acción frente al cambio climático como compromiso con la vida y la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el efecto invernadero, las causas y evidencias del cambio climático, sus impactos en Bolivia y la mitigación y adaptación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga un impacto climático en su región y propone medidas de mitigación y adaptación en una campaña de acción local.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El planeta se calienta: el cambio climático',
    'Estudio del cambio climático y sus impactos en Bolivia con una campaña de mitigación y adaptación local.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Organizar el territorio y prevenir riesgos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=3 AND titulo='El ordenamiento territorial y los riesgos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo crece nuestra ciudad o comunidad y notamos casas en laderas, junto a ríos o sin servicios. Los estudiantes identifican zonas de riesgo cercanas (deslizamientos, inundaciones) y se preguntan cómo se decide dónde construir. Recuperan la geografía física y la población ya vistas y descubren el ordenamiento territorial y la gestión del riesgo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el ESPACIO GEOGRÁFICO como construcción social y el ORDENAMIENTO TERRITORIAL: el USO DEL SUELO (urbano, rural, productivo, de conservación) y la URBANIZACIÓN en Bolivia. Estudiamos la GESTIÓN DEL RIESGO de desastres (AMENAZA, VULNERABILIDAD, prevención) ante sismos, inundaciones, deslizamientos y heladas, los MAPAS DE RIESGO y la planificación territorial para el Vivir Bien con participación comunitaria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes elaboran un mapa de riesgos de su comunidad o escuela identificando amenazas y zonas vulnerables, y diseñan un plan de prevención y respuesta (rutas de evacuación, medidas de mitigación). Proponen criterios de ordenamiento territorial para un crecimiento seguro y sostenible, y presentan sus mapas y planes. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el ordenamiento territorial y los riesgos? ¿Cómo lo aprendí? ¿Por qué algunos desastres se pueden prevenir? ¿Qué hace vulnerable a una comunidad? ¿Cómo aporto a un territorio más seguro? Valoramos la planificación del territorio y la gestión del riesgo como cuidado de la vida y la comunidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la planificación del territorio y la gestión del riesgo como cuidado de la vida y la comunidad y actúa con prevención.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el ordenamiento territorial, el uso del suelo y la gestión del riesgo de desastres (amenaza, vulnerabilidad, prevención).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa de riesgos de su comunidad y diseña un plan de prevención y criterios de ordenamiento territorial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Organizar el territorio y prevenir riesgos',
    'Estudio del ordenamiento territorial y la gestión del riesgo con un mapa de riesgos y un plan de prevención de la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Bolivia en el mundo: geopolítica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=3 AND titulo='Bolivia en el mundo: geopolítica e integración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa de Sudamérica y ubicamos a Bolivia, sus países vecinos y sus recursos estratégicos (gas, litio, agua, biodiversidad). Los estudiantes conversan sobre por qué esos recursos despiertan interés en el mundo y qué significa no tener salida al mar. Recuperan la geografía de América y la economía de Bolivia y descubren la geopolítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOPOLÍTICA (territorio, fronteras e intereses de los Estados) y la posición de Bolivia en Sudamérica y el mundo. Analizamos la condición MEDITERRÁNEA y la reivindicación MARÍTIMA desde la geografía, los RECURSOS ESTRATÉGICOS (gas, LITIO, agua, biodiversidad) y su importancia geopolítica, la INTEGRACIÓN REGIONAL (CAN, MERCOSUR, UNASUR/CELAC) y la SOBERANÍA territorial y la cooperación entre los pueblos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa geopolítico de Bolivia (recursos estratégicos, fronteras, vías de integración) y analizan un tema geopolítico (el litio, el gas, la salida al mar, la integración) con sus implicaciones para el país. Debaten cómo Bolivia puede aprovechar sus recursos con soberanía y presentan sus análisis y propuestas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geopolítica de Bolivia? ¿Cómo lo aprendí? ¿Por qué nuestros recursos son estratégicos para el mundo? ¿Cómo aprovecharlos con soberanía y beneficio para el pueblo? ¿Por qué importa la integración entre los pueblos? Valoramos la soberanía territorial, los recursos estratégicos y la integración solidaria como base del futuro de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la soberanía territorial, los recursos estratégicos y la integración solidaria como base del futuro de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la geopolítica de Bolivia, la condición mediterránea, los recursos estratégicos y la integración regional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa geopolítico de Bolivia y analiza un tema geopolítico con sus implicaciones de soberanía e integración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el mundo: geopolítica',
    'Estudio de la geopolítica de Bolivia (recursos estratégicos, mediterraneidad, integración) con un mapa geopolítico y el análisis de un tema.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '3°' AND c.trimestre = 3;

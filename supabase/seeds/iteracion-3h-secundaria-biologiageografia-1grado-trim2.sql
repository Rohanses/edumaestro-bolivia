-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3h — Secundaria · Biología-Geografía · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: las funciones vitales (nutrición y
--   relación/reproducción), la hidrósfera y la atmósfera, y los climas y
--   regiones geográficas de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','1°',2,1,
 'Desarrollamos la comprensión científica de la vida y del planeta mediante el estudio de las funciones vitales de los seres vivos, la hidrósfera y la atmósfera y los climas y regiones de Bolivia, para fortalecer el pensamiento científico y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en funciones vitales, agua/aire y climas. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','1°',2,1,
 'Investigamos las funciones de nutrición, relación y reproducción de los seres vivos, la dinámica del agua y la atmósfera y las regiones geográficas de Bolivia, relacionando la biología y la geografía con la conservación de la vida y el territorio.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y relación vida-territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','1°',2,
 'Las funciones vitales: la nutrición',
 'La nutrición como función vital. Seres autótrofos y heterótrofos. La fotosíntesis: proceso por el cual las plantas fabrican su alimento (luz, agua, CO₂, clorofila → glucosa + O₂). La respiración celular. La nutrición en animales: tipos de alimentación (herbívoros, carnívoros, omnívoros). La importancia de los productores en la naturaleza.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','1°',2,
 'Las funciones vitales: relación y reproducción',
 'La función de relación: cómo los seres vivos responden a los estímulos del medio (irritabilidad, tropismos en plantas, sistema nervioso en animales). La función de reproducción: asexual (gemación, esporulación, vegetativa) y sexual (con gametos). Ovíparos, vivíparos y ovovivíparos. El ciclo de vida de los seres vivos. La continuidad de la vida.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','1°',2,
 'La hidrósfera y la atmósfera',
 'La hidrósfera: el agua en el planeta (océanos, ríos, lagos, glaciares, aguas subterráneas). El ciclo del agua. La importancia y el cuidado del agua dulce. La atmósfera: sus capas y composición. El aire y su importancia para la vida. El tiempo atmosférico y los fenómenos (lluvia, viento, presión). La contaminación del agua y del aire.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','1°',2,
 'Climas y regiones geográficas de Bolivia',
 'Los factores del clima (latitud, altitud, relieve). Los elementos del clima (temperatura, precipitación, humedad). Los pisos ecológicos andinos. Las grandes regiones geográficas de Bolivia: Altiplano, Valles, Yungas, Llanos/Amazonía y Chaco; su clima, relieve, flora, fauna y producción. La relación entre el clima, el paisaje y las formas de vida.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La fábrica de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=2 AND titulo='Las funciones vitales: la nutrición';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos una planta y preguntamos: ¿de dónde saca su alimento si no come como los animales? Comparamos cómo se nutre una planta y un animal. Si es posible, montamos un experimento de fotosíntesis (una planta al sol y otra en oscuridad) para observar en los días siguientes. Los estudiantes plantean hipótesis. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la NUTRICIÓN como función vital y la diferencia entre AUTÓTROFOS y HETERÓTROFOS. Explicamos la FOTOSÍNTESIS (luz + agua + CO₂ + clorofila → glucosa + oxígeno) y la RESPIRACIÓN CELULAR. Estudiamos la nutrición en los ANIMALES (herbívoros, carnívoros, omnívoros) y la importancia de los PRODUCTORES como base de la vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de la fotosíntesis con sus elementos y productos, y registran el experimento si lo montaron. En grupos, clasifican seres vivos de Bolivia según su tipo de nutrición y explican por qué las plantas son la base de las cadenas alimentarias. Presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la nutrición de los seres vivos? ¿Cómo lo aprendí? ¿Por qué las plantas son la "fábrica de la vida"? ¿Qué relación hay entre la fotosíntesis y el aire que respiramos? Valoramos a las plantas y la importancia de cuidarlas para la vida del planeta. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora a las plantas como base de la vida y demuestra curiosidad científica e interés por el cuidado de la naturaleza.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la nutrición autótrofa y heterótrofa, la fotosíntesis, la respiración celular y los tipos de alimentación animal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Esquematiza la fotosíntesis, registra un experimento y clasifica seres vivos según su tipo de nutrición.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fábrica de la vida',
    'Estudio de la nutrición y la fotosíntesis con un experimento y la clasificación de seres vivos por su nutrición.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La vida se relaciona y se perpetúa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=2 AND titulo='Las funciones vitales: relación y reproducción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo una planta crece hacia la luz y cómo un animal reacciona ante un estímulo (ruido, contacto). Conversamos: ¿cómo "sienten" los seres vivos? Observamos imágenes de distintas formas de reproducción (una planta que rebrota de un esqueje, un ave con sus huevos, un mamífero con sus crías) y planteamos cómo se continúa la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la función de RELACIÓN: la irritabilidad, los tropismos en las plantas y el sistema nervioso en los animales. Estudiamos la función de REPRODUCCIÓN: ASEXUAL (gemación, esporulación, propagación vegetativa) y SEXUAL (unión de gametos). Distinguimos OVÍPAROS, VIVÍPAROS y OVOVIVÍPAROS y conocemos el CICLO DE VIDA y la continuidad de la vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un cuadro comparativo de la reproducción asexual y sexual con ejemplos de Bolivia. En grupos investigan el ciclo de vida de un ser vivo (una planta, un insecto, un anfibio) y lo representan en un esquema. Cada grupo explica cómo se relaciona y se reproduce el ser vivo estudiado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones de relación y reproducción? ¿Cómo lo aprendí? ¿En qué se diferencian la reproducción asexual y la sexual? ¿Por qué la reproducción asegura la continuidad de la vida? Valoramos la vida como un proceso maravilloso que debemos respetar y cuidar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la vida y su continuidad y aborda con respeto y madurez el estudio de la reproducción de los seres vivos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las funciones de relación y reproducción de los seres vivos, sus tipos y los ciclos de vida.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Compara la reproducción asexual y sexual y representa el ciclo de vida de un ser vivo con ejemplos de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La vida se relaciona y se perpetúa',
    'Estudio de las funciones de relación y reproducción con cuadros comparativos y el ciclo de vida de un ser vivo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Agua y aire para la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=2 AND titulo='La hidrósfera y la atmósfera';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos la situación del agua en Bolivia: el deshielo de los glaciares, la desecación del lago Poopó, la contaminación de ríos. Los estudiantes conversan sobre de dónde viene el agua que consumen. Observamos el cielo y describimos el tiempo atmosférico del día y de la semana. Planteamos por qué el agua y el aire son vitales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la HIDRÓSFERA: el agua del planeta (océanos, ríos, lagos, glaciares, aguas subterráneas) y el CICLO DEL AGUA. Conocemos la importancia y el cuidado del agua dulce. Estudiamos la ATMÓSFERA: sus capas y composición, la importancia del aire, el TIEMPO ATMOSFÉRICO y sus fenómenos (lluvia, viento, presión). Analizamos la CONTAMINACIÓN del agua y del aire. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del ciclo del agua y un registro del tiempo atmosférico durante una semana. En grupos investigan un problema real del agua o el aire en Bolivia (glaciares, lago Poopó, contaminación urbana) y proponen acciones de cuidado, presentando una campaña o infografía. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la hidrósfera y la atmósfera? ¿Cómo lo aprendí? ¿Por qué el agua dulce y el aire limpio son tan valiosos? ¿Qué problemas hídricos y atmosféricos enfrenta Bolivia y cómo puedo aportar? Valoramos el agua y el aire como bienes comunes que debemos proteger. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el agua y el aire como bienes comunes vitales y asume compromisos para su cuidado y la prevención de la contaminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la hidrósfera, el ciclo del agua, la atmósfera, el tiempo atmosférico y los problemas de contaminación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Esquematiza el ciclo del agua, registra el tiempo atmosférico e investiga un problema del agua o el aire de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Agua y aire para la vida',
    'Estudio de la hidrósfera y la atmósfera con el ciclo del agua y una campaña sobre un problema hídrico o atmosférico de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Las regiones de mi Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=2 AND titulo='Climas y regiones geográficas de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos imágenes de los distintos paisajes de Bolivia (el Altiplano, los Valles, los Yungas, la Amazonía, el Chaco) y los productos de cada región. Los estudiantes los comparan: ¿por qué son tan distintos si están en el mismo país? Relacionan el clima con la altitud y plantean cómo influye en la vida de las personas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos los FACTORES del clima (latitud, altitud, relieve) y sus ELEMENTOS (temperatura, precipitación, humedad). Conocemos los PISOS ECOLÓGICOS andinos. Estudiamos las grandes REGIONES GEOGRÁFICAS de Bolivia (Altiplano, Valles, Yungas, Llanos/Amazonía, Chaco): su clima, relieve, flora, fauna y producción, y la relación entre el clima, el paisaje y las formas de vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, cada uno investiga una región geográfica de Bolivia y elabora una ficha completa (clima, relieve, flora, fauna, productos, forma de vida) y la ubica en un mapa. Construimos entre todos un gran "mapa de las regiones de Bolivia" con sus características. Cada grupo presenta su región. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los climas y las regiones de Bolivia? ¿Cómo lo aprendí? ¿Cómo influye el clima en la vida y la producción de cada región? ¿Por qué Bolivia es tan diversa geográficamente? Valoramos la diversidad geográfica y ecológica de nuestro país como una gran riqueza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad geográfica y ecológica de Bolivia y la relación armónica entre las personas y su territorio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los factores y elementos del clima, los pisos ecológicos y las regiones geográficas de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una región geográfica de Bolivia, elabora su ficha y la ubica en un mapa relacionando clima, paisaje y vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las regiones de mi Bolivia',
    'Estudio de los climas y las regiones geográficas de Bolivia con fichas y un mapa de las regiones y sus características.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '1°' AND c.trimestre = 2;

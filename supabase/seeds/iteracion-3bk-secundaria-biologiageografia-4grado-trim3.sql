-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bk — Secundaria · Biología-Geografía · 4° · Trimestre 3
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: la Tierra en el universo (astronomía), la biosfera y los
--   biomas mundiales, los ciclos biogeoquímicos, y la crisis ambiental global
--   y la sostenibilidad planetaria.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','4°',3,1,
 'Desarrollamos la comprensión científica del cosmos y la biosfera mediante el estudio de la Tierra en el universo, los biomas mundiales, los ciclos biogeoquímicos y la crisis ambiental global, para fortalecer el pensamiento científico y el compromiso con la sostenibilidad de la vida y la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en astronomía, biomas, ciclos y sostenibilidad. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','4°',3,1,
 'Investigamos el universo y la posición de la Tierra, los grandes biomas y los ciclos de la materia y la crisis ambiental planetaria, asumiendo compromisos de conservación y sostenibilidad en armonía con la Madre Tierra al concluir el cuarto grado.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en sostenibilidad y compromiso planetario. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','4°',3,
 'La Tierra en el universo',
 'El universo y su origen (el Big Bang, noción). Las galaxias, las estrellas y el sistema solar. El Sol y los planetas. La Tierra como planeta: sus movimientos (rotación y traslación) y sus consecuencias (el día y la noche, las estaciones, las zonas climáticas). La Luna y sus fases; los eclipses y las mareas. La astronomía y su historia. La observación del cielo y la cosmovisión astronómica de los pueblos andinos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',3,
 'La biosfera y los biomas del mundo',
 'La biosfera como el conjunto de la vida en el planeta. Los grandes biomas terrestres (selva, sabana, desierto, bosque templado, taiga, tundra, pradera) y acuáticos. Los factores que determinan los biomas (clima, latitud, altitud). La distribución de la vida en la Tierra. Los biomas de América y de Bolivia. La adaptación de los seres vivos a cada bioma. La biodiversidad como expresión de la biosfera.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','4°',3,
 'Los ciclos biogeoquímicos y el equilibrio del planeta',
 'El flujo de la materia en la biosfera. Los ciclos biogeoquímicos: el ciclo del agua, del carbono, del nitrógeno, del oxígeno y del fósforo. La interconexión de los ciclos y el equilibrio de los ecosistemas. La importancia de los ciclos para la vida. La alteración humana de los ciclos (el exceso de CO₂, la contaminación con nitrógeno). La relación entre los ciclos y los problemas ambientales globales. El planeta como un sistema integrado.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','4°',3,
 'La crisis ambiental global y la sostenibilidad planetaria',
 'Los grandes problemas ambientales planetarios: el cambio climático, la pérdida de biodiversidad, la deforestación, la contaminación de los océanos y la crisis del agua. Los límites del planeta y la huella ecológica. El desarrollo sostenible y los Objetivos de Desarrollo Sostenible (ODS). La acción climática y los acuerdos internacionales. El Vivir Bien y los derechos de la Madre Tierra. El compromiso de la juventud con la sostenibilidad y el futuro del planeta.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Un punto azul: la Tierra en el universo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=3 AND titulo='La Tierra en el universo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Miramos imágenes del cosmos y de la Tierra vista desde el espacio (el "punto azul"). Conversamos sobre por qué hay día y noche, por qué cambian las estaciones y qué saberes astronómicos tenían los pueblos andinos. Los estudiantes recuperan la estructura de la Tierra y la geografía ya vistas y amplían la mirada al universo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el UNIVERSO y su origen (el BIG BANG), las GALAXIAS, las ESTRELLAS y el SISTEMA SOLAR (el Sol y los planetas). Estudiamos la TIERRA como planeta: sus MOVIMIENTOS (rotación y traslación) y sus consecuencias (día y noche, ESTACIONES, zonas climáticas), la LUNA y sus FASES, los ECLIPSES y las mareas, la ASTRONOMÍA y la COSMOVISIÓN astronómica de los pueblos andinos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen un modelo del sistema solar o una maqueta que explique los movimientos de la Tierra y el origen de las estaciones, el día y la noche. Investigan la astronomía de los pueblos andinos (la Cruz del Sur, las Pléyades/Qutu, el solsticio y el Año Nuevo Andino) y la relacionan con la ciencia, presentando sus modelos y hallazgos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Tierra en el universo? ¿Cómo lo aprendí? ¿Por qué hay estaciones y fases de la Luna? ¿Qué significa que la Tierra sea un pequeño punto en el cosmos? ¿Qué sabían los pueblos andinos del cielo? Valoramos la astronomía, el asombro ante el universo y los saberes astronómicos de nuestros pueblos, y el cuidado de nuestro único hogar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro ante el universo, valora los saberes astronómicos de los pueblos andinos y el cuidado de la Tierra como único hogar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el universo, el sistema solar y los movimientos de la Tierra y sus consecuencias (estaciones, día y noche, fases lunares).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye un modelo de los movimientos de la Tierra e investiga la astronomía de los pueblos andinos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Un punto azul: la Tierra en el universo',
    'Estudio del universo y los movimientos de la Tierra con un modelo del sistema solar y la astronomía de los pueblos andinos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los grandes paisajes vivos: los biomas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=3 AND titulo='La biosfera y los biomas del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Comparamos paisajes muy distintos: la selva amazónica, el desierto, la tundra, el altiplano. Los estudiantes notan que en cada uno viven plantas y animales adaptados a su clima. Recuperan los ecosistemas y la biodiversidad ya vistos y descubren la biosfera y los grandes biomas del mundo, donde se distribuye la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIOSFERA y los grandes BIOMAS terrestres (selva, sabana, desierto, bosque templado, taiga, TUNDRA, pradera) y acuáticos. Estudiamos los FACTORES que los determinan (clima, LATITUD, ALTITUD) y la distribución de la vida en la Tierra. Analizamos los biomas de AMÉRICA y de BOLIVIA, las ADAPTACIONES de los seres vivos a cada bioma y la biodiversidad como expresión de la biosfera. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa de los biomas del mundo o de Bolivia y una ficha de un bioma (clima, vegetación, fauna, adaptaciones). En grupos, comparan dos biomas muy distintos y explican cómo el clima y la latitud/altitud determinan la vida, relacionándolo con los pisos ecológicos de Bolivia, y presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biosfera y los biomas? ¿Cómo lo aprendí? ¿Por qué la vida se distribuye en grandes biomas? ¿Cómo se adaptan los seres vivos a cada uno? ¿Por qué Bolivia tiene tantos biomas? Valoramos la biosfera y la diversidad de los grandes paisajes vivos del planeta y de Bolivia como riqueza que debemos cuidar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biosfera y la diversidad de los biomas del planeta y de Bolivia como riqueza que debemos conocer y cuidar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biosfera, los grandes biomas, los factores que los determinan y la adaptación de los seres vivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa de biomas y una ficha de un bioma y compara biomas explicando la relación clima-vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los grandes paisajes vivos: los biomas',
    'Estudio de la biosfera y los biomas del mundo con un mapa de biomas y la comparación de la relación clima-vida.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los ciclos que sostienen la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=3 AND titulo='Los ciclos biogeoquímicos y el equilibrio del planeta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Seguimos el viaje de una molécula de agua o de carbono: del aire a una planta, de la planta a un animal, de nuevo al suelo y al aire. Los estudiantes notan que la materia circula sin perderse. Recuperan los ciclos biogeoquímicos vistos en 2°-3° y los profundizan, comprendiendo cómo sostienen el equilibrio del planeta. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el FLUJO DE LA MATERIA en la biosfera y los CICLOS BIOGEOQUÍMICOS: el del AGUA, el del CARBONO, el del NITRÓGENO, el del OXÍGENO y el del fósforo, y su INTERCONEXIÓN. Estudiamos su importancia para el EQUILIBRIO de los ecosistemas y la vida, la ALTERACIÓN HUMANA de los ciclos (exceso de CO₂, contaminación con nitrógeno) y su relación con los problemas ambientales globales, viendo el planeta como un SISTEMA INTEGRADO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de un ciclo biogeoquímico (el del carbono o el del agua) mostrando cómo circula la materia y dónde interviene el ser humano alterándolo. Relacionan la alteración de un ciclo con un problema ambiental concreto (el exceso de CO₂ con el cambio climático) y proponen acciones para restablecer el equilibrio, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ciclos biogeoquímicos? ¿Cómo lo aprendí? ¿Por qué la materia circula y nunca se pierde? ¿Cómo altera el ser humano estos ciclos? ¿Cómo se conecta esto con los problemas ambientales? Valoramos el equilibrio de los ciclos del planeta y la responsabilidad de no romperlos para sostener la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el equilibrio de los ciclos del planeta y asume la responsabilidad de no romperlos para sostener la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los ciclos biogeoquímicos, su interconexión, su importancia para el equilibrio y la alteración humana de los ciclos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Esquematiza un ciclo biogeoquímico, relaciona su alteración con un problema ambiental y propone acciones de equilibrio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los ciclos que sostienen la vida',
    'Estudio de los ciclos biogeoquímicos y el equilibrio del planeta con un esquema de un ciclo y su relación con un problema ambiental.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Salvar el planeta: crisis y sostenibilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=3 AND titulo='La crisis ambiental global y la sostenibilidad planetaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Vemos datos e imágenes de la crisis ambiental global: glaciares que desaparecen, océanos con plástico, especies que se extinguen, incendios. Los estudiantes expresan cómo les afecta y qué ven en Bolivia. Integran todo lo aprendido (biomas, ciclos, clima) para comprender la crisis ambiental planetaria y el camino de la sostenibilidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los grandes PROBLEMAS AMBIENTALES planetarios: el CAMBIO CLIMÁTICO, la pérdida de BIODIVERSIDAD, la DEFORESTACIÓN, la contaminación de los OCÉANOS y la crisis del AGUA. Estudiamos los LÍMITES del planeta y la HUELLA ECOLÓGICA, el DESARROLLO SOSTENIBLE y los ODS, la ACCIÓN CLIMÁTICA y los acuerdos internacionales, el VIVIR BIEN y los DERECHOS DE LA MADRE TIERRA y el compromiso de la juventud. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes investigan un problema ambiental global y su expresión en Bolivia (con datos), lo relacionan con los ODS y diseñan un proyecto de acción ambiental concreto para su comunidad o escuela (reforestación, gestión de residuos, ahorro de agua o energía). Lo ejecutan o lo presentan como propuesta, asumiendo un compromiso con la sostenibilidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la crisis ambiental y la sostenibilidad? ¿Cómo lo aprendí? ¿Por qué el planeta tiene límites? ¿Qué puedo hacer yo y mi generación? ¿Cómo se relaciona el Vivir Bien con la sostenibilidad? Valoramos el compromiso con la sostenibilidad del planeta y el cuidado de la Madre Tierra como responsabilidad de toda la humanidad y de la juventud. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume un compromiso activo con la sostenibilidad del planeta y el cuidado de la Madre Tierra como responsabilidad de la juventud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la crisis ambiental global, los límites del planeta, la huella ecológica, el desarrollo sostenible y los ODS.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga un problema ambiental global y su expresión en Bolivia y diseña y ejecuta un proyecto de acción ambiental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Salvar el planeta: crisis y sostenibilidad',
    'Estudio de la crisis ambiental global y la sostenibilidad planetaria con un proyecto de acción ambiental para la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '4°' AND c.trimestre = 3;

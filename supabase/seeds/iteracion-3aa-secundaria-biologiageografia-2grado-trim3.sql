-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3aa — Secundaria · Biología-Geografía · 2° · Trimestre 3
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: anatomía y fisiología humana I (nutrición), anatomía y
--   fisiología humana II (relación y reproducción) y salud, la ecología y
--   la dinámica de los ecosistemas, y la geografía humana y económica.
-- Primer seed con la convención de doble letra (…3z → 3aa, 3ab…).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','2°',3,1,
 'Desarrollamos la comprensión científica del cuerpo humano y del territorio mediante el estudio de la anatomía y fisiología humana, la salud, la ecología y la geografía humana y económica, para fortalecer el autocuidado, la conciencia ambiental y el compromiso con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en cuerpo humano, salud, ecología y geografía humana. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','2°',3,1,
 'Investigamos el funcionamiento de los sistemas del cuerpo humano y el cuidado de la salud, la dinámica de los ecosistemas y la geografía humana y económica del mundo, asumiendo el autocuidado y compromisos de conservación y desarrollo sostenible en armonía con la Madre Tierra.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en salud, conservación y desarrollo sostenible. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','2°',3,
 'Anatomía y fisiología humana I: la nutrición',
 'El cuerpo humano y la función de nutrición. El sistema digestivo: órganos, digestión y absorción de nutrientes. El sistema respiratorio: órganos e intercambio de gases. El sistema circulatorio: corazón, sangre y vasos, y el transporte de sustancias. El sistema excretor: riñones y eliminación de desechos. La relación entre los cuatro sistemas. Los hábitos para una nutrición saludable.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','2°',3,
 'Anatomía y fisiología humana II: relación, reproducción y salud',
 'La función de relación: el sistema nervioso (neurona, encéfalo, actos voluntarios y reflejos), el sistema endocrino (hormonas) y los órganos de los sentidos. El sistema locomotor (huesos y músculos). La función de reproducción: los aparatos reproductores y los cambios de la adolescencia. La salud integral, la prevención (vacunas, higiene), la salud sexual y reproductiva responsable y la prevención de adicciones.',
 2, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','2°',3,
 'La ecología y la dinámica de los ecosistemas',
 'Profundización en la ecología. Los componentes del ecosistema y las relaciones entre los seres vivos (intraespecíficas e interespecíficas: depredación, competencia, simbiosis). Las cadenas y redes tróficas y las pirámides ecológicas. El flujo de energía y los ciclos biogeoquímicos (agua, carbono, nitrógeno). La sucesión ecológica. El impacto humano sobre los ecosistemas y la pérdida de equilibrio.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','2°',3,
 'Geografía humana y económica del mundo',
 'La población mundial: distribución, crecimiento, densidad y movimientos migratorios. La urbanización y las grandes ciudades. Las actividades económicas: sectores primario, secundario y terciario. El comercio mundial y la globalización. El desarrollo desigual: países desarrollados y en desarrollo. Los problemas socioambientales globales (pobreza, cambio climático). El lugar de Bolivia y América Latina en el mundo.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La máquina de la vida: nutrición"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=3 AND titulo='Anatomía y fisiología humana I: la nutrición';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Seguimos el camino de un bocado de comida: desde que lo masticamos hasta que la energía llega a cada célula. Los estudiantes se preguntan cómo se transforma el alimento, cómo llega el oxígeno a la sangre y cómo se eliminan los desechos. Recuperan la nutrición de los seres vivos vista en 1° y la aplican ahora a su propio cuerpo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la función de NUTRICIÓN y los cuatro sistemas que la realizan: el DIGESTIVO (digestión y absorción), el RESPIRATORIO (intercambio de gases), el CIRCULATORIO (corazón, sangre, vasos y transporte) y el EXCRETOR (riñones y eliminación de desechos). Explicamos cómo los cuatro sistemas se RELACIONAN para llevar nutrientes y oxígeno a cada célula, y los hábitos para una nutrición saludable. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema o maqueta del recorrido de los nutrientes y el oxígeno por los sistemas digestivo, respiratorio, circulatorio y excretor, mostrando cómo se relacionan. Analizan hábitos saludables y dañinos (alimentación, sedentarismo, tabaco) y elaboran recomendaciones de autocuidado para la adolescencia, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la nutrición y los sistemas del cuerpo? ¿Cómo lo aprendí? ¿Por qué los cuatro sistemas deben trabajar juntos? ¿Qué hábitos cuidan mi cuerpo y cuáles lo dañan? ¿Qué voy a mejorar en mi autocuidado? Valoramos el conocimiento del cuerpo como base para cuidar nuestra salud y la de la comunidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento del cuerpo para el autocuidado y asume hábitos saludables de alimentación y actividad física.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los sistemas digestivo, respiratorio, circulatorio y excretor y su relación en la función de nutrición.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el recorrido de los nutrientes y el oxígeno por los sistemas del cuerpo y formula recomendaciones de autocuidado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La máquina de la vida: nutrición',
    'Estudio de los sistemas digestivo, respiratorio, circulatorio y excretor con una maqueta del recorrido de los nutrientes y el autocuidado.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Sentir, pensar y crecer: relación y reproducción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=3 AND titulo='Anatomía y fisiología humana II: relación, reproducción y salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de experiencias cercanas: por qué retiramos la mano del fuego sin pensar, cómo el cuerpo cambia en la adolescencia, cómo nos afectan las emociones. Los estudiantes conversan con respeto sobre los cambios que viven y se preguntan qué sistemas del cuerpo los controlan. Descubren las funciones de relación y reproducción y la importancia de cuidarse. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la función de RELACIÓN: el sistema NERVIOSO (neurona, encéfalo, actos voluntarios y reflejos), el sistema ENDOCRINO (hormonas) y los órganos de los SENTIDOS, y el sistema LOCOMOTOR (huesos y músculos). Estudiamos la función de REPRODUCCIÓN: los aparatos reproductores y los cambios de la adolescencia. Abordamos la SALUD integral, la prevención (vacunas, higiene), la salud sexual y reproductiva responsable y la prevención de adicciones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del arco reflejo o del sistema nervioso y un cuadro de los cambios físicos y emocionales de la adolescencia. En grupos, preparan una campaña de salud para adolescentes (autocuidado, prevención de adicciones, salud sexual y reproductiva responsable con información veraz) y la comparten con respeto en el curso o la escuela. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones de relación y reproducción y la salud? ¿Cómo lo aprendí? ¿Por qué es importante conocer y cuidar mi cuerpo en la adolescencia? ¿Cómo tomo decisiones responsables sobre mi salud? ¿Por qué debo informarme con fuentes confiables? Valoramos el autocuidado, el respeto al propio cuerpo y al de los demás y la salud como derecho. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el autocuidado, el respeto al propio cuerpo y al de los demás y decisiones responsables sobre la salud en la adolescencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los sistemas nervioso, endocrino, locomotor y reproductor, los cambios de la adolescencia y la salud integral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Explica las funciones de relación y reproducción y elabora una campaña de salud y autocuidado para la adolescencia con información veraz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sentir, pensar y crecer: relación y reproducción',
    'Estudio de los sistemas nervioso, endocrino, locomotor y reproductor con una campaña de salud y autocuidado para la adolescencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El equilibrio de la naturaleza"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=3 AND titulo='La ecología y la dinámica de los ecosistemas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un ecosistema cercano (un río, un bosque, un campo de cultivo) y nos preguntamos quién come a quién, de dónde viene la energía y qué pasaría si desapareciera una especie. Los estudiantes recuperan las cadenas tróficas de 1° y profundizan en las relaciones entre los seres vivos y en cómo el ser humano altera ese equilibrio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Profundizamos la ECOLOGÍA: los componentes del ecosistema y las RELACIONES entre los seres vivos (intra e interespecíficas: depredación, competencia, simbiosis). Estudiamos las CADENAS y REDES tróficas y las PIRÁMIDES ecológicas, el FLUJO DE ENERGÍA y los CICLOS biogeoquímicos (agua, carbono, nitrógeno) y la SUCESIÓN ecológica. Analizamos el IMPACTO HUMANO sobre los ecosistemas y la pérdida de equilibrio. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen una red trófica y una pirámide ecológica de un ecosistema boliviano y representan un ciclo biogeoquímico (el del agua o el del carbono). Analizan un caso de alteración de un ecosistema de su región (contaminación, deforestación) prediciendo sus consecuencias y proponen acciones de restauración, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ecología y el equilibrio de los ecosistemas? ¿Cómo lo aprendí? ¿Por qué la desaparición de una especie afecta a todo el ecosistema? ¿Cómo altera el ser humano el equilibrio natural? ¿Qué puedo hacer para protegerlo? Valoramos el equilibrio de la naturaleza y asumimos el compromiso de cuidar la vida en comunidad con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el equilibrio de los ecosistemas y asume compromisos de cuidado de la vida en convivencia con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las relaciones entre los seres vivos, las redes tróficas, los ciclos biogeoquímicos y el impacto humano en los ecosistemas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye redes tróficas y ciclos biogeoquímicos, analiza alteraciones de un ecosistema y propone acciones de restauración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El equilibrio de la naturaleza',
    'Estudio de la dinámica de los ecosistemas (redes tróficas, ciclos e impacto humano) con el análisis de un ecosistema boliviano y acciones de restauración.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El mundo y su gente"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=3 AND titulo='Geografía humana y económica del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de objetos cotidianos (un celular, una prenda de ropa) y rastreamos de qué países vienen. Los estudiantes observan mapas de población mundial y notan que la gente no se distribuye de forma pareja y que hay países muy ricos y otros muy pobres. Recuperan la geografía humana de Bolivia de 1° y amplían la mirada al mundo y su economía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOGRAFÍA HUMANA y ECONÓMICA: la POBLACIÓN mundial (distribución, crecimiento, densidad, MIGRACIONES) y la URBANIZACIÓN. Estudiamos las ACTIVIDADES ECONÓMICAS (sectores primario, secundario y terciario), el COMERCIO mundial y la GLOBALIZACIÓN, y el DESARROLLO DESIGUAL (países desarrollados y en desarrollo). Analizamos los problemas socioambientales globales y el lugar de Bolivia y América Latina en el mundo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes interpretan mapas y gráficos de población y desarrollo mundial y elaboran un cuadro comparativo entre un país desarrollado y uno en desarrollo (indicadores, economía, calidad de vida). Analizan cómo la globalización afecta a Bolivia y proponen, con sentido crítico, ideas para un desarrollo más justo y sostenible, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía humana y económica del mundo? ¿Cómo lo aprendí? ¿Por qué existe tanta desigualdad entre los países? ¿Cómo nos afecta la globalización a los bolivianos? ¿Qué papel queremos que tenga Bolivia en el mundo? Valoramos una mirada crítica y solidaria sobre el mundo y el compromiso con un desarrollo justo y sostenible. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume una mirada crítica y solidaria sobre la desigualdad mundial y se compromete con un desarrollo justo y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la población mundial, las actividades económicas, la globalización y el desarrollo desigual y el lugar de Bolivia en el mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Interpreta mapas y datos de población y desarrollo, compara países y analiza críticamente los efectos de la globalización en Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo y su gente',
    'Estudio de la geografía humana y económica del mundo con la comparación de países y el análisis crítico de la globalización en Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '2°' AND c.trimestre = 3;

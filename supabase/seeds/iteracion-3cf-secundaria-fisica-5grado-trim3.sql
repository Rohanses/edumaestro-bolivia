-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cf — Secundaria · Física · 5° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: la ELECTRICIDAD y el MAGNETISMO cuantitativos — la
--   electrostática, la corriente y los circuitos, el campo magnético y la
--   inducción electromagnética.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','5°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio cuantitativo de la electrostática, la corriente y los circuitos, el campo magnético y la inducción electromagnética, a través de la experimentación y la resolución de problemas, para comprender los fenómenos electromagnéticos y su aplicación en la tecnología.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en electrostática, circuitos y electromagnetismo. Verbo: Desarrollamos.'),
('Secundaria','Física','5°',3,1,
 'Investigamos las cargas y los campos eléctricos, los circuitos, el campo magnético y la inducción, mediante experimentos, montajes y problemas, para relacionar la física con la tecnología, la generación de energía y las comunicaciones.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','5°',3,
 'La electrostática',
 'La carga eléctrica y su conservación y cuantización. La ley de Coulomb (F = k·q₁·q₂/r²) y su tratamiento vectorial. El campo eléctrico (E) y las líneas de campo. El potencial eléctrico y la diferencia de potencial. La energía potencial eléctrica. Los conductores y los aislantes y la distribución de carga. Los capacitores y la capacidad (noción). Las aplicaciones de la electrostática. La resolución de problemas de fuerzas y campos eléctricos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',3,
 'La corriente eléctrica y los circuitos',
 'La corriente eléctrica, la intensidad y la densidad de corriente. La resistencia eléctrica y la resistividad. La ley de Ohm (V = I·R). La asociación de resistencias en serie, paralelo y mixta y el cálculo de la resistencia equivalente. Las leyes de Kirchhoff (noción). La potencia eléctrica y el efecto Joule. La energía eléctrica y su consumo. El uso seguro y eficiente de la electricidad. La resolución de problemas de circuitos.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','5°',3,
 'El campo magnético y las fuerzas magnéticas',
 'El magnetismo y el campo magnético. Los imanes y el campo magnético terrestre. El campo magnético creado por una corriente (Oersted) y por un solenoide. La fuerza magnética sobre una carga en movimiento y sobre un conductor con corriente (la fuerza de Lorentz, noción). El motor eléctrico. Las aplicaciones del campo magnético en la tecnología. La resolución de problemas de fuerzas y campos magnéticos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',3,
 'La inducción electromagnética',
 'El flujo magnético. La ley de Faraday de la inducción electromagnética y la ley de Lenz. La generación de corriente por un campo magnético variable. El generador y el alternador. La corriente alterna y la corriente continua. El transformador y el transporte de la energía eléctrica. La síntesis del electromagnetismo (las ecuaciones de Maxwell, noción) y las ondas electromagnéticas. Las aplicaciones en la generación y el transporte de energía.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Cargas, campos y potencial: la electrostática"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=3 AND titulo='La electrostática';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Electrizamos objetos por frotamiento y observamos atracción, repulsión y descargas. Los estudiantes representan la interacción entre cargas. Recuperan la electrostática de 3° y la retoman con rigor cuantitativo: la ley de Coulomb vectorial, el campo y el potencial eléctrico. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CARGA eléctrica (conservación, cuantización), la LEY DE COULOMB (F = k·q₁·q₂/r²) con tratamiento VECTORIAL, el CAMPO ELÉCTRICO (E) y las líneas de campo, el POTENCIAL eléctrico y la DIFERENCIA DE POTENCIAL, la ENERGÍA POTENCIAL eléctrica, los CONDUCTORES y AISLANTES y los CAPACITORES y la capacidad, con resolución de problemas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la ley de Coulomb (fuerza entre cargas, fuerza resultante) y calculan el campo y el potencial eléctrico de cargas puntuales. Realizan experiencias de electrización (electroscopio, generador electrostático) e investigan una aplicación (el pararrayos, el capacitor), presentando sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electrostática? ¿Cómo lo aprendí? ¿Qué es un campo eléctrico y un potencial? ¿Cómo calculo la fuerza entre cargas? ¿Dónde se aplica (pararrayos, capacitores, electrónica)? Valoramos la física para comprender y aprovechar los fenómenos eléctricos con rigor cuantitativo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor cuantitativo y valora la física para comprender y aprovechar los fenómenos eléctricos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la ley de Coulomb, el campo eléctrico, el potencial, la energía potencial eléctrica y los capacitores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la ley de Coulomb, calcula campos y potenciales y realiza experiencias de electrización.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cargas, campos y potencial: la electrostática',
    'Estudio cuantitativo de la electrostática (Coulomb, campo, potencial) con problemas y experiencias de electrización.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El camino de la corriente: circuitos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=3 AND titulo='La corriente eléctrica y los circuitos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Montamos circuitos con resistencias en serie, paralelo y mixto y medimos voltaje y corriente. Los estudiantes analizan cómo se distribuyen. Recuperan la Ley de Ohm y los circuitos de 3° y los retoman con rigor: resistencia equivalente, leyes de Kirchhoff y potencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CORRIENTE eléctrica, la INTENSIDAD, la RESISTENCIA y la RESISTIVIDAD, la LEY DE OHM (V = I·R), la asociación de resistencias en SERIE, PARALELO y MIXTA y la RESISTENCIA EQUIVALENTE, las LEYES DE KIRCHHOFF, la POTENCIA eléctrica y el EFECTO JOULE, la ENERGÍA eléctrica y su consumo y el uso seguro y eficiente, con resolución de problemas de circuitos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven circuitos mixtos calculando la resistencia equivalente, las corrientes y los voltajes (con Ohm y Kirchhoff) y los verifican con un montaje real cuando es posible. Calculan el consumo y el costo de energía de aparatos del hogar y elaboran un plan de eficiencia y seguridad eléctrica, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la corriente y los circuitos? ¿Cómo lo aprendí? ¿Cómo se distribuyen el voltaje y la corriente en serie y en paralelo? ¿Cómo calculo el consumo de energía? ¿Cómo uso la electricidad con seguridad y ahorro? Valoramos la electricidad como recurso valioso que debemos usar con seguridad, eficiencia y conciencia ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Asume el uso seguro, eficiente y responsable de la electricidad con conciencia ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la Ley de Ohm, la asociación de resistencias, las leyes de Kirchhoff, la potencia y la energía eléctrica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve circuitos mixtos con Ohm y Kirchhoff, calcula el consumo de energía y elabora un plan de eficiencia eléctrica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El camino de la corriente: circuitos',
    'Estudio cuantitativo de los circuitos (Ohm, Kirchhoff, potencia) con el montaje y un plan de eficiencia eléctrica.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Imanes y corrientes: el campo magnético"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=3 AND titulo='El campo magnético y las fuerzas magnéticas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Acercamos una brújula a un cable con corriente y observamos que se desvía; construimos un electroimán y vemos cómo un motor gira. Los estudiantes relacionan la corriente con el magnetismo. Recuperan el magnetismo y el electromagnetismo de 1°-3° y lo retoman con el campo magnético y la fuerza magnética. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MAGNETISMO y el CAMPO MAGNÉTICO, los IMANES y el campo magnético TERRESTRE, el campo creado por una CORRIENTE (Oersted) y por un SOLENOIDE, la FUERZA MAGNÉTICA sobre una CARGA en movimiento y sobre un CONDUCTOR con corriente (fuerza de LORENTZ) y el MOTOR ELÉCTRICO, con sus aplicaciones tecnológicas y la resolución de problemas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de fuerza magnética sobre cargas y conductores y construyen un electroimán o un motor eléctrico sencillo explicando su funcionamiento con el campo magnético. Investigan una aplicación del magnetismo (los motores, los trenes maglev, los discos) y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el campo magnético? ¿Cómo lo aprendí? ¿Por qué una corriente crea un campo magnético? ¿Cómo gira un motor eléctrico? ¿Qué tecnologías dependen del magnetismo? Valoramos el electromagnetismo como base de gran parte de la tecnología que mueve el mundo moderno. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el electromagnetismo como base de la tecnología moderna y demuestra interés por la innovación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el campo magnético, el campo creado por una corriente, la fuerza magnética y el motor eléctrico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de fuerza magnética y construye un electroimán o motor explicando su funcionamiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Imanes y corrientes: el campo magnético',
    'Estudio del campo magnético y la fuerza magnética con la construcción de un electroimán o motor eléctrico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Generar energía: la inducción electromagnética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=3 AND titulo='La inducción electromagnética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Movemos un imán dentro de una bobina conectada a un foco o medidor y vemos que se genera corriente. Los estudiantes descubren que el movimiento y el magnetismo producen electricidad: el principio de toda central eléctrica. Recuperan la inducción de 3° y la retoman con la ley de Faraday y sus aplicaciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el FLUJO MAGNÉTICO, la LEY DE FARADAY de la inducción y la LEY DE LENZ, la generación de corriente por un campo magnético VARIABLE, el GENERADOR y el ALTERNADOR, la CORRIENTE ALTERNA y CONTINUA, el TRANSFORMADOR y el TRANSPORTE de energía. Presentamos la SÍNTESIS del electromagnetismo (ecuaciones de Maxwell) y las ONDAS ELECTROMAGNÉTICAS, con aplicaciones a la generación y el transporte de energía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen un generador o un transformador sencillo y explican su funcionamiento con la ley de Faraday. Elaboran un esquema completo del camino de la energía eléctrica desde la central (hidroeléctrica, eólica) hasta el hogar, incluyendo la transformación de voltaje, y presentan su trabajo valorando el electromagnetismo en la energía. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la inducción electromagnética? ¿Cómo lo aprendí? ¿Cómo se genera la electricidad que uso? ¿Por qué se transporta en alta tensión? ¿Cómo unifica Maxwell la electricidad, el magnetismo y la luz? Valoramos el electromagnetismo como uno de los grandes logros de la física, base de la generación de energía y las comunicaciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el electromagnetismo como base de la generación de energía y las comunicaciones y demuestra asombro científico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la ley de Faraday, la inducción, el generador, el transformador y la síntesis del electromagnetismo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye un generador o transformador sencillo y esquematiza el camino de la energía eléctrica desde la central al hogar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Generar energía: la inducción electromagnética',
    'Estudio de la inducción electromagnética con la construcción de un generador o transformador y el camino de la energía eléctrica.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '5°' AND c.trimestre = 3;

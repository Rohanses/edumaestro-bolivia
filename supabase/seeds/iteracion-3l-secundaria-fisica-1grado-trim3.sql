-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3l — Secundaria · Física · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: el sonido, la electricidad, el magnetismo y la física
--   aplicada a la tecnología y la vida.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','1°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio del sonido, la electricidad, el magnetismo y la física aplicada, a través de la experimentación, para comprender los fenómenos físicos y su uso responsable en la tecnología y la vida productiva.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en sonido, electricidad, magnetismo y tecnología. Verbo: Desarrollamos.'),
('Secundaria','Física','1°',3,1,
 'Investigamos los fenómenos del sonido, la electricidad y el magnetismo y sus aplicaciones tecnológicas, mediante experimentos y montajes sencillos, para relacionar la física con la innovación, el ahorro de energía y el cuidado del entorno.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','1°',3,
 'El sonido',
 'El sonido como onda producida por la vibración de los cuerpos. La propagación del sonido en los medios (sólido, líquido, gas) y su velocidad. Las cualidades del sonido: intensidad (fuerte/débil), tono (agudo/grave) y timbre. El eco y la reverberación. La contaminación acústica y el cuidado del oído. Aplicaciones: instrumentos musicales y comunicación.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',3,
 'La electricidad',
 'La carga eléctrica (positiva y negativa) y la electricidad estática. La corriente eléctrica. El circuito eléctrico simple: pila, conductores, receptor (foco) e interruptor. Materiales conductores y aislantes. El voltaje, la corriente y la resistencia (nociones). Circuitos en serie y en paralelo (introducción). El uso seguro y el ahorro de la electricidad.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','1°',3,
 'El magnetismo',
 'Los imanes: polos norte y sur, atracción y repulsión. El campo magnético. La brújula y el magnetismo terrestre. La relación entre electricidad y magnetismo: el electroimán (electromagnetismo básico). Aplicaciones del magnetismo en la tecnología (motores, generadores, dispositivos). La construcción de un electroimán sencillo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',3,
 'La física en la tecnología y la vida',
 'La física como base de la tecnología. Los grandes avances y aplicaciones de la física (electricidad, comunicaciones, transporte, medicina). La física y la energía en Bolivia (hidroeléctricas, gas, energía solar). La ciencia y la tecnología al servicio de la comunidad y el medio ambiente. La innovación y la tecnología apropiada. El uso responsable de la tecnología.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El universo del sonido"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=3 AND titulo='El sonido';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Tocamos un tambor o una regla en el borde de la mesa y sentimos la vibración que produce el sonido. Comparamos sonidos fuertes y débiles, agudos y graves. Acercamos el oído a la mesa y golpeamos al otro extremo para oír el sonido por el sólido. Los estudiantes plantean cómo se produce y viaja el sonido. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos el SONIDO como onda producida por la VIBRACIÓN de los cuerpos y su PROPAGACIÓN en los medios (sólido, líquido, gas) y su velocidad. Conocemos las CUALIDADES del sonido: INTENSIDAD (fuerte/débil), TONO (agudo/grave) y TIMBRE. Estudiamos el ECO y la reverberación, la CONTAMINACIÓN ACÚSTICA y el cuidado del oído. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen un instrumento musical sencillo (un cordófono con ligas, una flauta de pajitas, un tambor) y experimentan cómo cambia el sonido al variar la tensión o el tamaño, explicando el tono y la intensidad. En grupos investigan la contaminación acústica en su entorno y proponen acciones para cuidar el oído. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sonido? ¿Cómo lo aprendí construyendo? ¿Por qué el sonido necesita un medio para viajar? ¿Cómo cuido mis oídos de los ruidos fuertes? Valoramos la física para comprender el sonido y cuidar nuestra salud auditiva. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad e ingenio al estudiar el sonido y valora el cuidado del oído frente a la contaminación acústica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el sonido como onda, su propagación y sus cualidades (intensidad, tono, timbre) y el eco.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye un instrumento sonoro, experimenta con las cualidades del sonido y propone el cuidado del oído.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El universo del sonido',
    'Estudio del sonido y sus cualidades con la construcción de un instrumento musical y el cuidado del oído.',
    'investigativa', 6, 'mixto', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Encendemos el circuito"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=3 AND titulo='La electricidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Frotamos un globo o una regla y atraemos papelitos (electricidad estática). Conversamos: ¿qué aparatos usan electricidad en casa? Mostramos una pila, cables y un foquito y planteamos el reto de encenderlo. Los estudiantes proponen cómo conectar los elementos para que el foco prenda. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos la CARGA ELÉCTRICA (positiva y negativa) y la electricidad ESTÁTICA. Definimos la CORRIENTE eléctrica y el CIRCUITO simple (pila, conductores, receptor, interruptor) y los materiales CONDUCTORES y AISLANTES. Conocemos las nociones de VOLTAJE, CORRIENTE y RESISTENCIA y los circuitos en SERIE y en PARALELO, y el uso SEGURO y el ahorro de electricidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes arman un circuito eléctrico simple con pila, cables y foquito y comprueban el interruptor; luego prueban qué materiales conducen la electricidad. Montan un circuito en serie y otro en paralelo y comparan. Dibujan los circuitos con su simbología y elaboran normas de seguridad y ahorro eléctrico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electricidad? ¿Cómo lo aprendí armando circuitos? ¿En qué se diferencia un circuito en serie de uno en paralelo? ¿Cómo uso la electricidad de forma segura y ahorrativa? Valoramos la electricidad y su uso responsable en la vida diaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el uso seguro y el ahorro de la electricidad y trabaja con cuidado y orden en los montajes eléctricos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la carga y la corriente eléctrica, el circuito simple, los conductores y aislantes y los circuitos en serie y paralelo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Arma circuitos simples, en serie y en paralelo, identifica conductores y aislantes y aplica normas de seguridad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Encendemos el circuito',
    'Estudio de la electricidad y el circuito con montajes en serie y paralelo y normas de seguridad y ahorro.',
    'productiva', 6, 'mixto', 'bs_10_30', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La fuerza de los imanes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=3 AND titulo='El magnetismo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Exploramos con imanes qué objetos atraen y cuáles no, y qué pasa al acercar dos imanes por distintos polos (atracción/repulsión). Espolvoreamos limaduras de hierro sobre un papel con un imán debajo para ver el campo magnético. Usamos una brújula y observamos que siempre apunta al norte. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos los IMANES (polos norte y sur, atracción y repulsión) y el CAMPO MAGNÉTICO. Conocemos la BRÚJULA y el MAGNETISMO TERRESTRE. Estudiamos la relación entre ELECTRICIDAD y MAGNETISMO: el ELECTROIMÁN (electromagnetismo básico) y sus aplicaciones tecnológicas (motores, generadores, dispositivos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen un ELECTROIMÁN sencillo (un clavo con alambre enrollado y una pila) y comprueban cómo atrae objetos solo cuando hay corriente. Fabrican también una brújula casera. Investigan una aplicación tecnológica del electromagnetismo y la explican. Presentan sus montajes. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el magnetismo? ¿Cómo lo aprendí construyendo? ¿Cómo se relacionan la electricidad y el magnetismo? ¿Dónde se usa el electromagnetismo en la tecnología? Valoramos la física como base de muchos aparatos que usamos cada día. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad e ingenio al experimentar con el magnetismo y valora la física aplicada a la tecnología.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende los imanes, el campo magnético, la brújula y la relación entre electricidad y magnetismo (electroimán).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye un electroimán y una brújula casera e investiga una aplicación tecnológica del electromagnetismo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fuerza de los imanes',
    'Estudio del magnetismo y el electromagnetismo con la construcción de un electroimán y una brújula casera.',
    'investigativa', 6, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La física que transforma la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=3 AND titulo='La física en la tecnología y la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos una lista de aparatos y tecnologías que usamos cada día y conversamos qué fenómeno físico hay detrás de cada uno (el celular, el foco, el transporte, el refrigerador). Los estudiantes descubren que la física está en todo. Conversan sobre de dónde viene la energía en Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Comprendemos la FÍSICA como base de la TECNOLOGÍA. Conocemos grandes AVANCES y aplicaciones (electricidad, comunicaciones, transporte, medicina). Estudiamos la física y la ENERGÍA en Bolivia (hidroeléctricas, gas, energía solar). Reflexionamos sobre la ciencia y la tecnología al servicio de la comunidad y el ambiente, la INNOVACIÓN, la tecnología apropiada y su uso responsable. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'En grupos, los estudiantes identifican un problema de su comunidad o escuela y diseñan (en plano o maqueta) una solución tecnológica basada en la física estudiada (un sistema de riego, un calentador solar, una alarma con circuito). Aplican los conceptos del trimestre y presentan su proyecto en una "feria de física y tecnología". (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre la física en la tecnología y la vida? ¿Cómo lo aprendí? ¿Cómo puede la física ayudar a mi comunidad? ¿Qué tecnología me gustaría crear o mejorar? Valoramos la física y la tecnología como herramientas para el desarrollo y el cuidado del entorno. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física y la tecnología al servicio de la comunidad y el ambiente y muestra creatividad y compromiso.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la relación entre la física y la tecnología, sus aplicaciones y la energía en Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Diseña una solución tecnológica basada en la física para un problema de su comunidad y la presenta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La física que transforma la vida',
    'La física como base de la tecnología con el diseño de una solución tecnológica para la comunidad en una feria.',
    'productiva', 6, 'mixto', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '1°' AND c.trimestre = 3;

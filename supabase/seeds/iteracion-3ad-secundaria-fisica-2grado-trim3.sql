-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ad — Secundaria · Física · 2° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: la hidrostática (presión, Pascal, Arquímedes), el calor
--   y la calorimetría, las ondas, el sonido y la luz, y la electricidad y
--   los circuitos (Ley de Ohm).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','2°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la hidrostática, el calor y la calorimetría, las ondas, el sonido y la luz y la electricidad y los circuitos, a través de la experimentación y la resolución de problemas, para comprender los fenómenos físicos y su aplicación responsable en la tecnología.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en fluidos, calor, ondas y electricidad. Verbo: Desarrollamos.'),
('Secundaria','Física','2°',3,1,
 'Investigamos la presión en los fluidos, el intercambio de calor, los fenómenos ondulatorios y los circuitos eléctricos, mediante experimentos y montajes sencillos, para relacionar la física con la tecnología, el ahorro de energía y el cuidado del entorno.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','2°',3,
 'La hidrostática: presión y flotación',
 'La presión (P = F/A) y su unidad (pascal). La presión en los sólidos. La presión hidrostática en los líquidos y su dependencia de la profundidad. La presión atmosférica. El principio de Pascal y sus aplicaciones (prensa hidráulica, frenos). El principio de Arquímedes y el empuje: la flotación de los cuerpos. Resolución de problemas y experiencias de presión y flotación del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',3,
 'El calor y la calorimetría',
 'La diferencia entre calor y temperatura y las escalas termométricas (Celsius y Kelvin). El calor como energía en tránsito. El calor específico y la ecuación de la calorimetría (Q = m·c·ΔT). El equilibrio térmico. Los cambios de estado y el calor latente. La dilatación de sólidos, líquidos y gases. Aplicaciones: cocción, conservación de alimentos y aprovechamiento térmico en el contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',3,
 'Ondas, sonido y luz',
 'El movimiento ondulatorio: la onda y sus elementos (cresta, valle, amplitud, longitud de onda, frecuencia, período). Ondas mecánicas y electromagnéticas. La ecuación de la onda (v = λ·f). El sonido como onda mecánica: sus cualidades (intensidad, tono, timbre) y la contaminación acústica. La luz como onda electromagnética: reflexión y refracción (profundización). Aplicaciones del estudio de las ondas.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',3,
 'La electricidad y los circuitos',
 'La carga eléctrica y la corriente eléctrica. Las magnitudes eléctricas: voltaje (V), intensidad de corriente (I) y resistencia (R) con sus unidades. La Ley de Ohm (V = I·R) y su aplicación. Los circuitos en serie y en paralelo y sus características. La potencia eléctrica (P = V·I) y el consumo de energía. El uso seguro y eficiente de la electricidad y el ahorro de energía en el hogar.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La fuerza de los fluidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=3 AND titulo='La hidrostática: presión y flotación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Experimentamos: hundimos la mano a distintas profundidades en un balde, observamos un objeto que flota y otro que se hunde, y perforamos una botella a distintas alturas para ver con qué fuerza sale el agua. Los estudiantes notan que el líquido "empuja" y que la presión cambia con la profundidad. Recuperan la densidad de 1° y descubren la hidrostática. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la PRESIÓN (P = F/A, en PASCAL), la presión en los SÓLIDOS y la presión HIDROSTÁTICA en los líquidos (que aumenta con la profundidad), y la presión ATMOSFÉRICA. Estudiamos el PRINCIPIO DE PASCAL y sus aplicaciones (prensa hidráulica, frenos) y el PRINCIPIO DE ARQUÍMEDES y el EMPUJE que explica la FLOTACIÓN de los cuerpos según su densidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de presión y de empuje y predicen si un cuerpo flotará comparando densidades. Realizan una experiencia (un "ludión" o barquito de plastilina) que demuestre la flotación y el principio de Arquímedes, explican por qué un barco de metal flota y presentan sus conclusiones relacionándolas con embarcaciones y la vida del lago. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la presión y la flotación? ¿Cómo lo aprendí? ¿Por qué un barco de metal flota y un clavo se hunde? ¿Cómo aprovechamos la presión de los fluidos en la tecnología (frenos, prensas)? ¿Dónde veo la hidrostática en mi entorno? Valoramos la física para comprender y aprovechar los fluidos en la vida y la producción. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad experimental y valora la física de los fluidos para comprender y aprovechar fenómenos de la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la presión, la presión hidrostática y atmosférica y los principios de Pascal y de Arquímedes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de presión y empuje, predice la flotación comparando densidades y demuestra el principio de Arquímedes con un experimento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fuerza de los fluidos',
    'Estudio de la hidrostática (presión, Pascal y Arquímedes) con problemas y un experimento de flotación del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El calor y sus transformaciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=3 AND titulo='El calor y la calorimetría';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Mezclamos agua caliente con agua fría y medimos la temperatura final con un termómetro; calentamos la misma cantidad de agua y de aceite y vemos cuál sube más rápido de temperatura. Los estudiantes observan el equilibrio térmico y notan que distintos materiales "guardan" el calor de manera diferente. Recuperan calor y temperatura de 1° y los cuantifican. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Distinguimos CALOR y TEMPERATURA y las escalas CELSIUS y KELVIN. Definimos el CALOR como energía en tránsito, el CALOR ESPECÍFICO y la ECUACIÓN DE LA CALORIMETRÍA (Q = m·c·ΔT) y el EQUILIBRIO TÉRMICO. Estudiamos los CAMBIOS DE ESTADO y el CALOR LATENTE y la DILATACIÓN de sólidos, líquidos y gases. Aplicamos todo a la cocción, la conservación de alimentos y el aprovechamiento térmico. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de calorimetría (calcular el calor para cambiar la temperatura de una masa, o la temperatura de equilibrio de una mezcla). Realizan una experiencia (medir cuánto se enfría el agua en distintos recipientes) y relacionan los resultados con el calor específico y el aislamiento, proponiendo un diseño de conservación de calor o frío que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el calor y la calorimetría? ¿Cómo lo aprendí? ¿Por qué el agua tarda más en calentarse que el aceite? ¿Cómo aprovecho el calor de manera eficiente al cocinar o conservar alimentos? ¿Qué relación hay con el ahorro de energía? Valoramos el conocimiento del calor para mejorar la vida cotidiana y usar la energía de forma responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el conocimiento del calor para mejorar la vida cotidiana y asume el uso responsable y eficiente de la energía térmica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la diferencia entre calor y temperatura, el calor específico, la calorimetría, los cambios de estado y la dilatación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de calorimetría, mide intercambios de calor y propone diseños de conservación térmica del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El calor y sus transformaciones',
    'Estudio cuantitativo del calor y la calorimetría con problemas y una experiencia de conservación térmica del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El mundo de las ondas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=3 AND titulo='Ondas, sonido y luz';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Sacudimos una cuerda y lanzamos una piedra al agua para ver cómo se propagan las perturbaciones; hacemos vibrar una regla y escuchamos sonidos agudos y graves. Los estudiantes observan que algo se transmite sin que la materia viaje y relacionan el sonido con la vibración. Recuperan el sonido y la luz de 1° y descubren un patrón común: las ondas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO ONDULATORIO y los ELEMENTOS de la onda (cresta, valle, AMPLITUD, LONGITUD DE ONDA, FRECUENCIA, período). Distinguimos ondas MECÁNICAS y ELECTROMAGNÉTICAS y establecemos la ECUACIÓN de la onda (v = λ·f). Estudiamos el SONIDO como onda mecánica (intensidad, tono, timbre, contaminación acústica) y la LUZ como onda electromagnética (reflexión y refracción en profundidad). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la ecuación de la onda (relacionar velocidad, frecuencia y longitud de onda) y construyen un instrumento sencillo (un cordófono o una flauta de pan) variando el tono. Investigan una aplicación de las ondas (ecografía, radio, fibra óptica) y elaboran una ficha que presentan, relacionando las ondas con la tecnología. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ondas, el sonido y la luz? ¿Cómo lo aprendí? ¿Qué tienen en común el sonido, la luz y las olas del agua? ¿Cómo se aprovechan las ondas en la tecnología que uso? ¿Por qué debo cuidar mi oído de la contaminación acústica? Valoramos la física de las ondas como base de las comunicaciones y la tecnología moderna. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física de las ondas como base de las comunicaciones y asume el cuidado del oído frente a la contaminación acústica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento ondulatorio, los elementos de la onda, la ecuación v = λ·f y la naturaleza del sonido y la luz.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la ecuación de la onda, construye un instrumento sonoro e investiga aplicaciones tecnológicas de las ondas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de las ondas',
    'Estudio de las ondas, el sonido y la luz con la ecuación de la onda y la construcción de un instrumento sonoro.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Circuitos: la electricidad en acción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=3 AND titulo='La electricidad y los circuitos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Armamos un circuito simple con una pila, cables y un foco, y probamos qué pasa al agregar otro foco en serie o en paralelo. Los estudiantes observan que el brillo cambia y se preguntan por qué. Recuperan el circuito eléctrico de 1° y descubren la necesidad de medir y relacionar el voltaje, la corriente y la resistencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CARGA y la CORRIENTE eléctrica y las magnitudes: VOLTAJE (V), INTENSIDAD (I) y RESISTENCIA (R) con sus unidades. Establecemos la LEY DE OHM (V = I·R) y su aplicación. Comparamos los circuitos en SERIE y en PARALELO y sus características, y definimos la POTENCIA ELÉCTRICA (P = V·I) y el CONSUMO de energía, vinculándolos con el uso seguro y el ahorro de electricidad en el hogar. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la Ley de Ohm y calculan la potencia y el consumo de aparatos del hogar. Montan un circuito en serie y otro en paralelo y comparan su comportamiento. Analizan una factura de luz o el consumo de los electrodomésticos y elaboran un plan de ahorro de energía para su hogar, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electricidad y los circuitos? ¿Cómo lo aprendí? ¿Cómo se relacionan el voltaje, la corriente y la resistencia? ¿Por qué es importante usar la electricidad con seguridad? ¿Cómo puedo ahorrar energía en mi hogar? Valoramos la electricidad como recurso valioso que debemos usar con seguridad, responsabilidad y conciencia ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Asume el uso seguro y responsable de la electricidad y el ahorro de energía en el hogar con conciencia ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las magnitudes eléctricas, la Ley de Ohm, los circuitos en serie y paralelo y la potencia y el consumo eléctrico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la Ley de Ohm, monta circuitos en serie y paralelo y elabora un plan de ahorro de energía para el hogar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Circuitos: la electricidad en acción',
    'Estudio de la electricidad y los circuitos con la Ley de Ohm, el montaje de circuitos y un plan de ahorro de energía del hogar.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '2°' AND c.trimestre = 3;

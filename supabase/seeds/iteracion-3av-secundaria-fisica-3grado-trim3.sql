-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3av — Secundaria · Física · 3° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: la electrostática, la electrodinámica y los circuitos,
--   el electromagnetismo y las ondas electromagnéticas y la tecnología.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','3°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la electrostática, los circuitos eléctricos, el electromagnetismo y las ondas electromagnéticas, a través de la experimentación y el montaje de circuitos, para comprender los fenómenos eléctricos y su aplicación responsable en la tecnología.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en electricidad, electromagnetismo y ondas EM. Verbo: Desarrollamos.'),
('Secundaria','Física','3°',3,1,
 'Investigamos las cargas y los campos eléctricos, los circuitos, la relación entre electricidad y magnetismo y las ondas electromagnéticas, mediante experimentos y montajes, para relacionar la física con la tecnología, las comunicaciones y el uso responsable de la energía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','3°',3,
 'La electrostática',
 'La carga eléctrica: positiva y negativa, conservación y cuantización (noción). La electrización (por frotamiento, contacto e inducción). Los conductores y aislantes. La ley de Coulomb (fuerza entre cargas, F = k·q₁·q₂/r²). El campo eléctrico y las líneas de campo (noción). El potencial eléctrico (noción). Las aplicaciones (el pararrayos, la fotocopiadora) y los riesgos de la electricidad estática.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',3,
 'La electrodinámica y los circuitos',
 'La corriente eléctrica y su sentido. Las magnitudes: voltaje, intensidad y resistencia (repaso) y la Ley de Ohm (V = I·R). La resistividad y los factores de la resistencia. Los circuitos en serie, en paralelo y mixtos: cálculo de la resistencia equivalente, la corriente y el voltaje. La potencia eléctrica (P = V·I) y la energía consumida. El uso seguro y eficiente de la electricidad en el hogar.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','3°',3,
 'El electromagnetismo',
 'La relación entre la electricidad y el magnetismo. El campo magnético creado por una corriente (Oersted) y el electroimán. La fuerza magnética sobre una corriente. El motor eléctrico (transformación de energía eléctrica en mecánica). La inducción electromagnética (Faraday): generación de corriente por un campo magnético variable. El generador y el alternador. El transformador. Las aplicaciones tecnológicas del electromagnetismo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',3,
 'Las ondas electromagnéticas y la tecnología',
 'Las ondas electromagnéticas: la unión de los campos eléctrico y magnético que se propagan sin medio. El espectro electromagnético (ondas de radio, microondas, infrarrojo, luz visible, ultravioleta, rayos X, gamma). La luz como onda electromagnética. Las aplicaciones: las telecomunicaciones (radio, TV, celular, internet), la medicina y la tecnología. El uso responsable de las tecnologías y la física al servicio de la sociedad.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Cargas y campos: la electrostática"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=3 AND titulo='La electrostática';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Frotamos un globo o una regla en el cabello y atraemos papelitos o desviamos un chorro de agua. Sentimos un chispazo al tocar algo tras caminar sobre una alfombra. Los estudiantes experimentan la atracción y repulsión eléctrica. Recuperan la carga eléctrica de 1° y profundizan en la electrostática, la ley de Coulomb y el campo eléctrico. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CARGA ELÉCTRICA (positiva y negativa, conservación) y la ELECTRIZACIÓN (por frotamiento, contacto e INDUCCIÓN), y los CONDUCTORES y AISLANTES. Enunciamos la LEY DE COULOMB (F = k·q₁·q₂/r²) y presentamos el CAMPO ELÉCTRICO y sus líneas y el POTENCIAL eléctrico. Estudiamos aplicaciones (el PARARRAYOS, la fotocopiadora) y los riesgos de la electricidad estática. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la ley de Coulomb (fuerza entre cargas) y realizan experiencias de electrización (un electroscopio casero) interpretando los resultados. Investigan una aplicación de la electrostática (el pararrayos, la pintura electrostática) y la explican con los conceptos estudiados, presentando sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electrostática? ¿Cómo lo aprendí? ¿Por qué los cuerpos se atraen o se repelen al electrizarse? ¿Cómo protege un pararrayos? ¿Qué riesgos tiene la electricidad estática? Valoramos la física para comprender y aprovechar con seguridad los fenómenos eléctricos de la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad experimental y valora la física para comprender y aprovechar con seguridad los fenómenos eléctricos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la carga eléctrica, la electrización, la ley de Coulomb y la noción de campo y potencial eléctrico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la ley de Coulomb, realiza experiencias de electrización y explica una aplicación de la electrostática.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cargas y campos: la electrostática',
    'Estudio de la electrostática y la ley de Coulomb con experiencias de electrización y una aplicación del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El camino de la corriente: los circuitos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=3 AND titulo='La electrodinámica y los circuitos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Armamos circuitos con pila, cables y focos y probamos qué pasa al conectarlos en serie y en paralelo (cómo cambia el brillo, qué ocurre si uno se quema). Los estudiantes observan y registran. Recuperan la electricidad y la Ley de Ohm de 2° y profundizan en el cálculo de circuitos en serie, paralelo y mixtos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CORRIENTE eléctrica y las magnitudes (VOLTAJE, INTENSIDAD, RESISTENCIA) y la LEY DE OHM (V = I·R), la RESISTIVIDAD y los factores de la resistencia. Estudiamos los CIRCUITOS en SERIE, en PARALELO y MIXTOS: el cálculo de la resistencia EQUIVALENTE, la corriente y el voltaje en cada parte, la POTENCIA eléctrica (P = V·I) y la ENERGÍA consumida, y el uso seguro y eficiente en el hogar. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven circuitos en serie, paralelo y mixtos calculando la resistencia equivalente, la corriente y el voltaje, y verifican con un montaje real cuando es posible. Calculan el consumo y el costo de energía de aparatos del hogar a partir de su potencia, y elaboran un plan de ahorro y seguridad eléctrica que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los circuitos eléctricos? ¿Cómo lo aprendí? ¿Qué diferencia hay entre serie y paralelo? ¿Por qué las casas se conectan en paralelo? ¿Cómo uso la electricidad con seguridad y ahorro? Valoramos la electricidad como recurso valioso que debemos usar con seguridad, eficiencia y conciencia ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Asume el uso seguro, eficiente y responsable de la electricidad en el hogar con conciencia ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la Ley de Ohm, los circuitos en serie, paralelo y mixtos y la potencia y la energía eléctrica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve circuitos en serie, paralelo y mixtos, calcula el consumo de energía y elabora un plan de ahorro y seguridad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El camino de la corriente: los circuitos',
    'Estudio de los circuitos en serie, paralelo y mixtos con su cálculo, el montaje y un plan de ahorro y seguridad eléctrica.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Electricidad y magnetismo unidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=3 AND titulo='El electromagnetismo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Acercamos una brújula a un cable con corriente y vemos que la aguja se mueve; movemos un imán dentro de una bobina conectada a un foco y este parpadea. Los estudiantes se asombran al ver que la electricidad y el magnetismo se influyen. Recuperan el magnetismo y el electroimán de 1° y descubren el electromagnetismo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la relación entre ELECTRICIDAD y MAGNETISMO: el CAMPO MAGNÉTICO creado por una corriente (OERSTED) y el ELECTROIMÁN, y la FUERZA magnética sobre una corriente (el MOTOR eléctrico). Estudiamos la INDUCCIÓN ELECTROMAGNÉTICA (FARADAY): la generación de corriente por un campo magnético variable, el GENERADOR, el alternador y el TRANSFORMADOR, con sus aplicaciones tecnológicas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen un electroimán y/o un motor eléctrico sencillo (con pila, cable e imán) y explican su funcionamiento con el electromagnetismo. Investigan cómo se genera la electricidad que llega a sus casas (la inducción en una central) y elaboran un esquema del camino de la energía desde la central hasta el hogar, presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el electromagnetismo? ¿Cómo lo aprendí? ¿Por qué la electricidad y el magnetismo están unidos? ¿Cómo se genera la electricidad que uso? ¿Qué tecnologías dependen del electromagnetismo (motores, generadores)? Valoramos el electromagnetismo como uno de los grandes descubrimientos que transformaron la vida moderna. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el electromagnetismo como descubrimiento que transformó la vida moderna y demuestra interés por la innovación tecnológica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la relación entre electricidad y magnetismo, el motor eléctrico, la inducción electromagnética y el generador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye un electroimán o motor sencillo y explica la generación de electricidad mediante la inducción electromagnética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Electricidad y magnetismo unidos',
    'Estudio del electromagnetismo y la inducción con la construcción de un electroimán o motor y el esquema de la generación eléctrica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ondas que conectan el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=3 AND titulo='Las ondas electromagnéticas y la tecnología';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Pensamos cómo llega la señal al celular, la radio o el control remoto sin cables. Los estudiantes mencionan ondas que no vemos (radio, wifi, infrarrojo) y la luz que sí vemos. Recuperan las ondas, el sonido y la luz de 2° y el electromagnetismo recién visto, y descubren las ondas electromagnéticas que conectan el mundo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las ONDAS ELECTROMAGNÉTICAS (campos eléctrico y magnético que se propagan sin medio) y el ESPECTRO ELECTROMAGNÉTICO (ondas de radio, microondas, infrarrojo, LUZ VISIBLE, ultravioleta, rayos X, gamma). Explicamos la LUZ como onda electromagnética y las APLICACIONES: las TELECOMUNICACIONES (radio, TV, celular, internet), la medicina y la tecnología, junto al uso responsable. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes elaboran un esquema del espectro electromagnético con las aplicaciones de cada tipo de onda (la radio, el microondas, los rayos X). Investigan cómo funciona una tecnología de comunicación (el celular, el wifi) basada en ondas electromagnéticas y reflexionan sobre su uso responsable, presentando un informe o exposición. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ondas electromagnéticas? ¿Cómo lo aprendí? ¿Cómo viajan las señales sin cables? ¿Qué tienen en común la luz, la radio y los rayos X? ¿Cómo uso responsablemente la tecnología? Valoramos la física de las ondas electromagnéticas como base de las comunicaciones y la tecnología que conecta a la humanidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física de las ondas electromagnéticas como base de las comunicaciones y asume un uso responsable de la tecnología.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las ondas electromagnéticas, el espectro electromagnético y la luz como onda y sus aplicaciones tecnológicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Representa el espectro electromagnético con sus aplicaciones e investiga una tecnología de comunicación basada en ondas EM.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ondas que conectan el mundo',
    'Estudio de las ondas electromagnéticas y el espectro con un esquema de aplicaciones y la investigación de una tecnología de comunicación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '3°' AND c.trimestre = 3;

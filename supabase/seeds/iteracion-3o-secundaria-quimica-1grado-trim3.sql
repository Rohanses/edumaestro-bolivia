-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3o — Secundaria · Química · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: la química de la vida, ácidos/bases/sales, la química
--   en la industria y los recursos de Bolivia, y química y medio ambiente.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','1°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la química de la vida, los ácidos, bases y sales, la química en la industria y los recursos de Bolivia y la química ambiental, para comprender la materia y promover su aprovechamiento responsable y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en química de la vida, ácido-base, industria y ambiente. Verbo: Desarrollamos.'),
('Secundaria','Química','1°',3,1,
 'Investigamos las biomoléculas, los ácidos, bases y sales, la química aplicada a la industria y los recursos de Bolivia y los problemas ambientales, mediante experimentos, para relacionar la química con la salud, la producción y el cuidado del medio ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','1°',3,
 'La química de la vida',
 'La química orgánica y el carbono como base de la vida. Las biomoléculas: carbohidratos, lípidos, proteínas y vitaminas, y su presencia en los alimentos. La función de los nutrientes en el organismo. La alimentación saludable desde la química. Aplicaciones cotidianas. Los alimentos de Bolivia y su valor nutritivo (quinua, papa, amaranto).',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','1°',3,
 'Ácidos, bases y sales',
 'Los ácidos y las bases: características y ejemplos cotidianos (limón, vinagre, jabón, bicarbonato). La escala de pH y los indicadores (naturales: col morada, papel indicador). La reacción de neutralización (ácido + base → sal + agua). Las sales y su importancia. Aplicaciones en la vida diaria, la salud (acidez estomacal) y el ambiente (lluvia ácida, suelos).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',3,
 'La química en la industria y los recursos de Bolivia',
 'La química aplicada a la industria y la producción. Los procesos químicos en la elaboración de alimentos, materiales y productos. Los recursos naturales de Bolivia y su procesamiento: la minería (estaño, plata, zinc), los hidrocarburos (gas natural) y el litio (baterías) y la industrialización. La química al servicio del desarrollo productivo con responsabilidad social y ambiental.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','1°',3,
 'Química y medio ambiente',
 'La contaminación química del agua, el aire y el suelo. Los residuos y su clasificación (orgánicos, inorgánicos, peligrosos). El manejo responsable de las sustancias químicas. La química verde y las alternativas sostenibles. El reciclaje y la reducción de residuos. La química al servicio del cuidado de la Madre Tierra y el Vivir Bien.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La química de los alimentos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=3 AND titulo='La química de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos etiquetas nutricionales de alimentos e identificamos carbohidratos, proteínas y grasas. Hacemos pruebas sencillas (la mancha de grasa en papel, el yodo con un alimento con almidón). Los estudiantes conversan sobre qué contienen los alimentos que comen y por qué el carbono es la base de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos la QUÍMICA ORGÁNICA y el CARBONO como base de la vida. Conocemos las BIOMOLÉCULAS (carbohidratos, lípidos, proteínas y vitaminas) y su presencia en los alimentos y función en el organismo. Comprendemos la alimentación saludable desde la química y valoramos los alimentos de Bolivia y su valor nutritivo (quinua, papa, amaranto). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan pruebas de identificación de nutrientes en alimentos (almidón con yodo, grasa en papel) y registran los resultados. Elaboran una tabla de los nutrientes de alimentos bolivianos y diseñan un menú equilibrado explicando su aporte químico-nutricional. Presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química de la vida y los alimentos? ¿Cómo lo aprendí? ¿Por qué el carbono es la base de la vida? ¿Cómo me ayuda la química a alimentarme mejor? Valoramos los alimentos de Bolivia y la química para una vida saludable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la alimentación saludable desde la química y aprecia los alimentos nutritivos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el carbono como base de la vida, las biomoléculas y su presencia y función en los alimentos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza pruebas de identificación de nutrientes y elabora una tabla nutricional y un menú equilibrado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de los alimentos',
    'Estudio de las biomoléculas y la química de la vida con pruebas de nutrientes y un menú equilibrado con alimentos bolivianos.',
    'investigativa', 6, 'mixto', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Ácidos y bases en mi entorno"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=3 AND titulo='Ácidos, bases y sales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Probamos (con seguridad) sustancias cotidianas: limón y vinagre (ácidos), jabón y bicarbonato (bases). Preparamos un indicador natural con col morada y observamos cómo cambia de color con cada sustancia. Los estudiantes plantean cómo distinguir un ácido de una base. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos los ÁCIDOS y las BASES, sus características y ejemplos cotidianos. Conocemos la escala de PH y los INDICADORES (naturales y papel indicador). Estudiamos la reacción de NEUTRALIZACIÓN (ácido + base → sal + agua) y las SALES. Vemos aplicaciones en la vida diaria, la SALUD (acidez estomacal) y el AMBIENTE (lluvia ácida, pH de los suelos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes clasifican varias sustancias del hogar como ácidas, neutras o básicas usando el indicador de col morada y elaboran una escala de pH casera. Realizan una neutralización sencilla (bicarbonato + vinagre o limón) y la explican. Investigan una aplicación (antiácidos, encalado de suelos) y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ácidos, bases y sales? ¿Cómo lo aprendí experimentando? ¿Para qué sirve conocer el pH? ¿Dónde veo ácidos y bases en mi casa, mi salud y el ambiente? Valoramos la química para entender y cuidar nuestra salud y entorno. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y seguridad en los experimentos y valora la química para comprender la salud y el ambiente.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los ácidos, las bases, la escala de pH, los indicadores y la reacción de neutralización.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica sustancias por su pH con un indicador natural, realiza una neutralización e investiga una aplicación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ácidos y bases en mi entorno',
    'Estudio de ácidos, bases y sales con un indicador natural de pH y una reacción de neutralización casera.',
    'investigativa', 6, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La química que produce Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=3 AND titulo='La química en la industria y los recursos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Analizamos productos de uso diario y de dónde vienen (el gas de cocina, las baterías, los metales, los alimentos procesados). Los estudiantes conversan sobre los recursos que Bolivia extrae y produce. Mostramos imágenes del Salar de Uyuni y la minería, y planteamos el rol de la química en transformar los recursos en productos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos la QUÍMICA aplicada a la INDUSTRIA y la producción y los PROCESOS químicos en la elaboración de alimentos, materiales y productos. Conocemos los RECURSOS NATURALES de Bolivia y su procesamiento: la MINERÍA (estaño, plata, zinc), los HIDROCARBUROS (gas natural) y el LITIO (baterías) y la INDUSTRIALIZACIÓN. Reflexionamos sobre la química al servicio del desarrollo con responsabilidad social y ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes investigan un recurso estratégico de Bolivia (litio, gas, un mineral) y elaboran un informe: qué es, cómo se procesa, para qué sirve, su valor económico y los retos de su industrialización responsable. Presentan un debate sobre cómo aprovechar los recursos cuidando el ambiente y las comunidades. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química en la industria y los recursos de Bolivia? ¿Cómo lo aprendí? ¿Por qué es importante industrializar nuestros recursos? ¿Cómo hacerlo cuidando el ambiente y las comunidades? Valoramos la riqueza del país y la química al servicio de un desarrollo responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora los recursos de Bolivia y reflexiona críticamente sobre su industrialización responsable con el ambiente y las comunidades.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química aplicada a la industria y el procesamiento de los recursos naturales de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un recurso estratégico de Bolivia, su procesamiento e industrialización y participa en un debate argumentado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química que produce Bolivia',
    'Estudio de la química industrial y los recursos de Bolivia con investigación del litio/minerales y un debate sobre su industrialización.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Química verde para la Madre Tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=3 AND titulo='Química y medio ambiente';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Analizamos casos de contaminación química en Bolivia (ríos contaminados por la minería, basura, humo). Los estudiantes clasifican los residuos que generan en un día y conversan sobre su impacto. Plantean cómo la química puede causar problemas pero también ofrecer soluciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos la CONTAMINACIÓN QUÍMICA del agua, el aire y el suelo y los RESIDUOS y su clasificación (orgánicos, inorgánicos, peligrosos). Aprendemos el manejo RESPONSABLE de las sustancias químicas, la QUÍMICA VERDE y las alternativas sostenibles, el RECICLAJE y la reducción de residuos, y la química al servicio del cuidado de la Madre Tierra y el VIVIR BIEN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes diseñan un proyecto de química verde para su escuela o comunidad (elaborar productos de limpieza ecológicos, compostaje, gestión de residuos, reciclaje) con sus pasos y beneficios. Si es posible, elaboran un producto sencillo (jabón o limpiador casero). Presentan su proyecto y asumen compromisos ambientales. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre la química y el medio ambiente? ¿Cómo lo aprendí? ¿Cómo puede la química ayudar a cuidar la Madre Tierra? ¿Qué compromiso asumo? Valoramos la química responsable y nuestro papel en el cuidado del ambiente y el Vivir Bien. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el uso responsable de las sustancias químicas y el compromiso con el cuidado de la Madre Tierra y el Vivir Bien.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la contaminación química, la clasificación de residuos, la química verde y las alternativas sostenibles.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Diseña un proyecto de química verde para su escuela o comunidad y, si es posible, elabora un producto ecológico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química verde para la Madre Tierra',
    'Estudio de la química ambiental con un proyecto de química verde y la elaboración de un producto ecológico para la comunidad.',
    'productiva', 6, 'mixto', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '1°' AND c.trimestre = 3;

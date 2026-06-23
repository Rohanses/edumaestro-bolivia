-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dk — Secundaria · Cosmovisiones, Filosofía y Psicología · 3° · T1
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',1,1,
 'Desarrollamos el proyecto de vida y el pensamiento filosófico mediante la elaboración de metas personales, la introducción al conocimiento filosófico y la valoración de la familia desde las cosmovisiones, para orientar el desarrollo personal con sentido crítico.',
 1, ARRAY['Educación en valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',1,1,
 'Elaboramos nuestro proyecto de vida a partir del autoconocimiento, la motivación y el liderazgo, e iniciamos el pensamiento filosófico valorando la familia desde las cosmovisiones de los pueblos.',
 2, ARRAY['Educación en valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',1,
 'Proyecto de vida: importancia y elaboración paso a paso',
 'El proyecto de vida como base del desarrollo personal: su importancia y la reflexión sobre el propio proyecto. Elaboración paso a paso a partir de talentos, potencialidades, habilidades y vocación.',
 1, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',1,
 'Metas, motivación y liderazgo transformador',
 'Metas y aspiraciones del ser humano. La motivación. Factores que potencian y obstaculizan el proyecto de vida. Importancia del proyecto de vida para el desarrollo personal, social y productivo. Liderazgo transformador de la realidad.',
 2, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',1,
 'Introducción al conocimiento filosófico',
 'La curiosidad y el asombro como punto de partida de la filosofía. Diversas formas de comprensión de la realidad: el conocimiento común, la explicación del sentido y la comprensión racional. Símbolos e iconografía y los métodos de la filosofía.',
 3, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',1,
 'El valor de la familia desde las cosmovisiones',
 'El valor de las familias desde las cosmovisiones de los pueblos: encontrar en la familia un refugio seguro y un espacio de formación de valores.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "Construyo mi proyecto de vida" ──────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='3°' AND trimestre=1 AND titulo='Proyecto de vida: importancia y elaboración paso a paso';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes identifican sus talentos, habilidades y vocaciones a través de ejercicios de autoexploración y conversan sobre qué quieren para su futuro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos el PROYECTO de VIDA como base del DESARROLLO PERSONAL, su importancia y su ELABORACIÓN PASO A PASO desde los talentos, potencialidades, habilidades y vocación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante elabora la primera versión estructurada de su proyecto de vida (quién soy, qué quiero, mis talentos, mis pasos). (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Tengo claro hacia dónde voy? Valoramos el proyecto de vida como guía del desarrollo personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume su proyecto de vida con responsabilidad y sentido de futuro.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la importancia y los pasos para elaborar un proyecto de vida.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora una versión estructurada de su proyecto de vida desde sus talentos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Construyo mi proyecto de vida','El proyecto de vida y su elaboración paso a paso desde talentos y vocación.','integrada',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Metas, motivación y liderazgo" ──────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='3°' AND trimestre=1 AND titulo='Metas, motivación y liderazgo transformador';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes plantean una meta personal y analizan qué los motiva y qué obstáculos podrían encontrar, proponiendo cómo superarlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos las METAS y ASPIRACIONES, la MOTIVACIÓN, los FACTORES que potencian y obstaculizan el proyecto de vida y el LIDERAZGO TRANSFORMADOR de la realidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante define metas a corto, mediano y largo plazo con sus motivaciones y un plan para superar obstáculos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué me motiva y cómo lidero mi vida? Valoramos la motivación y el liderazgo para transformar la realidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el liderazgo de su proyecto de vida con motivación y perseverancia.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las metas, la motivación, los factores del proyecto de vida y el liderazgo transformador.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Define metas a corto, mediano y largo plazo con un plan para superar obstáculos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Metas, motivación y liderazgo','Las metas, la motivación y el liderazgo transformador con un plan de metas.','integrada',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "El asombro: nace la filosofía" ──────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='3°' AND trimestre=1 AND titulo='Introducción al conocimiento filosófico';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes formulan preguntas que les generan asombro (¿por qué existe algo en lugar de nada?, ¿qué es la justicia?) y descubren que filosofar es preguntar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la CURIOSIDAD y el ASOMBRO como punto de partida de la FILOSOFÍA, las formas de COMPRENSIÓN de la REALIDAD (común, del sentido, racional) y los MÉTODOS de la filosofía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes formulan preguntas filosóficas y las clasifican según la forma de comprensión de la realidad, y las presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué preguntas me hacen pensar? Valoramos la filosofía como búsqueda del sentido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la curiosidad y el asombro como motor del pensamiento filosófico.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el origen de la filosofía, las formas de comprensión de la realidad y sus métodos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Formula y clasifica preguntas filosóficas según la forma de comprensión de la realidad.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'El asombro: nace la filosofía','La introducción al conocimiento filosófico y los métodos de la filosofía con preguntas filosóficas.','investigativa',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "La familia desde las cosmovisiones" ─────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='3°' AND trimestre=1 AND titulo='El valor de la familia desde las cosmovisiones';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes conversan sobre el papel de la familia en su vida y cómo, desde las cosmovisiones de los pueblos, la familia es un espacio de cuidado y formación de valores. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos el VALOR de las FAMILIAS desde las COSMOVISIONES de los PUEBLOS: la familia como refugio seguro y espacio de formación de valores y de transmisión de saberes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante elabora un trabajo (relato, árbol, collage) sobre los valores y saberes que su familia le transmite, y lo comparte en lo que desee. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué me da y qué le doy a mi familia? Valoramos la familia como refugio y fuente de valores desde las cosmovisiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la familia como refugio y espacio de formación de valores desde las cosmovisiones.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el valor de la familia desde las cosmovisiones de los pueblos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un trabajo sobre los valores y saberes que su familia le transmite.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La familia desde las cosmovisiones','El valor de la familia desde las cosmovisiones de los pueblos con un trabajo personal.','cultural',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='3°' AND c.trimestre=1;

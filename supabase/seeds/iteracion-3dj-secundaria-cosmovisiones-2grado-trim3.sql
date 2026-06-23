-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dj — Secundaria · Cosmovisiones, Filosofía y Psicología · 2° · T3
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',3,1,
 'Desarrollamos la comprensión de los procesos sicológicos mediante el estudio de la neurosicología del comportamiento, las funciones psíquicas básicas y superiores y el autoconocimiento, para cuidar la salud mental y aproximarnos a un proyecto de vida.',
 1, ARRAY['Educación para la salud y la vida','Educación científica y tecnológica'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',3,1,
 'Comprendemos los procesos neurosicológicos del comportamiento, las funciones psíquicas básicas y superiores y el autoconocimiento como base para el cuidado de la salud mental y el proyecto de vida.',
 2, ARRAY['Educación para la salud y la vida','Educación científica y tecnológica'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',3,
 'Procesos neurosicológicos del comportamiento humano',
 'El sistema nervioso central y periférico en relación con los procesos síquicos. Los hemisferios del cerebro, sus funciones y su influencia en el comportamiento. Neurociencia de la afectividad. Neurotransmisores y su efecto. Importancia y cuidado del sistema nervioso (hábitos saludables: alimentación, higiene, estilo de vida).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',3,
 'Funciones psíquicas básicas',
 'Importancia del estudio de los procesos síquicos. Las funciones psíquicas básicas y sus cuidados: la sensopercepción, la atención y la memoria.',
 2, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',3,
 'Funciones psíquicas superiores',
 'Las funciones psíquicas superiores y sus cuidados: el lenguaje y las funciones ejecutivas, la emocionalidad, la afectividad y el comportamiento.',
 3, 6, 'Educación para la salud y la vida', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','2°',3,
 'Autoconocimiento y proyecto de vida',
 'Autoconocimiento para la aproximación al proyecto de vida: autoconcepto, autoimagen, autoestima y autoevaluación. El proyecto de vida como búsqueda de la realización integral y el desarrollo de talentos.',
 4, 6, 'Educación en valores sociocomunitarios', '');

-- ── SEQ 1 · C1 "El cerebro y la conducta" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=3 AND titulo='Procesos neurosicológicos del comportamiento humano';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes realizan pruebas sencillas (reacción, memoria, lateralidad) y conversan sobre cómo el cerebro y el sistema nervioso participan en lo que sentimos y hacemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos el SISTEMA NERVIOSO central y periférico, los HEMISFERIOS y sus funciones, la NEUROCIENCIA de la AFECTIVIDAD, los NEUROTRANSMISORES y el cuidado del sistema nervioso con hábitos saludables. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un esquema del sistema nervioso y los hábitos que lo cuidan, y lo exponen. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cuido mi cerebro y mi salud mental? Valoramos los hábitos saludables para el sistema nervioso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume hábitos saludables para el cuidado del sistema nervioso y la salud mental.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el sistema nervioso, los hemisferios, la neurociencia de la afectividad y los neurotransmisores.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un esquema del sistema nervioso y los hábitos que lo cuidan.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'El cerebro y la conducta','La neurosicología del comportamiento y el cuidado del sistema nervioso con un esquema.','investigativa',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Sentir, atender y recordar" ─────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=3 AND titulo='Funciones psíquicas básicas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes realizan ejercicios de percepción, atención y memoria (ilusiones ópticas, juegos de concentración y memorización) y observan cómo funcionan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la importancia de los PROCESOS SÍQUICOS y las FUNCIONES PSÍQUICAS BÁSICAS y sus cuidados: la SENSOPERCEPCIÓN, la ATENCIÓN y la MEMORIA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante elabora estrategias propias para mejorar su atención y memoria en el estudio y las pone en práctica. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cómo aprovecho mi percepción, atención y memoria? Valoramos el cuidado de las funciones psíquicas básicas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora y cuida sus funciones psíquicas básicas para aprender mejor.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las funciones psíquicas básicas (sensopercepción, atención, memoria) y sus cuidados.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora y aplica estrategias para mejorar la atención y la memoria.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Sentir, atender y recordar','Las funciones psíquicas básicas (sensopercepción, atención, memoria) con estrategias de estudio.','investigativa',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Lenguaje, emoción y funciones superiores" ───────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=3 AND titulo='Funciones psíquicas superiores';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes resuelven retos que exigen planificar, decidir y autorregularse, y reconocen el papel del lenguaje y las emociones en el pensamiento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos las FUNCIONES PSÍQUICAS SUPERIORES y sus cuidados: el LENGUAJE y las FUNCIONES EJECUTIVAS, la EMOCIONALIDAD, la AFECTIVIDAD y el COMPORTAMIENTO. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes crean un mapa de las funciones psíquicas superiores con ejemplos de la vida escolar y cotidiana. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cómo planifico, decido y me autorregulo? Valoramos las funciones superiores que nos hacen humanos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora y cuida sus funciones psíquicas superiores y la autorregulación.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las funciones psíquicas superiores: lenguaje, funciones ejecutivas, emocionalidad y afectividad.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Crea un mapa de las funciones psíquicas superiores con ejemplos cotidianos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Lenguaje, emoción y funciones superiores','Las funciones psíquicas superiores (lenguaje, funciones ejecutivas, emocionalidad) con un mapa.','investigativa',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Quién soy y mi proyecto de vida" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='2°' AND trimestre=3 AND titulo='Autoconocimiento y proyecto de vida';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes hacen ejercicios de autoconocimiento (cómo me veo, qué valoro, qué quiero) y reúnen ideas para imaginar su futuro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos el AUTOCONOCIMIENTO (AUTOCONCEPTO, AUTOIMAGEN, AUTOESTIMA, AUTOEVALUACIÓN) y el PROYECTO de VIDA como búsqueda de la realización integral y el desarrollo de talentos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante elabora un primer boceto de su proyecto de vida (talentos, metas, valores, primeros pasos) y lo comparte en lo que desee. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Quién soy y hacia dónde quiero ir? Valoramos el autoconocimiento como base del proyecto de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el autoconocimiento y la construcción de su proyecto de vida con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el autoconcepto, la autoestima y el proyecto de vida como realización integral.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un primer boceto de su proyecto de vida con talentos, metas y valores.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Quién soy y mi proyecto de vida','El autoconocimiento y el proyecto de vida con un primer boceto personal.','integrada',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='2°' AND c.trimestre=3;

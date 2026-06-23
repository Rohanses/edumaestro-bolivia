-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2at — Primaria · Técnica Tecnológica · 4° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Técnica Tecnológica','4°',1,1,'Desarrollamos el pensamiento tecnológico-productivo mediante la cosecha de agua y el riego, la elaboración y deshidratación de alimentos y los fundamentos de la robótica, para aplicar tecnologías del contexto y comprender la robótica.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','4°',1,1,'Conocemos las tecnologías de cosecha de agua y riego, los procesos de elaboración y deshidratación de alimentos y los fundamentos de la robótica.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','4°',2,1,'Desarrollamos habilidades técnicas y digitales mediante los componentes electrónicos y el plano del robot móvil, la construcción de un robot móvil y la hoja de cálculo Excel, para construir y procesar datos con la tecnología.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','4°',2,1,'Reconocemos los componentes electrónicos, diseñamos y construimos un robot móvil con fuentes de energía y usamos las funciones básicas de Excel.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','4°',3,1,'Desarrollamos competencias digitales mediante el uso responsable de las redes sociales, las plataformas de comunicación y las plataformas de gestión de aula, para comunicarnos y aprender con responsabilidad.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','4°',3,1,'Empleamos de forma adecuada y responsable las redes sociales, las plataformas de comunicación y las plataformas de gestión de aula.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Técnica Tecnológica','4°',1,'Cosecha de agua y sistemas de riego','Tecnologías y/o mecanismos para la cosecha de agua según contexto. Sistemas de riego según contexto: inundación, aspersión, goteo y otros.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','4°',1,'Elaboración y deshidratación de alimentos','Proceso de elaboración de alimentos nutritivos según contexto. Procesos de deshidratación de alimentos según contexto.',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','4°',1,'Fundamentos de la robótica','Fundamentos de la robótica: tipos, funciones y características.',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','4°',2,'Componentes electrónicos y plano del robot móvil','Componentes electrónicos para la construcción de mecanismos (pequeños motores o transformadores). Diseño físico y/o digital (Paint) del plano de construcción de un robot móvil.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','4°',2,'Construyo un robot móvil con energía','Juguete robot móvil y el empleo de fuentes de energía (pilas y/o baterías).',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','4°',2,'Hoja de cálculo Excel','Hoja de cálculo Excel: funciones básicas (combinación y operaciones básicas con celdas, tablas y gráfico de barras y otros).',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','4°',3,'Uso responsable de redes sociales','Redes sociales: WhatsApp, Telegram, Facebook, Instagram y TikTok (empleo adecuado y responsable de las aplicaciones).',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','4°',3,'Plataformas de comunicación','Plataformas de comunicación: Zoom, Google Meet y otros (aplicación).',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','4°',3,'Plataformas de gestión de aula','Plataformas de gestión de aula: Classroom, Moodle y otros (función y uso adecuado).',3,3,'Educación tecnológica y productiva','');

-- ── T1 SEQ 1 · "Cosecho agua y riego" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=1 AND titulo='Cosecha de agua y sistemas de riego';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Observamos cómo se capta y aprovecha el agua en nuestro contexto y comparamos sistemas de riego (inundación, aspersión, goteo) con un modelo sencillo. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos las TECNOLOGÍAS para la COSECHA de AGUA y los SISTEMAS de RIEGO según el contexto (inundación, aspersión, goteo). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes construyen una maqueta o modelo de un sistema de cosecha de agua o riego y explican cómo funciona. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo cuidamos y aprovechamos el agua? Valoramos las tecnologías para el uso eficiente del agua. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora el uso eficiente y el cuidado del agua en su contexto.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las tecnologías de cosecha de agua y los sistemas de riego (inundación, aspersión, goteo).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Construye un modelo de un sistema de cosecha de agua o de riego.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Cosecho agua y riego','Las tecnologías de cosecha de agua y los sistemas de riego con un modelo.','productiva',4,'naturales','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "Elaboro y deshidrato alimentos" ─────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=1 AND titulo='Elaboración y deshidratación de alimentos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conocemos cómo se elaboran alimentos nutritivos del contexto y observamos o realizamos una deshidratación sencilla (frutas, chuño, charque). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el PROCESO de ELABORACIÓN de ALIMENTOS NUTRITIVOS y los PROCESOS de DESHIDRATACIÓN de alimentos según el contexto. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes describen y/o realizan el proceso de deshidratación de un alimento de su región y registran sus pasos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo conservamos los alimentos? Valoramos las técnicas de elaboración y conservación de alimentos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora las técnicas de elaboración y conservación de alimentos del contexto.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce los procesos de elaboración y deshidratación de alimentos según el contexto.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Describe o realiza el proceso de deshidratación de un alimento de su región.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Elaboro y deshidrato alimentos','La elaboración y deshidratación de alimentos del contexto con un registro del proceso.','productiva',4,'naturales','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Fundamentos de la robótica" ─────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=1 AND titulo='Fundamentos de la robótica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Exploramos ejemplos de robots (de juguete, industriales, domésticos) y conversamos sobre qué hacen y cómo se mueven. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos los FUNDAMENTOS de la ROBÓTICA: los TIPOS, las FUNCIONES y las CARACTERÍSTICAS de los robots. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes elaboran un cuadro o mapa de tipos de robots con sus funciones y características, y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Para qué sirven los robots? Valoramos la robótica como tecnología al servicio de las personas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora la robótica como tecnología al servicio de las personas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce los fundamentos de la robótica: tipos, funciones y características.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora un cuadro de tipos de robots con sus funciones y características.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Fundamentos de la robótica','Los fundamentos de la robótica (tipos, funciones y características) con un cuadro.','investigativa',4,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Componentes y plano del robot móvil" ────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=2 AND titulo='Componentes electrónicos y plano del robot móvil';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Identificamos componentes electrónicos (pequeños motores, transformadores) y dibujamos el plano de un robot móvil a mano o en Paint. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos los COMPONENTES ELECTRÓNICOS para la construcción de mecanismos (motores, transformadores) y el DISEÑO del PLANO de un ROBOT MÓVIL. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante elabora el plano físico y/o digital (Paint) de su robot móvil indicando los componentes. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Mi plano permite construir el robot? Valoramos el diseño técnico previo a la construcción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora el diseño técnico y la planificación previa a la construcción.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce los componentes electrónicos y el diseño del plano de un robot móvil.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora el plano (físico y/o en Paint) de un robot móvil con sus componentes.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Componentes y plano del robot móvil','Los componentes electrónicos y el diseño del plano de un robot móvil.','investigativa',4,'tecnologicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Construyo un robot móvil" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=2 AND titulo='Construyo un robot móvil con energía';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','A partir del plano, armamos un juguete robot móvil y lo conectamos a una fuente de energía (pilas y/o baterías) para que se mueva. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos a construir un JUGUETE ROBOT MÓVIL y el EMPLEO de FUENTES de ENERGÍA (pilas y/o baterías) con seguridad. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes construyen y prueban un robot móvil alimentado con pilas/baterías y lo presentan funcionando. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿El robot se movió? ¿Usamos la energía con seguridad? Valoramos la construcción y el uso responsable de la energía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Trabaja con seguridad y cooperación en la construcción del robot móvil.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la construcción de un robot móvil y el empleo de fuentes de energía.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Construye y pone en funcionamiento un robot móvil con pilas o baterías.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Construyo un robot móvil','La construcción de un robot móvil y el empleo de fuentes de energía.','productiva',4,'mixto','bs_10_30',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "La hoja de cálculo Excel" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=2 AND titulo='Hoja de cálculo Excel';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','En Excel escribimos datos en celdas, hacemos operaciones básicas (sumar) y creamos una tabla y un gráfico de barras. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos las FUNCIONES BÁSICAS de la HOJA de CÁLCULO EXCEL: combinación y operaciones con celdas, tablas y gráficos de barras. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante organiza datos (por ejemplo, una encuesta del curso) en una tabla de Excel y genera un gráfico de barras. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Para qué sirve organizar datos en Excel? Valoramos la hoja de cálculo para procesar y mostrar información. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora la hoja de cálculo para organizar y mostrar información.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las funciones básicas de Excel (celdas, operaciones, tablas, gráficos).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Organiza datos en una tabla de Excel y genera un gráfico de barras.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La hoja de cálculo Excel','Las funciones básicas de Excel (celdas, operaciones, tablas y gráficos) con datos reales.','investigativa',4,'tecnologicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Uso responsable de redes sociales" ──────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=3 AND titulo='Uso responsable de redes sociales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conversamos sobre las redes sociales que conocemos (WhatsApp, Facebook, TikTok) y los cuidados al usarlas (privacidad, respeto, no a desconocidos). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el EMPLEO ADECUADO y RESPONSABLE de las REDES SOCIALES (WhatsApp, Telegram, Facebook, Instagram, TikTok) y sus riesgos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes crean una campaña de uso responsable de redes sociales (afiches, normas) para la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Uso las redes con responsabilidad y cuidado? Valoramos el uso seguro y respetuoso de las redes sociales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Usa las redes sociales de forma responsable, segura y respetuosa.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el empleo adecuado y responsable de las redes sociales y sus riesgos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Crea una campaña de uso responsable de las redes sociales.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Uso responsable de redes sociales','El empleo adecuado y responsable de las redes sociales con una campaña escolar.','integrada',4,'tecnologicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Plataformas de comunicación" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=3 AND titulo='Plataformas de comunicación';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Aplicamos las plataformas de comunicación (Zoom, Meet) en una reunión real del curso: compartir pantalla, chat, levantar la mano. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la APLICACIÓN de las PLATAFORMAS de COMUNICACIÓN (Zoom, Google Meet y otros) en actividades de aprendizaje. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes preparan y conducen una pequeña exposición usando una plataforma de comunicación. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Aproveché la plataforma para aprender? Valoramos las plataformas para el aprendizaje a distancia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Aprovecha las plataformas de comunicación para aprender de forma responsable.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la aplicación de las plataformas de comunicación en el aprendizaje.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Prepara y conduce una exposición usando una plataforma de comunicación.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Plataformas de comunicación','La aplicación de las plataformas de comunicación (Zoom, Meet) en el aprendizaje.','investigativa',4,'tecnologicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Mi aula virtual: Classroom y Moodle" ────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='4°' AND trimestre=3 AND titulo='Plataformas de gestión de aula';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Con apoyo del maestro, entramos a una plataforma de aula (Classroom, Moodle), vemos las tareas y entregamos un trabajo. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la FUNCIÓN y el USO ADECUADO de las PLATAFORMAS de GESTIÓN de AULA (Classroom, Moodle y otros). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante realiza y entrega una tarea en la plataforma de aula y verifica que quedó subida. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Me organizo mejor con la plataforma de aula? Valoramos las plataformas de gestión para organizar el aprendizaje. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Se organiza y cumple sus tareas con responsabilidad usando la plataforma de aula.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la función y el uso adecuado de las plataformas de gestión de aula (Classroom, Moodle).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Realiza y entrega una tarea en una plataforma de gestión de aula.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Mi aula virtual: Classroom y Moodle','La función y uso adecuado de las plataformas de gestión de aula (Classroom, Moodle).','investigativa',4,'tecnologicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Técnica Tecnológica 4°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Técnica Tecnológica' AND c.grado='4°';

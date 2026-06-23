-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2au — Primaria · Técnica Tecnológica · 5° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Técnica Tecnológica','5°',1,1,'Desarrollamos el pensamiento tecnológico-productivo mediante las técnicas de cosecha de agua y riego, la conservación de alimentos y los fundamentos de la robótica, para emplear las tecnologías de los pueblos y comprender la robótica.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','5°',1,1,'Empleamos las técnicas de cosecha de agua y riego de los pueblos, identificamos la conservación de alimentos y reconocemos los fundamentos de la robótica.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','5°',2,1,'Desarrollamos la creatividad técnica mediante los componentes electrónicos, la construcción de un robot móvil acorde a una necesidad y la hoja de cálculo Excel, para diseñar soluciones con la tecnología.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','5°',2,1,'Reconocemos los componentes electrónicos, construimos con creatividad un robot móvil acorde a una necesidad y usamos las funciones de Excel.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','5°',3,1,'Desarrollamos competencias digitales mediante las aplicaciones de Google Drive y Jamboard, la creación de blogs y la programación por bloques, para crear y compartir contenidos digitales.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','5°',3,1,'Usamos las aplicaciones de Google Drive y Jamboard, creamos blogs y nos iniciamos en la programación por bloques.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Técnica Tecnológica','5°',1,'Técnicas de cosecha de agua y riego','Tecnologías y/o mecanismos para la cosecha de agua según contexto. Sistemas de riego según contexto: inundación, aspersión, goteo y otros.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','5°',1,'Conservación y transformación de alimentos','Proceso de elaboración de alimentos nutritivos según contexto. Procesos de deshidratación y conservación de alimentos según contexto.',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','5°',1,'Fundamentos de la robótica','Fundamentos de la robótica: tipos, funciones y características.',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','5°',2,'Componentes electrónicos y diseño del robot móvil','Componentes electrónicos para la construcción de mecanismos (pequeños motores o transformadores). Diseño físico y/o digital (Paint) del plano de construcción de un robot móvil.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','5°',2,'Robot móvil acorde a una necesidad','Construcción creativa de un juguete robot móvil acorde a una necesidad, con estrategias de planificación y ejecución, y el uso de fuentes de energía (pilas y/o baterías).',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','5°',2,'Hoja de cálculo Excel','Hoja de cálculo Excel: funciones básicas (combinación y operaciones básicas con celdas, tablas y gráfico de barras y otros).',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','5°',3,'Google Drive y Jamboard','Aplicaciones de Google Drive y Jamboard.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','5°',3,'Documentos en la nube y blogs','Aplicaciones de Google Drive: documentos, hojas de cálculo y presentaciones desde la computadora y/o dispositivos móviles. Creación de blogs personalizados.',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','5°',3,'Programación por bloques','Programación por bloques: Scratch Jr, TinkerCad, S4A, Mbloc y/o otros.',3,3,'Educación tecnológica y productiva','');

-- ── T1 SEQ 1 · "Técnicas de agua y riego de mis pueblos" ───────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=1 AND titulo='Técnicas de cosecha de agua y riego';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Investigamos cómo nuestros pueblos cosechan agua y riegan (atajados, acequias, goteo) y comparamos su eficiencia. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos a EMPLEAR las TECNOLOGÍAS de COSECHA de AGUA y los SISTEMAS de RIEGO (inundación, aspersión, goteo) según el contexto. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes diseñan o construyen un sistema de riego eficiente para un pequeño cultivo y explican su funcionamiento. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Qué sistema aprovecha mejor el agua? Valoramos las tecnologías de los pueblos para el uso eficiente del agua. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora y emplea las tecnologías de los pueblos para el uso eficiente del agua.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las tecnologías de cosecha de agua y los sistemas de riego según el contexto.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Diseña o construye un sistema de riego eficiente para un cultivo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Técnicas de agua y riego de mis pueblos','Las tecnologías de cosecha de agua y los sistemas de riego con un diseño eficiente.','productiva',4,'naturales','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "Conservo y transformo alimentos" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=1 AND titulo='Conservación y transformación de alimentos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conocemos y/o realizamos procesos de elaboración y conservación de alimentos del contexto (deshidratado, salado, fermentado). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el PROCESO de ELABORACIÓN de ALIMENTOS NUTRITIVOS y la DESHIDRATACIÓN y CONSERVACIÓN de alimentos según el contexto. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes documentan (o realizan) el proceso de conservación de un alimento de su región con sus pasos y tiempos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Por qué conservar alimentos? Valoramos las técnicas de conservación para la seguridad alimentaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora las técnicas de conservación de alimentos para la seguridad alimentaria.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce los procesos de elaboración, deshidratación y conservación de alimentos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Documenta o realiza el proceso de conservación de un alimento de su región.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Conservo y transformo alimentos','La elaboración, deshidratación y conservación de alimentos del contexto.','productiva',4,'naturales','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Fundamentos de la robótica" ─────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=1 AND titulo='Fundamentos de la robótica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Analizamos robots de distintos tipos (educativos, industriales, de servicio) e identificamos sus funciones y características. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos los FUNDAMENTOS de la ROBÓTICA: los TIPOS, FUNCIONES y CARACTERÍSTICAS de los robots. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes investigan un tipo de robot y lo presentan: para qué sirve, cómo funciona y qué necesidad resuelve. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Qué necesidades resuelven los robots? Valoramos la robótica como solución a necesidades humanas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora la robótica como solución a necesidades humanas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce los fundamentos de la robótica: tipos, funciones y características.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Investiga y presenta un tipo de robot y la necesidad que resuelve.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Fundamentos de la robótica','Los fundamentos de la robótica (tipos, funciones y características) con una investigación.','investigativa',4,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Componentes y diseño del robot móvil" ───────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=2 AND titulo='Componentes electrónicos y diseño del robot móvil';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Reconocemos componentes electrónicos (motores, transformadores) y elaboramos el plano de un robot móvil a mano y/o en Paint. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos los COMPONENTES ELECTRÓNICOS para construir mecanismos (motores, transformadores) y el DISEÑO del PLANO de un ROBOT MÓVIL. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante elabora el plano físico y/o digital de su robot móvil ubicando los componentes y el recorrido de la energía. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Mi plano es claro y completo? Valoramos el diseño técnico riguroso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora el diseño técnico riguroso como base de la construcción.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce los componentes electrónicos y el diseño del plano de un robot móvil.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora el plano de un robot móvil ubicando componentes y energía.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Componentes y diseño del robot móvil','Los componentes electrónicos y el diseño del plano de un robot móvil.','investigativa',4,'tecnologicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Un robot para una necesidad" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=2 AND titulo='Robot móvil acorde a una necesidad';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Identificamos una necesidad (mover algo, transportar, avisar) y planificamos y construimos un robot móvil que la resuelva, con fuentes de energía. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos a EMPLEAR la CREATIVIDAD y las estrategias de PLANIFICACIÓN y EJECUCIÓN para elaborar un ROBOT MÓVIL acorde a una NECESIDAD, con fuentes de energía. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes construyen un robot móvil que resuelve la necesidad elegida y lo presentan funcionando. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Nuestro robot resolvió la necesidad? ¿Planificamos bien? Valoramos la creatividad y la planificación en la solución de problemas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Aplica creatividad y planificación para resolver una necesidad con la tecnología.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las estrategias de planificación y ejecución para elaborar un robot acorde a una necesidad.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Construye un robot móvil que resuelve una necesidad, empleando fuentes de energía.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Un robot para una necesidad','La construcción creativa de un robot móvil acorde a una necesidad, con planificación.','productiva',4,'mixto','bs_10_30',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Excel para procesar datos" ──────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=2 AND titulo='Hoja de cálculo Excel';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','En Excel organizamos datos, hacemos operaciones (suma, promedio), combinamos celdas y creamos tablas y gráficos de barras. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos las FUNCIONES BÁSICAS de EXCEL: combinación y operaciones con celdas, tablas y gráficos de barras. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante procesa datos de un tema (clima, ventas escolares, encuesta) en Excel y presenta un gráfico con conclusiones. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Qué me dicen los datos en el gráfico? Valoramos Excel para analizar información y tomar decisiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora la hoja de cálculo para analizar información y tomar decisiones.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las funciones básicas de Excel (operaciones, tablas, gráficos).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Procesa datos en Excel y presenta un gráfico con conclusiones.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Excel para procesar datos','Las funciones básicas de Excel para procesar datos y presentar gráficos.','investigativa',4,'tecnologicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Google Drive y Jamboard" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=3 AND titulo='Google Drive y Jamboard';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Subimos un archivo a Google Drive, lo compartimos y trabajamos juntos en una pizarra de Jamboard. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos las APLICACIONES de GOOGLE DRIVE (almacenar y compartir) y de JAMBOARD (pizarra colaborativa). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes crean una pizarra de Jamboard sobre un tema y guardan/comparten sus archivos en Drive. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo nos ayuda trabajar en la nube? Valoramos las herramientas colaborativas en línea. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora y coopera con las herramientas colaborativas en línea.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las aplicaciones de Google Drive y Jamboard.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Almacena y comparte archivos en Drive y trabaja en una pizarra de Jamboard.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Google Drive y Jamboard','Las aplicaciones de Google Drive y Jamboard para trabajar en la nube.','investigativa',4,'tecnologicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Documentos en la nube y mi blog" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=3 AND titulo='Documentos en la nube y blogs';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Creamos y editamos documentos, hojas y presentaciones en Google Drive desde la computadora o el celular, y exploramos cómo se crea un blog. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos las APLICACIONES de GOOGLE DRIVE (documentos, hojas y presentaciones desde PC y móviles) y la CREACIÓN de BLOGS personalizados. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes crean una entrada de blog (o un documento compartido) sobre un tema escolar y la publican o presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo comparto lo que creo? Valoramos las herramientas en la nube para crear y publicar contenidos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora las herramientas en la nube para crear y publicar contenidos con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las aplicaciones de Google Drive y la creación de blogs.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Crea documentos en la nube y/o una entrada de blog sobre un tema escolar.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Documentos en la nube y mi blog','Las aplicaciones de Google Drive y la creación de blogs personalizados.','creativa',4,'tecnologicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Programo por bloques" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='5°' AND trimestre=3 AND titulo='Programación por bloques';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Usamos un entorno de programación por bloques (Scratch Jr, S4A, TinkerCad) para armar una secuencia que haga moverse a un personaje u objeto. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la PROGRAMACIÓN por BLOQUES (Scratch Jr, TinkerCad, S4A, Mbloc): unir bloques para dar instrucciones en orden (secuencia, repetición). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante crea un pequeño programa por bloques (una animación o juego simple) y lo muestra explicando su lógica. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Mi programa hizo lo que quería? Valoramos la programación como forma de pensar con lógica y crear. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Demuestra perseverancia y pensamiento lógico al programar.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la programación por bloques y sus instrucciones (secuencia, repetición).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Crea un pequeño programa por bloques (animación o juego simple).','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Programo por bloques','La programación por bloques (Scratch Jr, TinkerCad, S4A, Mbloc) con un pequeño programa.','creativa',4,'tecnologicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Técnica Tecnológica 5°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Técnica Tecnológica' AND c.grado='5°';

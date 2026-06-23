-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2av — Primaria · Técnica Tecnológica · 6° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Técnica Tecnológica','6°',1,1,'Desarrollamos el pensamiento tecnológico-productivo mediante el procesamiento de plantas medicinales, la transformación de alimentos y los fundamentos de la robótica con seguridad industrial, para aplicar las tecnologías de los pueblos e iniciar la robótica avanzada.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','6°',1,1,'Procesamos plantas medicinales y transformamos alimentos de la región y reconocemos los fundamentos de la robótica y la seguridad industrial.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','6°',2,1,'Desarrollamos competencias en robótica mediante la electrónica básica y el robot seguidor de luz, la introducción al Arduino y la programación de un semáforo con LED, para construir y programar mecanismos.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','6°',2,1,'Construimos un robot seguidor de luz, nos iniciamos en el uso del Arduino y programamos un semáforo con LED.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','6°',3,1,'Desarrollamos competencias digitales mediante las hojas de cálculo y la programación con Robomint, las aplicaciones educativas y la edición de imágenes y videos, para crear contenidos digitales como cierre de la primaria.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','6°',3,1,'Usamos hojas de cálculo y la programación con Robomint, aplicaciones educativas y editamos imágenes y videos educativos.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Técnica Tecnológica','6°',1,'Procesamiento de plantas medicinales','Procesamiento y uso de plantas medicinales del contexto, aplicando técnicas y tecnologías de los pueblos.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','6°',1,'Transformación de alimentos de la región','Transformación de diversos alimentos según la región, aplicando técnicas y tecnologías de los pueblos.',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','6°',1,'Fundamentos de robótica y seguridad industrial','Fundamentos de la robótica: historia, leyes, componentes y sus funciones. Seguridad industrial en el manejo de herramientas (kit de soldadura con estaño).',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','6°',2,'Electrónica básica y robot seguidor de luz','Electrónica básica orientada a la robótica (componentes electrónicos en físico y/o simuladores). Robot seguidor de luz con material del entorno y casos de prueba.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','6°',2,'Introducción al Arduino','Introducción al uso y las bondades del Arduino (físico y/o simulador), instalación del IDE Arduino. Componentes del Arduino y su función (programación, pines de entrada, salida y alimentación).',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','6°',2,'Programación de un semáforo con LED','Programación de un semáforo con LED.',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','6°',3,'Excel y programación con Robomint','Hojas electrónicas Excel en la computadora personal y dispositivos móviles. Programación con Robomint.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','6°',3,'Aplicaciones educativas','Aplicaciones educativas: Kahoot, Khan Academy y/o otros.',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','6°',3,'Edición de imágenes y videos educativos','Edición de imágenes y videos educativos (Windows Movie Maker, KineMaster, Canva y otros).',3,3,'Educación tecnológica y productiva','');

-- ── T1 SEQ 1 · "Plantas medicinales de mi contexto" ─────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=1 AND titulo='Procesamiento de plantas medicinales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Identificamos plantas medicinales de nuestro contexto y conocemos cómo se procesan y usan (infusiones, secado, pomadas) según los saberes de los pueblos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el PROCESAMIENTO y USO de PLANTAS MEDICINALES del contexto aplicando las técnicas y tecnologías de los pueblos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes elaboran un producto sencillo con una planta medicinal (un secado, una infusión) y documentan su proceso y uso. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Qué saberes de salud tienen nuestros pueblos? Valoramos las plantas medicinales y la medicina tradicional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora las plantas medicinales y la medicina tradicional de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el procesamiento y uso de plantas medicinales del contexto.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora un producto sencillo con una planta medicinal y documenta su proceso.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Plantas medicinales de mi contexto','El procesamiento y uso de plantas medicinales del contexto con un producto elaborado.','productiva',4,'naturales','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "Transformo alimentos de mi región" ──────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=1 AND titulo='Transformación de alimentos de la región';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conocemos y/o realizamos la transformación de alimentos de la región (harinas, mermeladas, quesos, deshidratados) con técnicas propias. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la TRANSFORMACIÓN de diversos ALIMENTOS según la REGIÓN aplicando técnicas y tecnologías de los pueblos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes elaboran o documentan la transformación de un alimento de su región, con sus pasos y valor nutritivo. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo agregamos valor a los alimentos? Valoramos la transformación de alimentos como tecnología productiva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora la transformación de alimentos como tecnología productiva de su región.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la transformación de diversos alimentos según la región.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora o documenta la transformación de un alimento de su región.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Transformo alimentos de mi región','La transformación de diversos alimentos según la región con un producto documentado.','productiva',4,'naturales','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Robótica: historia y seguridad" ─────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=1 AND titulo='Fundamentos de robótica y seguridad industrial';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conocemos la historia de la robótica, sus leyes y componentes, y las normas de seguridad para manejar herramientas (kit de soldadura con estaño). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos los FUNDAMENTOS de la ROBÓTICA (HISTORIA, LEYES, COMPONENTES y sus FUNCIONES) y la SEGURIDAD INDUSTRIAL en el manejo de herramientas. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes elaboran un afiche con la historia y los componentes de la robótica y las normas de seguridad industrial. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Por qué es importante la seguridad al trabajar? Valoramos la robótica y el trabajo seguro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Asume las normas de seguridad industrial en el manejo de herramientas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce los fundamentos de la robótica (historia, leyes, componentes) y la seguridad industrial.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora un afiche sobre la robótica y las normas de seguridad industrial.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Robótica: historia y seguridad','Los fundamentos de la robótica (historia, leyes, componentes) y la seguridad industrial.','investigativa',4,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Robot seguidor de luz" ──────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=2 AND titulo='Electrónica básica y robot seguidor de luz';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Exploramos componentes electrónicos (en físico o simuladores) y construimos un robot seguidor de luz con material del entorno, probándolo en distintos casos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la ELECTRÓNICA BÁSICA orientada a la ROBÓTICA (componentes en físico y/o simuladores) y el principio del ROBOT SEGUIDOR de LUZ. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes construyen un robot seguidor de luz, lo prueban en varios casos y ajustan su funcionamiento. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿El robot siguió la luz? ¿Qué ajustamos? Valoramos la experimentación y la mejora en la construcción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Demuestra experimentación, perseverancia y trabajo en equipo en la construcción.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la electrónica básica de la robótica y el principio del robot seguidor de luz.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Construye y prueba un robot seguidor de luz con material del entorno.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Robot seguidor de luz','La electrónica básica de la robótica y la construcción de un robot seguidor de luz.','productiva',4,'mixto','bs_10_30',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Me inicio en Arduino" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=2 AND titulo='Introducción al Arduino';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conocemos la placa Arduino (física o en simulador), instalamos el IDE e identificamos sus pines de entrada, salida y alimentación. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el USO y las BONDADES del ARDUINO, la instalación del IDE y los COMPONENTES del ARDUINO y su FUNCIÓN (pines de entrada, salida y alimentación). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes arman un circuito simple con Arduino (físico o simulador) y rotulan sus pines y componentes. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Qué nos permite hacer el Arduino? Valoramos el Arduino como herramienta para crear proyectos tecnológicos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Muestra interés y rigor al iniciarse en herramientas de electrónica programable.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el Arduino, sus bondades, el IDE y sus componentes y pines.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Arma un circuito simple con Arduino e identifica sus pines y componentes.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Me inicio en Arduino','La introducción al Arduino (IDE, componentes y pines) con un circuito simple.','investigativa',4,'tecnologicos','bs_10_30',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Programo un semáforo con LED" ───────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=2 AND titulo='Programación de un semáforo con LED';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conectamos tres LED (rojo, amarillo, verde) y programamos su encendido y apagado en secuencia, como un semáforo (en Arduino físico o simulador). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la PROGRAMACIÓN de un SEMÁFORO con LED: la secuencia de encendido, los tiempos y el control de salidas. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes programan y ponen en funcionamiento un semáforo con LED y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Nuestro semáforo funcionó en orden? Valoramos la programación para controlar dispositivos reales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Demuestra lógica, precisión y trabajo en equipo al programar un dispositivo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la programación de un semáforo con LED (secuencia, tiempos, salidas).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Programa y pone en funcionamiento un semáforo con LED.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Programo un semáforo con LED','La programación de un semáforo con LED con un dispositivo en funcionamiento.','productiva',4,'tecnologicos','bs_10_30',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Excel y Robomint" ───────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=3 AND titulo='Excel y programación con Robomint';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Trabajamos hojas de cálculo Excel en la computadora y el celular, y exploramos la programación con Robomint para controlar un robot o secuencia. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el uso de HOJAS ELECTRÓNICAS EXCEL en PC y dispositivos móviles y la PROGRAMACIÓN con ROBOMINT. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes resuelven una tarea con Excel y crean una secuencia en Robomint, y la presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo combino datos y programación? Valoramos las herramientas digitales para resolver tareas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora las herramientas digitales para procesar datos y programar.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el uso de Excel en PC y móviles y la programación con Robomint.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Resuelve una tarea con Excel y crea una secuencia en Robomint.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Excel y Robomint','Las hojas de cálculo Excel en PC y móviles y la programación con Robomint.','investigativa',4,'tecnologicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Aprendo con apps educativas" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=3 AND titulo='Aplicaciones educativas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Usamos aplicaciones educativas (Kahoot, Khan Academy) para repasar contenidos jugando y resolviendo retos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos a usar las APLICACIONES EDUCATIVAS (Kahoot, Khan Academy y otras) como apoyo para el aprendizaje. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes crean un cuestionario en Kahoot (o eligen una ruta en Khan Academy) sobre un tema y lo comparten con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Me ayudaron a aprender estas apps? Valoramos las aplicaciones educativas como apoyo al estudio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Aprovecha las aplicaciones educativas como apoyo responsable al estudio.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las aplicaciones educativas (Kahoot, Khan Academy) como recursos de aprendizaje.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Crea un cuestionario o ruta de aprendizaje en una aplicación educativa.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Aprendo con apps educativas','Las aplicaciones educativas (Kahoot, Khan Academy) como apoyo al aprendizaje.','ludica',4,'tecnologicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Edito imágenes y videos" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='6°' AND trimestre=3 AND titulo='Edición de imágenes y videos educativos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Editamos imágenes y un video corto con herramientas como Movie Maker, KineMaster o Canva: cortar, agregar texto, música e imágenes. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la EDICIÓN de IMÁGENES y VIDEOS EDUCATIVOS (Windows Movie Maker, KineMaster, Canva) y sus herramientas básicas. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes producen un video educativo corto sobre un tema o el cierre de su primaria y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo comunico ideas con un video? Valoramos la edición digital como medio de expresión y comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora la edición digital como medio de expresión y comunicación responsable.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la edición de imágenes y videos educativos y sus herramientas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Produce y edita un video educativo corto sobre un tema.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Edito imágenes y videos','La edición de imágenes y videos educativos (Movie Maker, KineMaster, Canva) con un video.','creativa',4,'tecnologicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Técnica Tecnológica 6°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Técnica Tecnológica' AND c.grado='6°';

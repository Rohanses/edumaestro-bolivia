-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2ar — Primaria · Técnica Tecnológica · 2° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Técnica Tecnológica','2°',1,1,'Desarrollamos el pensamiento tecnológico mediante el reconocimiento de las tecnologías de los pueblos, la tecnología en la comunicación y la construcción de robots con energía elástica, para valorar los saberes propios e iniciarnos en la robótica.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','2°',1,1,'Reconocemos las tecnologías de los pueblos en las artesanías y la comunicación y construimos robots impulsados por ligas con seguridad.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','2°',2,1,'Desarrollamos habilidades técnicas y digitales mediante el diseño de un juguete robot, el procesador de textos Word y el correo electrónico, para crear y comunicarnos con la tecnología.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','2°',2,1,'Diseñamos un juguete robot, producimos textos en Word y usamos el correo electrónico.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','2°',3,1,'Desarrollamos competencias digitales mediante el uso de navegadores de internet, las plataformas de comunicación y la seguridad informática, para usar internet de forma útil y segura.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','2°',3,1,'Usamos los navegadores de internet y las plataformas de comunicación y aplicamos medidas de seguridad informática.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Técnica Tecnológica','2°',1,'Tecnologías de los pueblos en las artesanías','Diversidad de tecnologías de los pueblos (NyPIOs) en las artesanías. Técnicas y tecnologías utilizadas en la transformación de productos según el contexto cultural.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','2°',1,'La tecnología en la comunicación','La tecnología en la comunicación: quipus, señales, TICs, satélites y otros.',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','2°',1,'Robots con energía elástica','Construcción de robots impulsados por ligas (energía elástica). Seguridad y empleo adecuado de componentes electrónicos: pilas y/o baterías reutilizables, conductor, interruptor.',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','2°',2,'Diseño un juguete robot','Dibujo y diseño de un juguete robot a mano alzada y/o digital (Paint). Nociones básicas para el armado de un robot con materiales del contexto.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','2°',2,'El procesador de textos Word','Opciones del procesador de textos Word (producción de textos).',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','2°',2,'Los correos electrónicos','Correos electrónicos (Gmail, Hotmail y otros): creación y uso adecuado.',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','2°',3,'Navegadores de internet','Navegadores en internet (Google, Mozilla, Firefox y otros): uso y beneficios.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','2°',3,'Plataformas de comunicación','Plataformas de comunicación: Zoom, Google Meet y otros (función y uso adecuado).',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','2°',3,'Seguridad informática','Seguridad informática: antivirus y cortafuegos (firewall) en la computadora personal.',3,3,'Educación tecnológica y productiva','');

-- ── T1 SEQ 1 · "Tecnologías de mis pueblos" ─────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=1 AND titulo='Tecnologías de los pueblos en las artesanías';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Observamos artesanías de nuestros pueblos (tejidos, cerámica, cestería) y conversamos sobre las técnicas con que se hacen y transforman los productos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la DIVERSIDAD de TECNOLOGÍAS de los PUEBLOS en las ARTESANÍAS y las TÉCNICAS de TRANSFORMACIÓN de productos según el contexto cultural. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes investigan una artesanía de su región y presentan la técnica con que se elabora. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Qué saberes tecnológicos tienen nuestros pueblos? Valoramos la tecnología propia de nuestras culturas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora las tecnologías propias de los pueblos como saber cultural.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las tecnologías de los pueblos en las artesanías y la transformación de productos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Investiga y presenta la técnica de elaboración de una artesanía de su región.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Tecnologías de mis pueblos','Las tecnologías de los pueblos en las artesanías y la transformación de productos.','cultural',4,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "La tecnología en la comunicación" ───────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=1 AND titulo='La tecnología en la comunicación';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Comparamos cómo se comunicaban antes (quipus, señales de humo) y cómo lo hacemos hoy (TICs, satélites, celulares). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la TECNOLOGÍA en la COMUNICACIÓN: quipus, señales, TICs, satélites y su evolución a lo largo del tiempo. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes elaboran una línea de tiempo de la tecnología de la comunicación (del quipu al satélite) y la presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo cambió la forma de comunicarnos? Valoramos los avances de la tecnología de la comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora la evolución de la tecnología de la comunicación, desde los saberes propios.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la tecnología en la comunicación (quipus, señales, TICs, satélites).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora una línea de tiempo de la tecnología de la comunicación.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La tecnología en la comunicación','La tecnología en la comunicación (quipus, señales, TICs, satélites) con una línea de tiempo.','investigativa',4,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Robots con energía elástica" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=1 AND titulo='Robots con energía elástica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Construimos un juguete que se mueva con ligas (energía elástica) y observamos cómo la liga al estirarse y soltarse genera el movimiento. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la CONSTRUCCIÓN de ROBOTS impulsados por LIGAS (ENERGÍA ELÁSTICA) y la SEGURIDAD con los COMPONENTES electrónicos (pilas/baterías reutilizables, conductor, interruptor). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes arman un juguete impulsado por energía elástica con materiales del contexto y lo prueban. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo logramos el movimiento? ¿Trabajamos con seguridad? Valoramos la construcción técnica y el cuidado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Trabaja con seguridad y cooperación en la construcción de robots.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la construcción de robots con energía elástica y la seguridad con componentes electrónicos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Construye un juguete impulsado por energía elástica con materiales del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Robots con energía elástica','La construcción de robots con energía elástica y la seguridad con los componentes.','productiva',4,'mixto','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Diseño mi juguete robot" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=2 AND titulo='Diseño un juguete robot';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Dibujamos a mano alzada y/o en Paint el diseño de un juguete robot y pensamos con qué materiales del contexto armarlo. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el DIBUJO y DISEÑO de un JUGUETE ROBOT (a mano alzada y/o digital en Paint) y las NOCIONES BÁSICAS para su ARMADO con materiales del contexto. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante crea el diseño de su juguete robot (dibujo o Paint) con sus partes y materiales, y lo presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Mi diseño es claro y posible de armar? Valoramos la planificación previa a la construcción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora la planificación y el diseño previo a la construcción.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el diseño de un juguete robot y las nociones de su armado con materiales del contexto.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Crea el diseño (a mano alzada o en Paint) de un juguete robot con sus partes y materiales.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Diseño mi juguete robot','El dibujo y diseño de un juguete robot (mano alzada y/o Paint) y nociones de su armado.','creativa',4,'tecnologicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Escribo en Word" ────────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=2 AND titulo='El procesador de textos Word';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','En Word escribimos un texto corto y probamos opciones básicas: escribir, borrar, cambiar el tamaño y color de la letra, guardar. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos las OPCIONES del PROCESADOR de TEXTOS WORD para la PRODUCCIÓN de TEXTOS (formato, guardado). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante produce un texto en Word (una historia, una carta) aplicando formato y lo guarda. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Pude escribir y dar formato a mi texto? Valoramos el procesador de textos como herramienta para producir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora el procesador de textos como herramienta para producir y comunicar.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las opciones básicas del procesador de textos Word.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Produce y da formato a un texto en Word y lo guarda.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Escribo en Word','Las opciones del procesador de textos Word con la producción de un texto.','productiva',4,'tecnologicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Mi correo electrónico" ──────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=2 AND titulo='Los correos electrónicos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Con apoyo del maestro, conocemos cómo es un correo electrónico (Gmail, Hotmail), sus partes (destinatario, asunto, mensaje) y cómo se envía. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos qué es el CORREO ELECTRÓNICO (Gmail, Hotmail), sus partes y su USO ADECUADO y seguro. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo y con acompañamiento del maestro, los estudiantes redactan y envían un correo de práctica (al curso o al docente). (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Para qué sirve el correo? ¿Cómo lo uso con responsabilidad? Valoramos el correo como medio de comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Usa el correo electrónico de forma responsable y respetuosa.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el correo electrónico, sus partes y su uso adecuado.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Redacta y envía un correo electrónico de práctica con acompañamiento.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Mi correo electrónico','El correo electrónico (Gmail, Hotmail) y su uso adecuado con un envío de práctica.','productiva',4,'tecnologicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Navego en internet" ─────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=3 AND titulo='Navegadores de internet';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Abrimos un navegador (Google, Mozilla, Firefox) y practicamos buscar información sencilla y segura con ayuda del maestro. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos los NAVEGADORES de INTERNET (Google, Mozilla, Firefox) y sus BENEFICIOS para buscar información. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante busca información sobre un tema escolar usando un navegador y comparte lo que encontró. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Encontré información útil? ¿Navegué con cuidado? Valoramos el internet como fuente de información. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Navega en internet con cuidado y responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce los navegadores de internet y sus beneficios.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Busca información sobre un tema usando un navegador de internet.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Navego en internet','Los navegadores de internet (Google, Mozilla, Firefox) y sus beneficios.','investigativa',4,'tecnologicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Plataformas de comunicación" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=3 AND titulo='Plataformas de comunicación';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conocemos cómo funcionan las plataformas de videollamada (Zoom, Google Meet): entrar a una reunión, activar cámara y micrófono. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la FUNCIÓN y el USO ADECUADO de las PLATAFORMAS de COMUNICACIÓN (Zoom, Google Meet y otros). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo y con el maestro, los estudiantes participan en una videollamada de práctica respetando turnos y normas. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Usé bien la plataforma y respeté las normas? Valoramos las plataformas para comunicarnos a distancia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Usa las plataformas de comunicación respetando turnos y normas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la función y el uso adecuado de las plataformas de comunicación (Zoom, Meet).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Participa en una videollamada de práctica respetando las normas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Plataformas de comunicación','La función y uso adecuado de las plataformas de comunicación (Zoom, Google Meet).','investigativa',4,'tecnologicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Cuido mi computadora" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='2°' AND trimestre=3 AND titulo='Seguridad informática';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conversamos sobre los virus informáticos y cómo el antivirus y el cortafuegos protegen la computadora. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos nociones de SEGURIDAD INFORMÁTICA: el ANTIVIRUS y el CORTAFUEGOS (firewall) en la computadora personal. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes elaboran un decálogo de cuidado de la computadora (no abrir cosas desconocidas, usar antivirus). (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo protejo la computadora? Valoramos la seguridad informática y el uso responsable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Asume el cuidado y la seguridad de la computadora con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce nociones de seguridad informática (antivirus, cortafuegos).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora un decálogo de cuidado y seguridad de la computadora.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Cuido mi computadora','La seguridad informática (antivirus, cortafuegos) con un decálogo de cuidado.','investigativa',4,'tecnologicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Técnica Tecnológica 2°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Técnica Tecnológica' AND c.grado='2°';

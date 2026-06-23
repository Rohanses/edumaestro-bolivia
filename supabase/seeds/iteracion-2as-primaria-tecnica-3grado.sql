-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2as — Primaria · Técnica Tecnológica · 3° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Técnica Tecnológica','3°',1,1,'Desarrollamos el pensamiento tecnológico mediante la descripción de las tecnologías de los pueblos, la tecnología en la comunicación y la construcción de robots con energía elástica, para valorar los saberes propios y aplicar la robótica.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','3°',1,1,'Describimos las tecnologías de los pueblos en las artesanías y la comunicación (TICs) y construimos robots impulsados por ligas con seguridad.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','3°',2,1,'Desarrollamos habilidades técnicas y digitales mediante el diseño y armado de un juguete robot, la producción de textos en Word y el correo electrónico, para construir y comunicarnos con la tecnología.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','3°',2,1,'Diseñamos y armamos un juguete robot con material del entorno, producimos textos en Word y usamos el correo electrónico.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.'),
('Primaria','Técnica Tecnológica','3°',3,1,'Desarrollamos competencias digitales mediante el uso adecuado de los navegadores de internet, las plataformas de comunicación y la seguridad informática, para aprovechar internet de forma útil y segura.',1,ARRAY['Educación tecnológica y productiva'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Técnica Tecnológica','3°',3,1,'Utilizamos adecuadamente los navegadores de internet explicando sus beneficios, las plataformas de comunicación y la seguridad informática.',2,ARRAY['Educación tecnológica y productiva'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Técnica Tecnológica','3°',1,'Tecnologías de los pueblos y transformación de productos','Diversidad de tecnologías de los pueblos (NyPIOs) en las artesanías. Técnicas y tecnologías utilizadas en la transformación de productos según el contexto cultural.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','3°',1,'La tecnología en la comunicación (TICs)','La tecnología en la comunicación (TICs) y los medios y formas de comunicación de la región.',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','3°',1,'Construyo un robot con energía elástica','Construcción de robots impulsados por ligas (energía elástica). Seguridad y empleo adecuado de componentes electrónicos: pilas y/o baterías reutilizables, conductor, interruptor.',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','3°',2,'Diseño y armado de un juguete robot','Dibujo y diseño de un juguete robot a mano alzada y/o digital (Paint). Nociones básicas para el armado de un robot con material del entorno y/o reciclado.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','3°',2,'Producción de textos en Word','Opciones del procesador de textos Word (producción de textos).',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','3°',2,'Uso de correos electrónicos','Correos electrónicos (Gmail, Hotmail y otros): redacción, envío y uso adecuado.',3,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','3°',3,'Navegadores de internet y sus beneficios','Navegadores en internet (Google, Mozilla, Firefox y otros): uso adecuado y explicación de sus beneficios.',1,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','3°',3,'Plataformas de comunicación','Plataformas de comunicación: Zoom, Google Meet y otros (función y uso adecuado).',2,3,'Educación tecnológica y productiva',''),
('Primaria','Técnica Tecnológica','3°',3,'Seguridad informática','Seguridad informática: antivirus y cortafuegos (firewall) en la computadora personal.',3,3,'Educación tecnológica y productiva','');

-- ── T1 SEQ 1 · "Describo las tecnologías de mis pueblos" ────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=1 AND titulo='Tecnologías de los pueblos y transformación de productos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Observamos cómo en nuestra región se transforman productos (tejidos, alimentos, cerámica) con técnicas propias y describimos sus pasos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la DIVERSIDAD de TECNOLOGÍAS de los PUEBLOS en las ARTESANÍAS y las TÉCNICAS de TRANSFORMACIÓN de PRODUCTOS según el contexto. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes describen el proceso de transformación de un producto de su región (de la materia prima al producto) y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Qué técnicas tienen nuestros pueblos? Valoramos la tecnología propia para transformar productos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora las tecnologías propias de los pueblos para transformar productos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las tecnologías de los pueblos en las artesanías y la transformación de productos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Describe el proceso de transformación de un producto de su región.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Describo las tecnologías de mis pueblos','Las tecnologías de los pueblos y la transformación de productos según el contexto.','cultural',4,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "Los medios de comunicación de mi región" ────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=1 AND titulo='La tecnología en la comunicación (TICs)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Identificamos los medios y formas de comunicación de nuestra región (radio, celular, internet) y para qué se usan. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la TECNOLOGÍA en la COMUNICACIÓN (TICs) y los MEDIOS y FORMAS de COMUNICACIÓN de la región. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes elaboran un cuadro de los medios de comunicación de su región y su uso, y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Cómo nos comunicamos en mi región? Valoramos las TIC como herramientas de comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora las TIC y los medios de comunicación como herramientas de su región.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la tecnología en la comunicación (TICs) y los medios de su región.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora un cuadro de los medios de comunicación de su región y su uso.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Los medios de comunicación de mi región','La tecnología en la comunicación (TICs) y los medios de comunicación de la región.','investigativa',4,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Construyo mi robot con ligas" ───────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=1 AND titulo='Construyo un robot con energía elástica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Construimos un robot o juguete que se mueva con ligas (energía elástica), probando cómo mejorar su movimiento. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la CONSTRUCCIÓN de ROBOTS impulsados por LIGAS (ENERGÍA ELÁSTICA) y la SEGURIDAD con COMPONENTES electrónicos (pilas/baterías reutilizables, conductor, interruptor). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes construyen y mejoran un robot impulsado por energía elástica con materiales del contexto y lo prueban. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Mejoramos el movimiento? ¿Trabajamos con seguridad? Valoramos la construcción técnica y el cuidado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Trabaja con seguridad y perseverancia en la construcción de robots.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la construcción de robots con energía elástica y la seguridad con los componentes.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Construye y mejora un robot impulsado por energía elástica con materiales del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Construyo mi robot con ligas','La construcción de robots con energía elástica y la seguridad con los componentes.','productiva',4,'mixto','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Diseño y armo mi juguete robot" ─────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=2 AND titulo='Diseño y armado de un juguete robot';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Dibujamos el diseño de un juguete robot (a mano alzada y/o en Paint) y reunimos material del entorno y/o reciclado para armarlo. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el DISEÑO (mano alzada y/o Paint) y las NOCIONES BÁSICAS para el ARMADO de un JUGUETE ROBOT con MATERIAL del ENTORNO y/o RECICLADO. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes arman su juguete robot a partir del diseño, con material reciclado, y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿El diseño guió bien el armado? ¿Reutilizamos materiales? Valoramos el diseño, la construcción y el reciclaje. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora el diseño, la construcción y el reciclaje en sus proyectos técnicos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el diseño y las nociones de armado de un juguete robot con material reciclado.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Diseña y arma un juguete robot con material del entorno y/o reciclado.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Diseño y armo mi juguete robot','El diseño y armado de un juguete robot con material del entorno y/o reciclado.','productiva',4,'naturales','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Produzco textos en Word" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=2 AND titulo='Producción de textos en Word';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','En Word escribimos un texto y aplicamos opciones: tipo y tamaño de letra, alineación, insertar imagen y guardar. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Profundizamos en las OPCIONES del PROCESADOR de TEXTOS WORD para la PRODUCCIÓN de TEXTOS con formato y elementos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante produce en Word un texto con formato (un cuento ilustrado, un afiche) y lo guarda. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Mejoró mi texto con el formato? Valoramos el procesador de textos para producir trabajos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Valora el procesador de textos para producir trabajos de calidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce las opciones del procesador de textos Word para la producción de textos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Produce un texto con formato e imágenes en Word y lo guarda.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Produzco textos en Word','Las opciones del procesador de textos Word con la producción de un texto con formato.','productiva',4,'tecnologicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Uso el correo electrónico" ──────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=2 AND titulo='Uso de correos electrónicos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Con acompañamiento del maestro, redactamos un correo (destinatario, asunto, mensaje), adjuntamos un archivo y lo enviamos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el uso del CORREO ELECTRÓNICO (Gmail, Hotmail): redactar, adjuntar y enviar con responsabilidad. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes redactan y envían un correo de práctica con un archivo adjunto al docente. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Envié bien mi correo? ¿Lo usé con responsabilidad? Valoramos el correo como medio de comunicación formal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Usa el correo electrónico con responsabilidad y respeto.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el uso del correo electrónico: redacción, adjuntos y envío.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Redacta y envía un correo electrónico con un archivo adjunto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Uso el correo electrónico','El uso del correo electrónico (redacción, adjuntos y envío) con responsabilidad.','productiva',4,'tecnologicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Navego y aprovecho internet" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=3 AND titulo='Navegadores de internet y sus beneficios';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Usamos un navegador (Google, Mozilla, Firefox) para buscar información de un tema, comparando resultados y cuidando las fuentes. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos el USO ADECUADO de los NAVEGADORES de INTERNET (Google, Mozilla, Firefox) y explicamos sus BENEFICIOS. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','Cada estudiante investiga un tema con el navegador y elabora un resumen con la información encontrada, citando de dónde la sacó. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Qué beneficios me da navegar bien? Valoramos el uso responsable y provechoso de internet. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Navega en internet de forma responsable y aprovecha sus beneficios.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce el uso adecuado de los navegadores de internet y explica sus beneficios.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Investiga un tema con un navegador y elabora un resumen citando sus fuentes.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Navego y aprovecho internet','El uso adecuado de los navegadores de internet y sus beneficios.','investigativa',4,'tecnologicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Me reúno en plataformas" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=3 AND titulo='Plataformas de comunicación';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Practicamos las funciones de una plataforma de videollamada (Zoom, Meet): unirse, silenciar, levantar la mano, escribir en el chat. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la FUNCIÓN y el USO ADECUADO de las PLATAFORMAS de COMUNICACIÓN (Zoom, Google Meet y otros). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes organizan y participan en una reunión virtual de práctica con roles (moderador, participantes). (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Usé bien la plataforma y respeté las normas? Valoramos las plataformas para aprender y reunirnos a distancia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Usa las plataformas de comunicación con respeto y buenas prácticas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la función y el uso adecuado de las plataformas de comunicación.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Organiza y participa en una reunión virtual de práctica con roles.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Me reúno en plataformas','La función y uso adecuado de las plataformas de comunicación (Zoom, Google Meet).','investigativa',4,'tecnologicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Protejo mi computadora" ─────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Técnica Tecnológica' AND grado='3°' AND trimestre=3 AND titulo='Seguridad informática';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Práctica','Conversamos sobre los riesgos en internet (virus, mensajes engañosos) y cómo el antivirus y el cortafuegos protegen la computadora. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Teoría','Aprendemos la SEGURIDAD INFORMÁTICA: el ANTIVIRUS y el CORTAFUEGOS (firewall) en la computadora personal y hábitos seguros. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Producción','En grupo, los estudiantes elaboran una guía de hábitos seguros en internet y el cuidado de la computadora, y la difunden. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Técnica Tecnológica','Valoración','Reflexionamos: ¿Protejo mi información y mi equipo? Valoramos la seguridad informática y el uso responsable de internet. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SER','Asume hábitos seguros para proteger su información y su equipo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','SABER','Reconoce la seguridad informática (antivirus, cortafuegos) y los hábitos seguros.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Técnica Tecnológica','HACER','Elabora una guía de hábitos seguros en internet y cuidado de la computadora.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Protejo mi computadora','La seguridad informática (antivirus, cortafuegos) con una guía de hábitos seguros.','investigativa',4,'tecnologicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Técnica Tecnológica 3°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Técnica Tecnológica' AND c.grado='3°';

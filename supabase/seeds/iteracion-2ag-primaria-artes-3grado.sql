-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2ag — Primaria · Artes Plásticas y Visuales · 3° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Artes Plásticas y Visuales','3°',1,1,'Desarrollamos la expresión gráfica mediante el dibujo de contorno, silueta y dintorno, el dibujo de nuestro entorno identitario y la aplicación de la luz y la sombra, para representar nuestro mundo con proporción.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','3°',1,1,'Dibujamos animales, plantas y personas con contorno, silueta y dintorno, representamos nuestro entorno familiar y escolar y aplicamos la luz y la sombra.',2,ARRAY['Educación artística y visual'],'Variante B.'),
('Primaria','Artes Plásticas y Visuales','3°',2,1,'Desarrollamos el dibujo técnico y la pintura mediante el manejo de escuadras y compás, la aplicación de colores primarios y secundarios y la pintura con plantillas, para crear composiciones con precisión.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','3°',2,1,'Trazamos líneas con escuadras y círculos con el compás, aplicamos colores primarios y secundarios y pintamos con plantillas (técnica cepillo).',2,ARRAY['Educación artística y visual'],'Variante B.'),
('Primaria','Artes Plásticas y Visuales','3°',3,1,'Desarrollamos la expresión tridimensional y las manualidades mediante la escultura y modelado de flora y fauna, el collage y las formas volumétricas con reciclaje, para crear obras con creatividad.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','3°',3,1,'Modelamos flora y fauna, creamos collages y armamos formas volumétricas con material reciclable, valorando la creatividad y el cuidado del ambiente.',2,ARRAY['Educación artística y visual'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Artes Plásticas y Visuales','3°',1,'Contorno, silueta y dintorno','Dibujo artístico: dibujo de contorno, silueta y dintorno de animales, plantas y personas. Dibujo infantil bidimensional: animales, vegetación y personas.',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','3°',1,'Dibujo de mi entorno identitario','Dibujo de mi entorno familiar y la escuela, como expresión identitaria.',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','3°',1,'La luz y la sombra','Concepto y aplicación de la luz y la sombra en el dibujo.',3,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','3°',2,'Escuadras y compás','Dibujo técnico: trazado de líneas horizontales, verticales e inclinadas con manejo de escuadras. El círculo y sus diseños creativos con el manejo del compás. Caligrafía III.',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','3°',2,'Composiciones con colores primarios y secundarios','Pintura: aplicación de los colores primarios y secundarios en composiciones pictóricas. Pintura con témperas u otros sobre cartulina (común, dúplex, triplex, prisma o cansón).',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','3°',2,'Pintura con plantillas (técnica cepillo)','Pintura con plantillas (técnica cepillo): aplicación del color con cepillo sobre una plantilla.',3,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','3°',3,'Escultura y modelado de flora y fauna','Escultura con papel y otros materiales. Modelado en plastilina o arcilla sobre la flora y fauna del contexto donde vivo.',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','3°',3,'El collage','Manualidades: composiciones artísticas a través del collage.',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','3°',3,'Formas volumétricas y reciclaje','Recortado y armado de formas volumétricas. Manualidades con material reciclable.',3,3,'Educación artística y visual','');

-- ── T1 SEQ 1 · "Contorno, silueta y dintorno" ───────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=1 AND titulo='Contorno, silueta y dintorno';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Dibujamos animales, plantas y personas marcando primero su contorno (el borde), luego su silueta (rellena) y su dintorno (los detalles de dentro). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el DIBUJO de CONTORNO, SILUETA y DINTORNO de animales, plantas y personas y la diferencia entre cada uno. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante elige un animal, planta o persona y lo dibuja mostrando su contorno, silueta y dintorno, y lo presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Distinguí contorno, silueta y dintorno? Valoramos la observación y la precisión al dibujar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora la observación y la precisión al representar las formas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el contorno, la silueta y el dintorno en el dibujo de animales, plantas y personas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Dibuja un animal, planta o persona mostrando contorno, silueta y dintorno.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Contorno, silueta y dintorno','Dibujo de contorno, silueta y dintorno de animales, plantas y personas.','creativa',4,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "Dibujo mi entorno" ──────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=1 AND titulo='Dibujo de mi entorno identitario';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Dibujamos nuestro entorno familiar y la escuela: la casa, el barrio, los compañeros, los lugares que nos identifican. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos que el DIBUJO de nuestro ENTORNO FAMILIAR y la ESCUELA es una EXPRESIÓN IDENTITARIA: muestra quiénes somos y de dónde venimos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un dibujo de su entorno (familia y escuela) y lo presenta explicando qué lo identifica. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Qué de mi entorno representé? ¿Por qué me identifica? Valoramos el dibujo como expresión de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora su entorno familiar y escolar y lo expresa con identidad en el dibujo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el dibujo del entorno familiar y la escuela como expresión identitaria.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Dibuja su entorno familiar y escolar como expresión de su identidad.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Dibujo mi entorno','El dibujo del entorno familiar y escolar como expresión identitaria.','cultural',4,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "La luz y la sombra" ─────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=1 AND titulo='La luz y la sombra';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Observamos cómo la luz crea sombras en los objetos y dibujamos un objeto simple aplicando una zona iluminada y una zona en sombra. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el CONCEPTO y la APLICACIÓN de la LUZ y la SOMBRA y cómo dan volumen y realismo a un dibujo. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante dibuja un objeto (una fruta, una vasija) aplicando luz y sombra para darle volumen, y lo presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Logré dar volumen con la luz y la sombra? Valoramos la observación y la técnica para representar el volumen. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora la observación y la técnica para representar el volumen con la luz y la sombra.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el concepto y la aplicación de la luz y la sombra para dar volumen.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Dibuja un objeto aplicando luz y sombra para darle volumen.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La luz y la sombra','Concepto y aplicación de la luz y la sombra para dar volumen a un dibujo.','investigativa',4,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Escuadras y compás" ─────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=2 AND titulo='Escuadras y compás';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Con escuadras trazamos líneas horizontales, verticales e inclinadas, con el compás dibujamos círculos y diseños, y practicamos la caligrafía. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el manejo de las ESCUADRAS (líneas en distintas direcciones) y del COMPÁS (el círculo y sus diseños) y la CALIGRAFÍA III. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un diseño geométrico combinando líneas con escuadras y círculos con el compás, con prolijidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Manejé bien las escuadras y el compás? Valoramos la precisión y la prolijidad en el dibujo técnico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Demuestra precisión y prolijidad en el manejo de los instrumentos geométricos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el manejo de las escuadras y del compás y el trazado del círculo y sus diseños.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea un diseño geométrico con escuadras y compás con prolijidad.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Escuadras y compás','Manejo de escuadras y compás (líneas, círculo y diseños) y caligrafía III con un diseño geométrico.','investigativa',4,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Compongo con colores" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=2 AND titulo='Composiciones con colores primarios y secundarios';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Pintamos con témperas sobre cartulina aplicando colores primarios y secundarios en una composición, cuidando la combinación. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos la APLICACIÓN de los COLORES PRIMARIOS y SECUNDARIOS en COMPOSICIONES PICTÓRICAS y la pintura con témperas sobre cartulina. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una composición pictórica con témperas sobre cartulina aplicando colores primarios y secundarios, y la presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Combiné bien los colores? ¿Cómo quedó mi composición? Valoramos el uso del color en la pintura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora el uso del color como recurso expresivo en la pintura.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce la aplicación de los colores primarios y secundarios en composiciones pictóricas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea una composición pictórica con témperas aplicando colores primarios y secundarios.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Compongo con colores','Aplicación de colores primarios y secundarios en composiciones con témperas sobre cartulina.','creativa',4,'basicos','bs_10_30',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Pinto con plantillas" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=2 AND titulo='Pintura con plantillas (técnica cepillo)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Recortamos una plantilla, la apoyamos sobre el papel y, con un cepillo o cepillo de dientes, salpicamos pintura para revelar la figura. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos la PINTURA con PLANTILLAS (TÉCNICA CEPILLO): cómo aplicar el color con cepillo sobre una plantilla para crear figuras. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una obra con plantilla y técnica cepillo (una silueta, una hoja, una estrella) y la presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Quedó nítida la figura? ¿Controlé la pintura? Valoramos la experimentación con nuevas técnicas pictóricas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Disfruta de experimentar y valora las nuevas técnicas pictóricas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce la pintura con plantillas (técnica cepillo) como técnica pictórica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea una obra aplicando la pintura con plantillas y técnica cepillo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Pinto con plantillas','Pintura con plantillas (técnica cepillo) con la creación de una obra.','creativa',4,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Modelo flora y fauna" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=3 AND titulo='Escultura y modelado de flora y fauna';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Construimos esculturas con papel y otros materiales y modelamos en plastilina o arcilla la flora y fauna de nuestro contexto. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos la ESCULTURA con PAPEL y el MODELADO en PLASTILINA o ARCILLA de la FLORA y FAUNA del contexto donde vivo. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante modela una planta o animal de su contexto y, en grupo, arman un diorama de la flora y fauna local. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Representé bien la flora y fauna de mi lugar? Valoramos el arte como forma de conocer y cuidar la naturaleza local. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora el arte como forma de conocer y cuidar la flora y fauna de su contexto.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce la escultura con papel y el modelado de la flora y fauna del contexto.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Modela una planta o animal de su contexto en plastilina, arcilla o papel.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Modelo flora y fauna','Escultura con papel y modelado de la flora y fauna del contexto en un diorama.','productiva',4,'naturales','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "El collage" ─────────────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=3 AND titulo='El collage';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Recortamos papeles, revistas, telas y otros materiales y los pegamos combinándolos para formar una imagen (collage). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el COLLAGE: las COMPOSICIONES ARTÍSTICAS que se crean pegando y combinando distintos materiales. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un collage sobre un tema (la naturaleza, mi comunidad) y lo presenta explicando qué materiales usó. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Cómo combiné los materiales? ¿Qué expresa mi collage? Valoramos la creatividad al combinar materiales diversos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Demuestra creatividad al combinar materiales diversos en una obra.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el collage como composición artística que combina distintos materiales.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea un collage sobre un tema combinando distintos materiales.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'El collage','Composiciones artísticas a través del collage combinando distintos materiales.','creativa',4,'naturales','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Formas volumétricas y reciclaje" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=3 AND titulo='Formas volumétricas y reciclaje';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Recortamos y armamos formas volumétricas (cubos, conos, cilindros) con papel y material reciclable, doblando y pegando. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el RECORTADO y ARMADO de FORMAS VOLUMÉTRICAS y las MANUALIDADES con MATERIAL RECICLABLE, cuidando el ambiente. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante arma una forma volumétrica o un objeto con material reciclable y lo presenta, contando qué reutilizó. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Logré armar la forma? ¿Reutilicé materiales? Valoramos la creatividad y el cuidado del ambiente con el reciclaje. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora la creatividad y el cuidado del ambiente con el reciclaje.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el recortado y armado de formas volumétricas y las manualidades con material reciclable.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Arma una forma volumétrica u objeto con material reciclable.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Formas volumétricas y reciclaje','Recortado y armado de formas volumétricas y manualidades con material reciclable.','productiva',4,'naturales','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Artes Plásticas y Visuales 3°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Artes Plásticas y Visuales' AND c.grado='3°';

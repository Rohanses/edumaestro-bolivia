-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2ae — Primaria · Artes Plásticas y Visuales · 1° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Artes Plásticas y Visuales','1°',1,1,'Desarrollamos la coordinación ojo-mano y la expresión gráfica mediante la psicomotricidad, el garabato, el punto y la línea y el dibujo de la familia, para expresar nuestras ideas con creatividad.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','1°',1,1,'Practicamos el trazo a mano alzada, el garabato y las composiciones con el punto y la línea, y dibujamos a nuestra familia desde nuestros saberes.',2,ARRAY['Educación artística y visual'],'Variante B.'),
('Primaria','Artes Plásticas y Visuales','1°',2,1,'Desarrollamos el dibujo técnico y la percepción del color mediante el trazado de líneas con la regla, la percepción del tono y el color y las técnicas de pintura, para crear obras artísticas.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','1°',2,1,'Trazamos líneas con la regla, percibimos el tono y el color y pintamos con sorbete y al dedo creando composiciones de simetría y asimetría.',2,ARRAY['Educación artística y visual'],'Variante B.'),
('Primaria','Artes Plásticas y Visuales','1°',3,1,'Desarrollamos la expresión tridimensional y la creatividad mediante la escultura en materiales blandos y las manualidades con materiales en desuso, para crear obras valorando el reciclaje.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','1°',3,1,'Creamos elementos tridimensionales con materiales blandos y manualidades con materiales en desuso, valorando la creatividad y el cuidado del ambiente.',2,ARRAY['Educación artística y visual'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Artes Plásticas y Visuales','1°',1,'El garabato y la psicomotricidad','Dibujo artístico: psicomotricidad (trazo a mano alzada). El arte del garabato como primera expresión gráfica.',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','1°',1,'El punto y la línea','El punto y la línea. Composiciones artísticas con el punto y la línea.',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','1°',1,'Dibujo de la familia','Dibujo de la familia como expresión de identidad y afectos desde los conocimientos previos.',3,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','1°',2,'Líneas con la regla','Dibujo técnico: trazado de líneas rectas, curvas y onduladas en dirección horizontal, vertical o inclinada (uso de la regla recta). Diseños creativos con diferentes tipos de líneas. Caligrafía I.',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','1°',2,'Percepción del tono y el color','Pintura: percepción del tono y color (negro-blanco, amarillo-verde, azul-rojo, entre otros).',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','1°',2,'Pintura con sorbete, simetría y asimetría','Pintura con sorbete (bombilla). Composiciones de simetría y asimetría (pintura al dedo u otros propios del contexto).',3,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','1°',3,'Escultura en materiales blandos','Escultura: primeras creaciones tridimensionales en materiales blandos (plastilina, masa, greda y otros) de acuerdo al contexto.',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','1°',3,'Manualidades con materiales en desuso','Manualidades con materiales en desuso representando animales domésticos o salvajes.',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','1°',3,'Decoraciones con papel','Decoraciones con papel, moldes ilustrados o impresos recortados.',3,3,'Educación artística y visual','');

-- ── T1 SEQ 1 · "Mis primeros trazos: el garabato" ───────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1 AND titulo='El garabato y la psicomotricidad';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Hacemos ejercicios de trazo a mano alzada (líneas, círculos, garabatos libres) moviendo la mano con soltura y llenando la hoja sin miedo. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos que la PSICOMOTRICIDAD (el TRAZO a MANO ALZADA) y el ARTE del GARABATO son la primera forma de expresarnos dibujando. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un dibujo libre de garabatos coordinando ojo y mano, y le pone un título o cuenta qué representa. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Moví mi mano con soltura? ¿Disfruté dibujar? Valoramos el garabato como nuestra primera expresión artística. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Disfruta de dibujar y valora el garabato como su primera expresión artística.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce la psicomotricidad (trazo a mano alzada) y el arte del garabato como expresión gráfica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Realiza trazos a mano alzada y crea un dibujo libre de garabatos coordinando ojo y mano.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Mis primeros trazos: el garabato','Psicomotricidad (trazo a mano alzada) y el arte del garabato con un dibujo libre.','creativa',4,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "El punto y la línea" ────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1 AND titulo='El punto y la línea';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Dibujamos con puntos y líneas: hacemos muchos puntos, líneas finas y gruesas, y vemos cómo juntos forman figuras y texturas. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos que el PUNTO y la LÍNEA son los elementos básicos del dibujo y que con ellos hacemos COMPOSICIONES ARTÍSTICAS. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una composición artística usando solo puntos y líneas, y la comparte explicando qué formó. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Qué pude formar con puntos y líneas? Valoramos los elementos básicos del dibujo y nuestra creatividad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora los elementos básicos del dibujo y demuestra creatividad al componer.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el punto y la línea como elementos básicos del dibujo y la composición artística.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea una composición artística usando el punto y la línea.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'El punto y la línea','Los elementos básicos del dibujo (punto y línea) con una composición artística.','creativa',4,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Dibujo a mi familia" ────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=1 AND titulo='Dibujo de la familia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Observamos cómo es nuestra familia (cuántos son, cómo se ven) y hacemos un boceto a mano alzada de sus integrantes. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos que el DIBUJO de la FAMILIA es una forma de expresar quiénes somos y a quiénes queremos, desde nuestros saberes. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante dibuja y colorea a su familia y la presenta al curso, diciendo quién es cada integrante. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Cómo representé a mi familia? ¿Qué siento por ella? Valoramos el dibujo como expresión de nuestra identidad y afectos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora a su familia y la expresa con afecto a través del dibujo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el dibujo de la familia como expresión de identidad y afectos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Dibuja y colorea a su familia y la presenta al curso.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Dibujo a mi familia','El dibujo de la familia como expresión de identidad y afectos.','cultural',4,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Líneas con la regla" ────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2 AND titulo='Líneas con la regla';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Con la regla recta trazamos líneas rectas, curvas y onduladas en dirección horizontal, vertical e inclinada, y practicamos la caligrafía. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el DIBUJO TÉCNICO con la REGLA RECTA: tipos de líneas (rectas, curvas, onduladas) y sus direcciones, y la CALIGRAFÍA I. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un diseño con diferentes tipos de líneas usando la regla recta, cuidando la prolijidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Usé bien la regla? ¿Mis líneas quedaron prolijas? Valoramos el dibujo técnico y el cuidado en el trazo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Demuestra cuidado y prolijidad al trabajar con el dibujo técnico.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce los tipos de líneas y el uso de la regla recta en el dibujo técnico.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Traza líneas con la regla recta y crea un diseño con diferentes tipos de líneas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Líneas con la regla','Dibujo técnico: tipos de líneas con la regla recta y caligrafía I con un diseño lineal.','creativa',4,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Tonos y colores" ────────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2 AND titulo='Percepción del tono y el color';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Exploramos colores y tonos (negro-blanco, amarillo-verde, azul-rojo) y los comparamos: cuál es más claro, más oscuro o más vivo. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos la PERCEPCIÓN del TONO y el COLOR y a distinguir y nombrar distintos colores y sus tonos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una tabla o dibujo con varios colores y tonos, ordenándolos del más claro al más oscuro. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Distingo los tonos y colores? ¿Cuáles me gustan? Valoramos el color como un recurso para expresar y embellecer. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora el color como recurso para expresar y embellecer sus obras.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce y distingue el tono y el color (claro/oscuro, vivo/apagado).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea una composición ordenando colores y tonos del más claro al más oscuro.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Tonos y colores','Percepción del tono y el color con una composición ordenada de colores y tonos.','investigativa',4,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Pinto con sorbete y al dedo" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=2 AND titulo='Pintura con sorbete, simetría y asimetría';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Pintamos soplando gotas con sorbete (bombilla) y pintamos al dedo, creando formas iguales a ambos lados (simetría) o diferentes (asimetría). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos las técnicas de PINTURA con SORBETE y al DEDO y las COMPOSICIONES de SIMETRÍA y ASIMETRÍA. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una pintura con sorbete o al dedo, jugando con la simetría o la asimetría, y la presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Cómo quedó mi pintura? ¿Es simétrica o asimétrica? Valoramos la experimentación y la creatividad con la pintura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Disfruta de experimentar y demuestra creatividad con las técnicas de pintura.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce las técnicas de pintura con sorbete y al dedo y la simetría y asimetría.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea una pintura con sorbete o al dedo aplicando simetría o asimetría.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Pinto con sorbete y al dedo','Técnicas de pintura con sorbete y al dedo y composiciones de simetría y asimetría.','creativa',4,'naturales','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Modelo con masa y plastilina" ───────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3 AND titulo='Escultura en materiales blandos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Amasamos y modelamos plastilina, masa o greda haciendo bolitas, churros y formas, y construimos un objeto sencillo en tres dimensiones. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos la ESCULTURA: las primeras CREACIONES TRIDIMENSIONALES en MATERIALES BLANDOS (plastilina, masa, greda) según nuestro contexto. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante modela una pequeña escultura (un animal, una fruta, un personaje) y la presenta al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Cómo quedó mi escultura? ¿Tiene volumen? Valoramos la expresión en tres dimensiones y el trabajo con las manos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Disfruta del trabajo con las manos y valora la expresión tridimensional.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce la escultura como creación tridimensional en materiales blandos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Modela una escultura sencilla en materiales blandos (plastilina, masa o greda).','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Modelo con masa y plastilina','Primeras creaciones tridimensionales en materiales blandos (plastilina, masa, greda).','productiva',4,'naturales','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Animales con materiales en desuso" ──────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3 AND titulo='Manualidades con materiales en desuso';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Reunimos materiales en desuso (tapas, cajas, rollos, botellas) y los combinamos para representar un animal doméstico o salvaje. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos a hacer MANUALIDADES con MATERIALES en DESUSO representando ANIMALES, reutilizando y cuidando el ambiente. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante construye un animal con materiales en desuso y lo presenta, contando qué materiales reutilizó. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Qué materiales reutilicé? ¿Cómo quedó mi animal? Valoramos la creatividad y el cuidado del ambiente al reusar materiales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora la creatividad y el cuidado del ambiente al reutilizar materiales.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce las manualidades con materiales en desuso como expresión creativa y reúso.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Construye un animal con materiales en desuso y lo presenta.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Animales con materiales en desuso','Manualidades con materiales en desuso representando animales domésticos o salvajes.','productiva',4,'naturales','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Decoro con papel" ───────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='1°' AND trimestre=3 AND titulo='Decoraciones con papel';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Recortamos papel, moldes ilustrados o figuras impresas y los pegamos para decorar una hoja, una tarjeta o el aula. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos a hacer DECORACIONES con PAPEL, MOLDES ILUSTRADOS o impresos RECORTADOS, cuidando el recortado y el pegado. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una decoración con papel recortado (una tarjeta, un adorno) y la presenta al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Recorté y pegué con cuidado? ¿Cómo quedó mi decoración? Valoramos la prolijidad y la creatividad en las manualidades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Demuestra prolijidad y creatividad al hacer decoraciones con papel.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce las decoraciones con papel y moldes recortados como técnica de manualidades.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea una decoración con papel, moldes ilustrados o impresos recortados.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Decoro con papel','Decoraciones con papel, moldes ilustrados o impresos recortados.','creativa',4,'basicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Artes Plásticas y Visuales 1°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Artes Plásticas y Visuales' AND c.grado='1°';

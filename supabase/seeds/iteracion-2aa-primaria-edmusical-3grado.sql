-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2aa — Primaria · Educación Musical · 3° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Educación Musical','3°',1,1,'Desarrollamos la técnica vocal y la sensibilidad auditiva mediante la educación de la voz, la entonación de himnos y cantos corales tradicionales y las cualidades del sonido, para fortalecer la identidad cultural.',1,ARRAY['Educación musical y artística'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Musical','3°',1,1,'Practicamos la educación de la voz, la entonación de himnos y marchas y los cantos corales tradicionales, reconociendo la altura, el timbre, la intensidad y la duración del sonido.',2,ARRAY['Educación musical y artística'],'Variante B.'),
('Primaria','Educación Musical','3°',2,1,'Desarrollamos la expresión musical mediante el coro con valores de convivencia, la rítmica en la melodía y los instrumentos de viento, para interpretar y crear música con sentido comunitario.',1,ARRAY['Educación musical y artística'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Musical','3°',2,1,'Practicamos canciones y coro con valores de convivencia, recreaciones rítmicas con el cuerpo y la interpretación de instrumentos de viento del contexto.',2,ARRAY['Educación musical y artística'],'Variante B.'),
('Primaria','Educación Musical','3°',3,1,'Desarrollamos la lectoescritura musical y la valoración cultural mediante la escritura musical, las danzas tradicionales de Bolivia y el ensamble de coro instrumental, para fortalecer la identidad y la expresión.',1,ARRAY['Educación musical y artística'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Musical','3°',3,1,'Usamos la escritura musical, ejecutamos movimientos de danzas tradicionales de Bolivia y participamos en el ensamble de coro instrumental, valorando nuestra cultura.',2,ARRAY['Educación musical y artística'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Educación Musical','3°',1,'Educación de la voz y entonación','Educación de la voz (inspiración, espiración). Entonación de himnos, marchas y canciones del contexto en castellano y lengua originaria (según calendario cívico, en 1er, 2do y 3er trimestre).',1,3,'Educación musical y artística',''),
('Primaria','Educación Musical','3°',1,'Cantos corales tradicionales','Cantos corales de canciones tradicionales culturales de acuerdo a la región (en castellano y lengua originaria). Valoración de la música tradicional.',2,3,'Educación musical y artística',''),
('Primaria','Educación Musical','3°',1,'Cualidades del sonido: altura, timbre, intensidad y duración','Cualidades del sonido: la altura (agudo/grave), el timbre, la intensidad (fuerte/suave) y la duración (corto/largo).',3,3,'Educación musical y artística',''),
('Primaria','Educación Musical','3°',2,'Coro con valores de convivencia','Canciones y coro infantil con mensajes que reproduzcan valores de convivencia armónica. La música como medio para promover la convivencia.',1,3,'Educación musical y artística',''),
('Primaria','Educación Musical','3°',2,'Rítmica en la melodía y con el cuerpo','La rítmica en la melodía y las recreaciones rítmicas con nuestro cuerpo (percusión corporal).',2,3,'Educación musical y artística',''),
('Primaria','Educación Musical','3°',2,'Instrumentos de viento del contexto','Instrumentos de viento: su interpretación y su clasificación general, y los típicos de la región.',3,3,'Educación musical y artística',''),
('Primaria','Educación Musical','3°',3,'Escritura musical: notas, figuras y valores','Uso de la escritura musical: notas, figuras y valores musicales. Lectura y escritura de ritmos sencillos.',1,3,'Educación musical y artística',''),
('Primaria','Educación Musical','3°',3,'Danzas tradicionales de Bolivia','Movimientos básicos en danzas tradicionales de Bolivia y sus características. Historia de las danzas tradicionales de Bolivia.',2,3,'Educación musical y artística',''),
('Primaria','Educación Musical','3°',3,'Ensamble de coro instrumental','Ensamble de coro con acompañamiento instrumental: interpretación coordinada de canto e instrumentos.',3,3,'Educación musical y artística','');

-- ── T1 SEQ 1 · "Cuido y educo mi voz" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1 AND titulo='Educación de la voz y entonación';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Hacemos ejercicios de inspiración y espiración y de cuidado de la voz, y entonamos himnos, marchas y canciones del calendario cívico. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Aprendemos la EDUCACIÓN DE LA VOZ (INSPIRACIÓN y ESPIRACIÓN) y la ENTONACIÓN de himnos, marchas y canciones en castellano y lengua originaria. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','El curso ensaya y entona con buena voz un himno o canción del calendario cívico, cuidando la respiración y la afinación. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Cuidé mi voz al cantar? ¿Entoné bien? Valoramos el cuidado de la voz y la entonación en el canto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Cuida su voz y valora la entonación correcta en el canto.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce la educación de la voz (inspiración, espiración) y la entonación de himnos y canciones.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Aplica ejercicios de voz y entona un himno o canción con buena respiración y afinación.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Cuido y educo mi voz','Educación de la voz y entonación de himnos y canciones del calendario cívico.','cultural',4,'básicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "Coro de mi región" ──────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1 AND titulo='Cantos corales tradicionales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Cantamos en coro canciones tradicionales de nuestra región, en castellano y lengua originaria, escuchándonos para sonar juntos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Conocemos los CANTOS CORALES de CANCIONES TRADICIONALES de nuestra región y el valor de cantarlas en comunidad y en lengua originaria. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','El curso prepara y presenta en coro una canción tradicional de la región, cuidando la afinación y la unión del grupo. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Cómo sonó nuestro coro? ¿Qué canción de mi región aprendí? Valoramos la música tradicional como identidad y el canto en comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora las canciones tradicionales de su región y el canto en comunidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce los cantos corales de canciones tradicionales de su región.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Canta en coro una canción tradicional de su región cuidando la afinación.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Coro de mi región','Interpretación coral de canciones tradicionales de la región con una presentación grupal.','cultural',4,'básicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Agudo, grave y el color del sonido" ─────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=1 AND titulo='Cualidades del sonido: altura, timbre, intensidad y duración';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Jugamos a producir y reconocer sonidos agudos y graves, fuertes y suaves, cortos y largos, y a identificar de qué instrumento o voz provienen (timbre). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Aprendemos las CUALIDADES del SONIDO: la ALTURA (agudo/grave), el TIMBRE (el color o quién lo produce), la INTENSIDAD y la DURACIÓN. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupos, los estudiantes crean un juego de adivinanzas de sonidos (¿agudo o grave? ¿qué instrumento?) para el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Distingo las cualidades del sonido? ¿Reconozco el timbre? Valoramos la escucha atenta y el análisis del sonido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora la escucha atenta y el análisis de las cualidades del sonido.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce la altura, el timbre, la intensidad y la duración como cualidades del sonido.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Identifica y crea un juego con las cualidades del sonido (altura, timbre, intensidad, duración).','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Agudo, grave y el color del sonido','Reconocimiento de las cualidades del sonido (altura, timbre, intensidad, duración) con un juego de adivinanzas sonoras.','investigativa',4,'básicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Cantamos por la convivencia" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2 AND titulo='Coro con valores de convivencia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Aprendemos y cantamos en coro canciones cuyos mensajes promueven el respeto, la amistad y la convivencia armónica. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Reconocemos cómo las CANCIONES y el CORO pueden transmitir VALORES de CONVIVENCIA ARMÓNICA y mensajes positivos para la comunidad. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupo, los estudiantes eligen o adaptan una canción con un mensaje de convivencia y la presentan en coro al curso o la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Qué valor transmite nuestra canción? ¿Cómo cantamos juntos? Valoramos la música como medio para promover la convivencia y los valores. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora la música como medio para promover la convivencia armónica y los buenos valores.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce cómo las canciones y el coro transmiten valores de convivencia armónica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Interpreta en coro una canción con un mensaje de convivencia y la presenta.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Cantamos por la convivencia','Interpretación coral de canciones con mensajes de convivencia armónica en una presentación.','cultural',4,'básicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Mi cuerpo es percusión" ─────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2 AND titulo='Rítmica en la melodía y con el cuerpo';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Acompañamos melodías con percusión corporal (palmas, chasquidos, pisadas, golpes en el pecho) siguiendo la rítmica de la canción. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Reconocemos la RÍTMICA en la MELODÍA y las RECREACIONES RÍTMICAS con el CUERPO (percusión corporal) como forma de hacer música. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupos, los estudiantes crean una secuencia de percusión corporal para acompañar una melodía y la presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Seguí la rítmica con mi cuerpo? ¿Cómo sonó el grupo? Valoramos la creatividad y la coordinación en la percusión corporal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Disfruta y coopera en la creación rítmica con el cuerpo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce la rítmica en la melodía y la recreación rítmica con el cuerpo (percusión corporal).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Crea y ejecuta una secuencia de percusión corporal para acompañar una melodía.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Mi cuerpo es percusión','Recreaciones rítmicas con percusión corporal para acompañar una melodía.','creativa',4,'básicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Instrumentos de viento" ─────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=2 AND titulo='Instrumentos de viento del contexto';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Escuchamos y, si es posible, probamos instrumentos de viento del contexto (quena, zampoña, flauta, pinquillo) e imitamos su sonido con la voz. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Conocemos los INSTRUMENTOS DE VIENTO, su CLASIFICACIÓN general y los TÍPICOS de nuestra REGIÓN, y cómo producen el sonido al soplar. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupos, los estudiantes investigan un instrumento de viento típico de su región y lo presentan (imagen, sonido, de dónde viene). (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Qué instrumento de viento conocí? ¿Por qué es importante en mi región? Valoramos los instrumentos de viento de nuestra cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora los instrumentos de viento típicos de su región como parte de su cultura.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce los instrumentos de viento, su clasificación general y los típicos de su región.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Investiga y presenta un instrumento de viento típico de su región.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Instrumentos de viento','Estudio de los instrumentos de viento del contexto con la investigación de uno típico de la región.','cultural',4,'básicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Escribo música: notas y figuras" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3 AND titulo='Escritura musical: notas, figuras y valores';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Escribimos en el pentagrama notas y figuras (redonda, blanca, negra, corchea) y leemos ritmos sencillos con palmas. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Aprendemos el USO de la ESCRITURA MUSICAL: las NOTAS, las FIGURAS y sus VALORES (duración), para leer y escribir ritmos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','Cada estudiante escribe un ritmo sencillo con notas y figuras en el pentagrama y lo interpreta con palmas o un instrumento. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Pude escribir y leer un ritmo? ¿Para qué sirve la escritura musical? Valoramos la lectoescritura musical como herramienta para crear y compartir música. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora la escritura musical y demuestra cuidado y orden al escribir notas y figuras.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce las notas, las figuras y sus valores en la escritura musical.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Escribe e interpreta un ritmo sencillo con notas y figuras en el pentagrama.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Escribo música: notas y figuras','Uso de la escritura musical (notas, figuras y valores) escribiendo e interpretando un ritmo sencillo.','investigativa',4,'básicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Danzas de mi Bolivia" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3 AND titulo='Danzas tradicionales de Bolivia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Aprendemos los movimientos básicos de una danza tradicional de Bolivia y la bailamos al ritmo de su música. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Conocemos los MOVIMIENTOS BÁSICOS y las CARACTERÍSTICAS de las DANZAS TRADICIONALES de Bolivia y un poco de su HISTORIA y significado. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupos, los estudiantes preparan y presentan una danza tradicional sencilla, contando de qué región es y qué representa. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Qué danza aprendí? ¿Qué representa? Valoramos las danzas tradicionales de Bolivia como parte de nuestra identidad cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora las danzas tradicionales de Bolivia como parte de su identidad cultural.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce los movimientos básicos, las características y la historia de las danzas tradicionales de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Ejecuta y presenta una danza tradicional sencilla de Bolivia explicando su origen.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Danzas de mi Bolivia','Práctica de los movimientos de una danza tradicional de Bolivia con una presentación grupal.','cultural',4,'básicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Coro e instrumentos en ensamble" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='3°' AND trimestre=3 AND titulo='Ensamble de coro instrumental';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Unimos el coro y los instrumentos (rítmicos y melódicos) para interpretar juntos una canción, escuchándonos y siguiendo al director. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Conocemos el ENSAMBLE de CORO con ACOMPAÑAMIENTO INSTRUMENTAL: cómo el canto y los instrumentos se coordinan para sonar como un solo conjunto. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','El curso prepara y presenta una canción en ensamble (coro + instrumentos) en un acto o ante otro curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Cómo sonó el ensamble? ¿Nos escuchamos y coordinamos? Valoramos el trabajo en comunidad y la unión del canto y los instrumentos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora el trabajo en comunidad y se coordina con el grupo en el ensamble.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce el ensamble de coro con acompañamiento instrumental y su coordinación.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Participa en un ensamble de coro instrumental interpretando una canción ante público.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Coro e instrumentos en ensamble','Ensamble de coro con acompañamiento instrumental con la presentación de una canción ante público.','productiva',4,'básicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Educación Musical 3°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Educación Musical' AND c.grado='3°';

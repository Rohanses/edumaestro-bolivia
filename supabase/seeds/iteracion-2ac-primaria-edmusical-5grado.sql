-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2ac — Primaria · Educación Musical · 5° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Educación Musical','5°',1,1,'Desarrollamos la técnica vocal y la comprensión musical mediante la emisión vocal, los cánones a dos y tres voces y los elementos de la música, para fortalecer la interpretación y la sensibilidad estética.',1,ARRAY['Educación musical y artística'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Musical','5°',1,1,'Practicamos la técnica vocal, los cánones a dos y tres voces y reconocemos la melodía, el ritmo y la armonía como elementos de la música.',2,ARRAY['Educación musical y artística'],'Variante B.'),
('Primaria','Educación Musical','5°',2,1,'Desarrollamos la lectoescritura musical y la conciencia ambiental mediante el coro por la Madre Tierra, la escritura de signos musicales y los ensambles instrumentales, para expresarnos y cuidar la naturaleza.',1,ARRAY['Educación musical y artística'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Musical','5°',2,1,'Cantamos por el cuidado de la Madre Tierra, usamos los signos musicales y participamos en ensambles instrumentales reconociendo la clasificación de los instrumentos.',2,ARRAY['Educación musical y artística'],'Variante B.'),
('Primaria','Educación Musical','5°',3,1,'Desarrollamos la lectura rítmica y la valoración cultural mediante los compases simples, los ritmos y danzas tradicionales de Bolivia y el ensamble instrumental y coro, para fortalecer la identidad y la interpretación.',1,ARRAY['Educación musical y artística'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Musical','5°',3,1,'Leemos compases simples, interpretamos ritmos y danzas tradicionales de Bolivia y participamos en el ensamble instrumental y coro.',2,ARRAY['Educación musical y artística'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Educación Musical','5°',1,'Técnica vocal y entonación','Ejercicios de técnica vocal (relajación, respiración y emisión vocal). Entonación y mensajes de los himnos, marchas y canciones en castellano y lengua originaria (según calendario cívico, en 1er, 2do y 3er trimestre).',1,3,'Educación musical y artística',''),
('Primaria','Educación Musical','5°',1,'Cánones a dos y tres voces','Cánones a dos y tres voces de canciones tradicionales culturales de acuerdo a la región. Canto polifónico coordinado.',2,3,'Educación musical y artística',''),
('Primaria','Educación Musical','5°',1,'Elementos de la música: melodía, ritmo y armonía','Los elementos de la música: la melodía, el ritmo y la armonía, y cómo se combinan en una canción.',3,3,'Educación musical y artística',''),
('Primaria','Educación Musical','5°',2,'Coro por la Madre Tierra','Canciones y coro infantil con mensajes de cuidado y protección a la Madre Tierra (en castellano y lengua originaria). La música como conciencia ambiental.',1,3,'Educación musical y artística',''),
('Primaria','Educación Musical','5°',2,'Escritura de signos musicales y rítmica','Uso de la escritura de los signos musicales. La rítmica en la escritura musical y el canto.',2,3,'Educación musical y artística',''),
('Primaria','Educación Musical','5°',2,'Ensambles instrumentales y clasificación de instrumentos','Ensambles instrumentales (melódicos, rítmicos y armónicos). Clasificación de los instrumentos musicales.',3,3,'Educación musical y artística',''),
('Primaria','Educación Musical','5°',3,'Compases simples: 2/4, 3/4 y 4/4','Compases simples en canciones, ritmo y danza (2/4, 3/4, 4/4). Lectura y marcación del compás.',1,3,'Educación musical y artística',''),
('Primaria','Educación Musical','5°',3,'Ritmos y danzas tradicionales de Bolivia','Lectura musical de ritmos tradicionales de Bolivia. Danzas de Bolivia e instrumentos musicales de las regiones geográficas.',2,3,'Educación musical y artística',''),
('Primaria','Educación Musical','5°',3,'Ensamble instrumental y coro','Ensamble instrumental y coro: interpretación coordinada de instrumentos y canto.',3,3,'Educación musical y artística','');

-- ── T1 SEQ 1 · "Emito mi voz con técnica" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=1 AND titulo='Técnica vocal y entonación';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Hacemos ejercicios de relajación, respiración y emisión vocal (proyectar la voz sin gritar) y entonamos himnos y canciones cívicas. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Aprendemos la TÉCNICA VOCAL (RELAJACIÓN, RESPIRACIÓN, EMISIÓN VOCAL) y los MENSAJES de los himnos, marchas y canciones que entonamos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','El curso ensaya y entona un himno o canción aplicando la emisión vocal correcta, comprendiendo su mensaje, para los actos cívicos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Emití bien mi voz? ¿Comprendí el mensaje? Valoramos el cuidado de la voz y el sentido de lo que cantamos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Cuida su voz y valora el mensaje y la entonación de lo que canta.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce la técnica vocal (relajación, respiración, emisión vocal) y los mensajes de los himnos y canciones.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Aplica la emisión vocal correcta y entona un himno o canción comprendiendo su mensaje.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Emito mi voz con técnica','Técnica vocal (emisión vocal) y entonación de himnos y canciones comprendiendo su mensaje.','cultural',4,'básicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "Tres voces, una canción" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=1 AND titulo='Cánones a dos y tres voces';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Cantamos un canon a dos y luego a tres voces (tres grupos entran en momentos distintos) de una canción tradicional, escuchándonos para no perdernos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Aprendemos los CÁNONES a DOS y TRES VOCES: cómo varios grupos cantan la misma melodía entrando en momentos distintos y suenan en armonía. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','El curso, en tres grupos, prepara y presenta un canon a tres voces de una canción tradicional de la región. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Mantuve mi voz entre las tres? ¿Cómo sonó la armonía? Valoramos la escucha, la coordinación y la riqueza del canto polifónico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Escucha a los demás y se coordina con su grupo en el canto a varias voces.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce los cánones a dos y tres voces y cómo se logra la armonía polifónica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Canta un canon a tres voces manteniendo su parte en coordinación con los demás grupos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Tres voces, una canción','Práctica del canon a dos y tres voces de una canción tradicional con una presentación grupal.','cultural',4,'básicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Melodía, ritmo y armonía" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=1 AND titulo='Elementos de la música: melodía, ritmo y armonía';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Escuchamos una canción e identificamos su melodía (lo que tarareamos), su ritmo (lo que marcamos) y su armonía (el acompañamiento que la sostiene). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Aprendemos los ELEMENTOS de la MÚSICA: la MELODÍA, el RITMO y la ARMONÍA, y cómo se combinan en una canción. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupos, los estudiantes analizan una canción conocida señalando su melodía, su ritmo y su armonía, y lo explican al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Distingo melodía, ritmo y armonía? ¿Cómo se combinan? Valoramos la comprensión de la música para escucharla y crearla mejor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora la comprensión de la música como base para escucharla y crearla con sentido.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce la melodía, el ritmo y la armonía como elementos de la música y su combinación.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Analiza una canción identificando su melodía, su ritmo y su armonía.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Melodía, ritmo y armonía','Reconocimiento de los elementos de la música (melodía, ritmo, armonía) con el análisis de una canción.','investigativa',4,'básicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Cantamos por la Madre Tierra" ───────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=2 AND titulo='Coro por la Madre Tierra';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Aprendemos y cantamos en coro canciones con mensajes de cuidado y protección de la Madre Tierra, en castellano y lengua originaria. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Reconocemos cómo la MÚSICA y el CORO pueden transmitir el CUIDADO y la PROTECCIÓN de la MADRE TIERRA y crear conciencia ambiental. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupo, los estudiantes preparan (o crean la letra de) una canción por la Madre Tierra y la presentan en coro a la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Qué mensaje ambiental transmite nuestra canción? ¿Cómo cuido la Madre Tierra? Valoramos la música como voz por el cuidado de la naturaleza. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Asume la música como voz por el cuidado de la Madre Tierra y la conciencia ambiental.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce cómo la música y el coro transmiten el cuidado y la protección de la Madre Tierra.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Interpreta o crea en coro una canción con un mensaje de cuidado de la Madre Tierra.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Cantamos por la Madre Tierra','Interpretación o creación coral de una canción por el cuidado de la Madre Tierra.','cultural',4,'básicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Los signos de la música" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=2 AND titulo='Escritura de signos musicales y rítmica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Escribimos y leemos signos musicales (notas, figuras, silencios, clave, compás) y los interpretamos con la rítmica en el canto y con palmas. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Aprendemos el USO de los SIGNOS MUSICALES y la RÍTMICA en la ESCRITURA musical y el CANTO, para leer y escribir música con precisión. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','Cada estudiante escribe una pequeña pieza con los signos musicales y la canta o ejecuta respetando su rítmica. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Usé bien los signos musicales? ¿Respeté la rítmica? Valoramos la escritura musical como lenguaje preciso para crear y compartir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora la escritura musical y demuestra precisión y orden al usar los signos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce los signos musicales y la rítmica en la escritura musical y el canto.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Escribe e interpreta una pieza con los signos musicales respetando la rítmica.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Los signos de la música','Uso de los signos musicales y la rítmica en la escritura con la creación de una pieza sencilla.','investigativa',4,'básicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Tocamos en ensamble" ────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=2 AND titulo='Ensambles instrumentales y clasificación de instrumentos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Tocamos en pequeños ensambles combinando instrumentos rítmicos, melódicos y armónicos para acompañar una canción. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Conocemos los ENSAMBLES INSTRUMENTALES (MELÓDICOS, RÍTMICOS y ARMÓNICOS) y la CLASIFICACIÓN de los INSTRUMENTOS (viento, cuerda, percusión). (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupos, los estudiantes arman un ensamble con instrumentos de distintas familias y acompañan una canción, presentándolo. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Cómo sonó el ensamble? ¿Qué familias de instrumentos usamos? Valoramos la riqueza de combinar instrumentos y el trabajo en conjunto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Coopera en el ensamble y valora la combinación de distintos instrumentos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce los ensambles instrumentales (melódicos, rítmicos, armónicos) y la clasificación de los instrumentos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Participa en un ensamble combinando instrumentos de distintas familias para acompañar una canción.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Tocamos en ensamble','Ensambles instrumentales (melódicos, rítmicos, armónicos) y la clasificación de instrumentos acompañando una canción.','productiva',4,'básicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Marco el compás" ────────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=3 AND titulo='Compases simples: 2/4, 3/4 y 4/4';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Marcamos con palmas y movimientos los compases de 2/4, 3/4 y 4/4 sobre canciones y danzas, sintiendo el acento de cada compás. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Aprendemos los COMPASES SIMPLES (2/4, 3/4, 4/4) en canciones, ritmo y danza, y cómo marcar el compás. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupos, los estudiantes identifican el compás de varias canciones y crean un acompañamiento de palmas marcando ese compás. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Reconocí el compás? ¿Marqué bien el acento? Valoramos el compás como la estructura que organiza el ritmo de la música. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Demuestra atención y precisión al marcar el compás de la música.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce los compases simples (2/4, 3/4, 4/4) y el acento de cada uno.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Identifica el compás de una canción y crea un acompañamiento de palmas marcándolo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Marco el compás','Reconocimiento de los compases simples (2/4, 3/4, 4/4) con un acompañamiento de palmas.','investigativa',4,'básicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Ritmos y danzas de Bolivia" ─────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=3 AND titulo='Ritmos y danzas tradicionales de Bolivia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Leemos y marcamos ritmos tradicionales de Bolivia y bailamos una danza relacionada, identificando los instrumentos de su región. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Conocemos la LECTURA de RITMOS TRADICIONALES de Bolivia y las DANZAS e INSTRUMENTOS de las distintas REGIONES GEOGRÁFICAS del país. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','En grupos, los estudiantes presentan un ritmo y una danza tradicional de una región de Bolivia, señalando sus instrumentos típicos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Qué ritmo y danza de Bolivia aprendí? ¿De qué región? Valoramos la diversidad de ritmos y danzas de nuestro país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora la diversidad de ritmos y danzas de las regiones de Bolivia como riqueza cultural.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce ritmos y danzas tradicionales de Bolivia y los instrumentos de sus regiones geográficas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Lee un ritmo tradicional y presenta una danza de una región de Bolivia con sus instrumentos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Ritmos y danzas de Bolivia','Lectura de ritmos y presentación de danzas tradicionales de las regiones de Bolivia con sus instrumentos.','cultural',4,'básicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Ensamble instrumental y coro" ───────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Musical' AND grado='5°' AND trimestre=3 AND titulo='Ensamble instrumental y coro';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Práctica','Unimos el ensamble instrumental y el coro para interpretar una canción, coordinando entradas, volumen y tiempo bajo la guía del director. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Teoría','Conocemos el ENSAMBLE INSTRUMENTAL y CORO como la unión coordinada de instrumentos y voces para una interpretación común. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Producción','El curso prepara y presenta una canción en ensamble instrumental y coro en un acto cívico o festival escolar. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Educación Musical','Valoración','Reflexionamos: ¿Cómo se unieron las voces y los instrumentos? ¿Nos coordinamos? Valoramos el trabajo en comunidad y la interpretación conjunta. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SER','Valora el trabajo en comunidad y se coordina con el conjunto en el ensamble instrumental y coro.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','SABER','Reconoce el ensamble instrumental y coro como la unión coordinada de instrumentos y voces.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Primaria','Educación Musical','HACER','Participa en un ensamble instrumental y coro interpretando una canción ante público.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Ensamble instrumental y coro','Ensamble instrumental y coro con la presentación de una canción ante público.','productiva',4,'básicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Educación Musical 5°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Educación Musical' AND c.grado='5°';

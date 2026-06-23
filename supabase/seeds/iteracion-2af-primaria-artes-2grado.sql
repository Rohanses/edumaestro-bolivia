-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2af — Primaria · Artes Plásticas y Visuales · 2° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria','Artes Plásticas y Visuales','2°',1,1,'Desarrollamos la expresión gráfica y el dibujo técnico mediante el dibujo del paisaje natural, el dibujo de animales del contexto y el trazado de figuras geométricas con diseños de los pueblos, para representar nuestro entorno con creatividad.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','2°',1,1,'Dibujamos paisajes y animales del contexto y trazamos figuras geométricas con la regla recta creando diseños decorativos de los pueblos.',2,ARRAY['Educación artística y visual'],'Variante B.'),
('Primaria','Artes Plásticas y Visuales','2°',2,1,'Desarrollamos la caligrafía y las técnicas pictóricas mediante la caligrafía, la pintura con lápices, témperas y acrílicos y los colores primarios y secundarios, para crear obras coloridas.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','2°',2,1,'Practicamos la caligrafía y las técnicas pictóricas reconociendo y aplicando los colores primarios y secundarios.',2,ARRAY['Educación artística y visual'],'Variante B.'),
('Primaria','Artes Plásticas y Visuales','2°',3,1,'Desarrollamos la expresión tridimensional y las manualidades mediante el modelado de animales, el origami y el trenzado con fibras, para crear obras valorando los saberes y el reciclaje.',1,ARRAY['Educación artística y visual'],'Fuente: Programas de Estudio Primaria.'),
('Primaria','Artes Plásticas y Visuales','2°',3,1,'Modelamos animales, hacemos origami y trenzamos fibras vegetales o materiales reciclables, valorando la creatividad y los saberes propios.',2,ARRAY['Educación artística y visual'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria','Artes Plásticas y Visuales','2°',1,'Dibujo del paisaje natural','Dibujo artístico: dibujo creativo e imaginativo inspirado desde la observación del paisaje natural.',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','2°',1,'Dibujo de animales del contexto','Dibujo infantil bidimensional de animales domésticos y salvajes del contexto.',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','2°',1,'Figuras geométricas y diseños de los pueblos','Dibujo técnico: trazados de figuras geométricas predefinidas con instrumentos geométricos (regla recta). Diseños geométricos decorativos según las expresiones artísticas de los pueblos.',3,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','2°',2,'Caligrafía II','Caligrafía II: trazado cuidado y prolijo de letras y palabras como expresión gráfica.',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','2°',2,'Técnicas pictóricas: lápices, témperas y acrílicos','Pintura con lápices de color. Pintura al dedo, témperas, acrílicos u otros del contexto.',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','2°',2,'Colores primarios y secundarios','Los colores primarios y secundarios (en castellano y lengua originaria) y su obtención por mezcla.',3,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','2°',3,'Modelado de animales','Escultura: modelado en plastilina, masa, greda u otros materiales del contexto (animales domésticos y salvajes).',1,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','2°',3,'Origami','Manualidades: el origami como recurso expresivo y creativo.',2,3,'Educación artística y visual',''),
('Primaria','Artes Plásticas y Visuales','2°',3,'Trenzado y tejido con fibras','Trenzado o tejido con fibras vegetales, materiales reciclables u otros materiales del contexto.',3,3,'Educación artística y visual','');

-- ── T1 SEQ 1 · "Dibujo el paisaje" ──────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1 AND titulo='Dibujo del paisaje natural';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Observamos un paisaje natural (de la ventana, el patio o una imagen) y lo dibujamos a mano alzada con lo que nos inspira. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el DIBUJO CREATIVO e IMAGINATIVO inspirado desde la OBSERVACIÓN del PAISAJE NATURAL y cómo representar lo que vemos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un dibujo de un paisaje natural, lo colorea y lo presenta al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Observé bien el paisaje? ¿Qué me inspiró? Valoramos la observación de la naturaleza como fuente de creación artística. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora la observación de la naturaleza como fuente de creación artística.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el dibujo creativo e imaginativo inspirado en la observación del paisaje natural.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea un dibujo de un paisaje natural a partir de la observación.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Dibujo el paisaje','Dibujo creativo e imaginativo inspirado en la observación del paisaje natural.','creativa',4,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 2 · "Dibujo animales" ────────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1 AND titulo='Dibujo de animales del contexto';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Observamos animales domésticos y salvajes de nuestro entorno (en imágenes o de memoria) y los dibujamos en el plano, fijándonos en sus formas. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el DIBUJO INFANTIL BIDIMENSIONAL de ANIMALES DOMÉSTICOS y SALVAJES y a clasificarlos según dónde viven. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante dibuja y colorea varios animales del contexto, los clasifica (domésticos/salvajes) y los presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Representé bien las formas? ¿Distinguí los tipos de animales? Valoramos la observación y el respeto por los animales de nuestro entorno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora la observación y el respeto por los animales de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el dibujo bidimensional de animales domésticos y salvajes y su clasificación.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Dibuja y clasifica animales domésticos y salvajes del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Dibujo animales','Dibujo bidimensional de animales domésticos y salvajes del contexto y su clasificación.','creativa',4,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T1 SEQ 3 · "Figuras geométricas de los pueblos" ─────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=1 AND titulo='Figuras geométricas y diseños de los pueblos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Con la regla recta trazamos figuras geométricas (cuadrados, triángulos, rectángulos) y las combinamos imitando diseños decorativos de nuestros pueblos. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el TRAZADO de FIGURAS GEOMÉTRICAS con instrumentos (regla recta) y los DISEÑOS GEOMÉTRICOS DECORATIVOS según las expresiones de los PUEBLOS. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un diseño geométrico decorativo inspirado en su pueblo, usando la regla recta, y lo presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Tracé bien las figuras? ¿Reconocí los diseños de mi pueblo? Valoramos el arte geométrico de nuestras culturas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora el arte geométrico decorativo de los pueblos como herencia cultural.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el trazado de figuras geométricas con la regla y los diseños decorativos de los pueblos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Traza figuras geométricas con la regla y crea un diseño decorativo inspirado en su pueblo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Figuras geométricas de los pueblos','Trazado de figuras geométricas con la regla y diseños decorativos de los pueblos.','cultural',4,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 4 · "Caligrafía II" ──────────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2 AND titulo='Caligrafía II';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Practicamos el trazo cuidado de letras y palabras, cuidando la forma, el tamaño y la separación de las letras. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos la CALIGRAFÍA II como expresión gráfica: el trazo prolijo y armónico de las letras. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante escribe con buena caligrafía una frase o un poema corto y lo decora, presentándolo como una obra. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Mis letras quedaron prolijas y parejas? Valoramos la caligrafía como una forma de cuidar y embellecer la escritura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Demuestra cuidado y dedicación al cuidar y embellecer su escritura.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce la caligrafía como el trazo prolijo y armónico de las letras.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Escribe con buena caligrafía una frase o poema corto y lo presenta como obra.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Caligrafía II','La caligrafía como expresión gráfica con la escritura prolija de una frase o poema.','creativa',4,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 5 · "Pinto con lápices, témperas y acrílicos" ────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2 AND titulo='Técnicas pictóricas: lápices, témperas y acrílicos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Probamos distintas técnicas de pintura: lápices de color, pintura al dedo, témperas y acrílicos, y vemos cómo cubren y se mezclan. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos las TÉCNICAS PICTÓRICAS: la PINTURA con LÁPICES de COLOR, al DEDO, con TÉMPERAS y ACRÍLICOS u otros del contexto. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una pintura eligiendo una técnica (lápices, témperas o acrílicos) y la presenta explicando cuál usó. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Qué técnica me gustó más? ¿Cómo quedó mi pintura? Valoramos la experimentación con las técnicas pictóricas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Disfruta de experimentar y valora las distintas técnicas pictóricas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce las técnicas pictóricas (lápices de color, al dedo, témperas, acrílicos).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea una pintura aplicando una técnica pictórica (lápices, témperas o acrílicos).','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Pinto con lápices, témperas y acrílicos','Técnicas pictóricas (lápices de color, al dedo, témperas, acrílicos) con la creación de una pintura.','creativa',4,'basicos','bs_10_30',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T2 SEQ 6 · "Colores primarios y secundarios" ───────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=2 AND titulo='Colores primarios y secundarios';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Mezclamos los colores primarios (amarillo, azul, rojo) de a dos y descubrimos los secundarios (verde, naranja, violeta). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos los COLORES PRIMARIOS y SECUNDARIOS (en castellano y lengua originaria) y cómo se obtienen los secundarios por mezcla. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un círculo o cuadro de colores mostrando los primarios y los secundarios que obtuvo, con sus nombres. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Qué secundarios obtuve? ¿De qué mezcla? Valoramos el conocimiento de los colores para pintar mejor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora el conocimiento de los colores como recurso para crear y pintar.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce los colores primarios y secundarios y cómo se obtienen por mezcla.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Obtiene colores secundarios por mezcla y crea un cuadro de colores con sus nombres.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Colores primarios y secundarios','Los colores primarios y secundarios y su obtención por mezcla con un cuadro de colores.','investigativa',4,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 7 · "Modelo animales" ────────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3 AND titulo='Modelado de animales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Modelamos con plastilina, masa o greda animales domésticos y salvajes, dándoles volumen y detalles. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el MODELADO en MATERIALES del CONTEXTO (plastilina, masa, greda) de ANIMALES DOMÉSTICOS y SALVAJES, dando forma tridimensional. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante modela un animal del contexto y, con los demás, arma una pequeña granja o zoológico de esculturas. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Logré el volumen y los detalles? Valoramos la expresión tridimensional y el trabajo cuidadoso con las manos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Disfruta del modelado y valora la expresión tridimensional con las manos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el modelado de animales en materiales blandos como expresión tridimensional.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Modela un animal del contexto con plastilina, masa o greda dándole volumen.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Modelo animales','Modelado en materiales blandos de animales domésticos y salvajes del contexto.','productiva',4,'naturales','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 8 · "Origami" ────────────────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3 AND titulo='Origami';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Doblamos papel siguiendo pasos para crear figuras de origami sencillas (un barco, un pajarito, una flor). (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el ORIGAMI como RECURSO EXPRESIVO y CREATIVO: el arte de crear figuras doblando el papel con precisión. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una figura de origami siguiendo los pasos y la presenta o la usa para decorar el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Seguí bien los pasos? ¿Cómo quedó mi figura? Valoramos la precisión, la paciencia y la creatividad en el origami. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Demuestra precisión, paciencia y creatividad al hacer origami.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el origami como recurso expresivo y creativo de doblado de papel.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea una figura de origami siguiendo los pasos de doblado.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Origami','El origami como recurso expresivo y creativo con la creación de una figura.','creativa',4,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── T3 SEQ 9 · "Trenzo y tejo con fibras" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Artes Plásticas y Visuales' AND grado='2°' AND trimestre=3 AND titulo='Trenzado y tejido con fibras';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Práctica','Trenzamos y tejemos con fibras vegetales, lana o materiales reciclables, aprendiendo a cruzar y entrelazar las hebras. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Teoría','Aprendemos el TRENZADO o TEJIDO con FIBRAS VEGETALES, materiales RECICLABLES u otros del contexto, como saber artístico de nuestros pueblos. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea un pequeño trenzado o tejido (una pulsera, un posavasos, un adorno) y lo presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Primaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Pude entrelazar las fibras? ¿Qué creé? Valoramos el trenzado y el tejido como saber artístico de nuestras culturas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SER','Valora el trenzado y el tejido como saber artístico de sus culturas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','SABER','Reconoce el trenzado o tejido con fibras vegetales y materiales reciclables.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Artes Plásticas y Visuales','HACER','Crea un pequeño trenzado o tejido con fibras vegetales o materiales reciclables.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Trenzo y tejo con fibras','Trenzado o tejido con fibras vegetales y materiales reciclables del contexto.','productiva',4,'naturales','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Primaria Artes Plásticas y Visuales 2°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Artes Plásticas y Visuales' AND c.grado='2°';

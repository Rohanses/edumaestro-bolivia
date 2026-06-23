-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dr — Secundaria · Cosmovisiones, Filosofía y Psicología · 5° · T2
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,1,
 'Desarrollamos el razonamiento desde la diversidad lógica mediante el estudio de la lógica dialéctica, la tetraléctica y la lógica trivalente aymara, para razonar desde las cosmovisiones de los pueblos y comprender la pluralidad del pensar.',
 1, ARRAY['Educación científica y tecnológica','Educación intracultural, intercultural y plurilingüe'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,1,
 'Analizamos la lógica dialéctica, la tetraléctica y la lógica trivalente aymara, asociando la lógica trivalente como forma de razonamiento desde la cosmovisión de los pueblos.',
 2, ARRAY['Educación científica y tecnológica','Educación intracultural, intercultural y plurilingüe'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
 'Lógica dialéctica',
 '¿Qué es la dialéctica? Importancia y utilidad. La dialéctica hegeliana (tesis, antítesis y síntesis). La dialéctica materialista (la lucha de clases). Los principios de la lógica dialéctica.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
 'Lógica tetraléctica',
 'Introducción a la lógica tetraléctica: el razonamiento con cuatro valores y su sentido en el pensamiento de los pueblos.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
 'Lógica trivalente aymara',
 'La lógica trivalente: el carácter trivalente de la lógica aymara. La lógica aymara, la probabilidad y la futurología.',
 3, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
 'Lógicas desde las cosmovisiones',
 'Comparación entre la lógica clásica bivalente (verdadero/falso) y la lógica trivalente de los pueblos (que incorpora un tercer valor) como formas de razonar desde las cosmovisiones.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "La lógica dialéctica" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2 AND titulo='Lógica dialéctica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes analizan un cambio o conflicto (un debate, un cambio social) identificando tesis, antítesis y síntesis. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la LÓGICA DIALÉCTICA: la dialéctica HEGELIANA (tesis, antítesis, síntesis), la dialéctica MATERIALISTA (lucha de clases) y los PRINCIPIOS de la dialéctica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes aplican el esquema tesis-antítesis-síntesis a un proceso histórico o social y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿El cambio nace del conflicto de opuestos? Valoramos la dialéctica para entender el movimiento de la realidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la dialéctica como forma de comprender el cambio y el movimiento de la realidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la lógica dialéctica hegeliana y materialista y sus principios.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Aplica el esquema tesis-antítesis-síntesis a un proceso histórico o social.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La lógica dialéctica','La lógica dialéctica (hegeliana y materialista) aplicada a un proceso histórico.','investigativa',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "La lógica tetraléctica" ─────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2 AND titulo='Lógica tetraléctica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes exploran situaciones donde algo no es solo verdadero o falso, sino que admite más matices, abriendo la idea de más valores lógicos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Nos introducimos en la LÓGICA TETRALÉCTICA: el razonamiento con cuatro valores y su sentido en el pensamiento de los pueblos, más allá del verdadero/falso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes proponen ejemplos donde el razonamiento con más de dos valores describe mejor la realidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Todo es solo verdadero o falso? Valoramos formas de razonar que aceptan más matices. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las formas de razonamiento que reconocen matices más allá del verdadero/falso.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la noción de lógica tetraléctica y el razonamiento con varios valores.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Propone ejemplos donde el razonamiento con más de dos valores describe mejor la realidad.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La lógica tetraléctica','La introducción a la lógica tetraléctica y el razonamiento con varios valores.','investigativa',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "La lógica trivalente aymara" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2 AND titulo='Lógica trivalente aymara';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes analizan expresiones del aymara que admiten un valor intermedio (lo posible, lo probable) además de lo verdadero y lo falso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la LÓGICA TRIVALENTE: el carácter TRIVALENTE de la LÓGICA AYMARA y su relación con la PROBABILIDAD y la FUTUROLOGÍA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes ejemplifican el tercer valor de la lógica aymara (lo posible/probable) en enunciados sobre el futuro. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué aporta la lógica aymara al pensamiento universal? Valoramos la lógica trivalente como saber propio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la lógica trivalente aymara como aporte de los pueblos al pensamiento.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el carácter trivalente de la lógica aymara y su relación con la probabilidad.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Ejemplifica el tercer valor de la lógica aymara en enunciados sobre el futuro.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La lógica trivalente aymara','La lógica trivalente aymara, la probabilidad y la futurología con ejemplos.','cultural',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Razonar desde las cosmovisiones" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2 AND titulo='Lógicas desde las cosmovisiones';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes comparan cómo la lógica clásica (verdadero/falso) y la trivalente aymara abordarían un mismo enunciado sobre el futuro o lo posible. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Comparamos la LÓGICA CLÁSICA BIVALENTE y la LÓGICA TRIVALENTE de los pueblos como distintas FORMAS de RAZONAR desde las COSMOVISIONES. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un cuadro comparativo entre la lógica clásica y la trivalente, con ejemplos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Hay una sola forma correcta de razonar? Valoramos la pluralidad de las lógicas desde las cosmovisiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la pluralidad de las formas de razonar desde las cosmovisiones.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las diferencias entre la lógica clásica bivalente y la trivalente de los pueblos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un cuadro comparativo entre la lógica clásica y la trivalente con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Razonar desde las cosmovisiones','La comparación entre la lógica clásica y la trivalente de los pueblos con un cuadro.','cultural',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='5°' AND c.trimestre=2;

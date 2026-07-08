-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Naturales · 5° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Sustancias puras y mezclas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='Sustancias puras y mezclas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'Sustancias puras y mezclas',
      'Las sustancias puras y las mezclas homogéneas y heterogéneas. Métodos sencillos de separación de mezclas con materiales del contexto.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Preparamos mezclas reales: agua con azúcar, agua con arena, agua con aceite. Observamos: ¿en cuál se ven las partes y en cuál no? Probamos separarlas con colador, filtro y reposo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos las SUSTANCIAS PURAS y las MEZCLAS: HOMOGÉNEAS (no se ven las partes, como el agua con azúcar) y HETEROGÉNEAS (se ven, como el agua con arena), y los MÉTODOS de separación (filtrado, decantación, evaporación). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos realizamos un experimento de separación de una mezcla, registramos el método usado y presentamos qué obtuvimos y por qué. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las mezclas y sustancias? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Trabaja con orden, curiosidad y cuidado en el laboratorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Distingue sustancias puras de mezclas homogéneas y heterogéneas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Separa mezclas con métodos apropiados y registra el proceso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Juntar y separar la materia.',
      'Sustancias puras y mezclas homogéneas y heterogéneas, con experimentos de separación.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La erosión del suelo y su prevención
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='La erosión del suelo y su prevención';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'La erosión del suelo y su prevención',
      'La erosión del suelo por acción natural y artificial y sus efectos en la biodiversidad. Los pisos ecológicos, las cuencas y las acciones de reducción de riesgos.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Con dos bandejas de tierra, una con plantas y otra pelada, echamos agua inclinándolas: ¿de cuál se lleva más tierra el agua? Descubrimos cómo las plantas protegen el suelo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos la EROSIÓN del suelo por el agua y el viento (natural) y por la acción humana (tala, sobrepastoreo), sus efectos en la BIODIVERSIDAD y los PISOS ECOLÓGICOS, y las acciones para prevenirla (cobertura vegetal, terrazas). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos elaboramos una maqueta o afiche que muestre suelo protegido y suelo erosionado, con tres acciones de prevención para nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la erosión del suelo? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume el cuidado del suelo como base de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las causas y efectos de la erosión del suelo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Experimenta y propone acciones contra la erosión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El suelo que se va con el agua y el viento.',
      'La erosión del suelo, sus causas y las acciones para prevenirla.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema respiratorio y los daños del cigarrillo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='El sistema respiratorio y los daños del cigarrillo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'El sistema respiratorio y los daños del cigarrillo',
      'El sistema respiratorio: estructura, función y cuidado. Los efectos del cigarrillo y la contaminación del aire en la salud respiratoria.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Medimos nuestra respiración en reposo y después de correr: ¿cuántas veces por minuto? Inflamos un globo (los pulmones) y conversamos qué pasa con el humo del cigarrillo y del transporte. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos el SISTEMA RESPIRATORIO (nariz, tráquea, pulmones), su FUNCIÓN de intercambiar oxígeno, y los DAÑOS del CIGARRILLO y la CONTAMINACIÓN del aire, con las formas de cuidar nuestra respiración. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Cada estudiante elabora un esquema del sistema respiratorio con su función y una campaña breve contra el cigarrillo y por el aire limpio. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el sistema respiratorio? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume el cuidado de su salud respiratoria y rechaza el tabaco.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende la estructura y función del sistema respiratorio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Representa el sistema respiratorio y promueve su cuidado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El aire que da vida.',
      'El sistema respiratorio, su función y los daños del cigarrillo y la contaminación.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los sistemas reproductores y la gestión menstrual digna
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='Los sistemas reproductores y la gestión menstrual digna';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'Los sistemas reproductores y la gestión menstrual digna',
      'Los sistemas reproductores, sus funciones y cuidado. La gestión menstrual digna y la educación integral en sexualidad con respeto y responsabilidad, según la edad.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Conversamos con respeto y confianza sobre los cambios del cuerpo al crecer. Aclaramos dudas frecuentes de forma científica y sin vergüenza, con el acompañamiento de la maestra o maestro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos los SISTEMAS REPRODUCTORES femenino y masculino, sus FUNCIONES y CUIDADO, la GESTIÓN MENSTRUAL DIGNA (higiene, insumos, sin tabúes) y el respeto por el propio cuerpo y el de los demás. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos elaboramos un mural de preguntas y respuestas científicas sobre los cambios del cuerpo y el cuidado, resolviendo mitos con información correcta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los sistemas reproductores y su cuidado? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume el respeto y el cuidado de su cuerpo sin tabúes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los sistemas reproductores y la gestión menstrual digna.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Aplica prácticas de higiene y cuidado con información científica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi cuerpo cambia y lo cuido.',
      'Los sistemas reproductores, su cuidado y la gestión menstrual digna con respeto.',
      'integrada',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La fotosíntesis: proceso e importancia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='La fotosíntesis: proceso e importancia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'La fotosíntesis: proceso e importancia',
      'La fotosíntesis: su proceso e importancia para la vida. El bosque en equilibrio con la biodiversidad de la Madre Tierra y el papel de las plantas como productoras.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Observamos una planta al sol y una en la oscuridad varios días: ¿cuál se mantiene sana? Conversamos de dónde saca la planta su alimento si no come como nosotros. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos la FOTOSÍNTESIS: cómo las plantas, con LUZ solar, agua y dióxido de carbono, fabrican su ALIMENTO y liberan OXÍGENO, siendo las PRODUCTORAS que sostienen la vida y el equilibrio del bosque. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Cada estudiante elabora un esquema de la fotosíntesis con sus ingredientes y productos, y explica por qué las plantas son el pulmón de la Madre Tierra. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la fotosíntesis? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora las plantas como fuente de vida y oxígeno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende el proceso e importancia de la fotosíntesis.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Representa la fotosíntesis y argumenta su importancia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las plantas fabrican vida y aire.',
      'La fotosíntesis, cómo las plantas producen alimento y oxígeno para la Madre Tierra.',
      'investigativa',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Especies en extinción y el cuidado de la biodiversidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='Especies en extinción y el cuidado de la biodiversidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'Especies en extinción y el cuidado de la biodiversidad',
      'La biodiversidad: recuperación y cuidado de especies en extinción. La importancia de proteger la flora y fauna de Bolivia y las acciones de conservación.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Investigamos qué animales o plantas de Bolivia están en peligro (el cóndor, la londra, el paraba, la puya raimondi): ¿por qué desaparecen?, ¿qué perderíamos si ya no existieran? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos la BIODIVERSIDAD y las ESPECIES EN EXTINCIÓN de Bolivia, las CAUSAS (caza, pérdida de hábitat, contaminación) y las ACCIONES de conservación (áreas protegidas, no comprar animales silvestres, cuidar el hábitat). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos elaboramos la ficha de una especie boliviana en peligro con sus causas y acciones de protección, y armamos la galería de la biodiversidad del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las especies en extinción? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume el compromiso de defender la biodiversidad boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las causas de la extinción y las acciones de conservación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Investiga especies en peligro y difunde su protección.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Que no desaparezcan.',
      'Las especies en extinción de Bolivia y las acciones para cuidar la biodiversidad.',
      'investigativa',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

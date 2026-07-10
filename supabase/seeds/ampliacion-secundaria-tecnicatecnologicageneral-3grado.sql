-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Técnica Tecnológica General · 3° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Técnica Tecnológica General, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Actores fundamentales de la economía plural boliviana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=1
      AND titulo='Actores fundamentales de la economía plural boliviana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',1,
      'Actores fundamentales de la economía plural boliviana',
      'Actores de la economía plural (estatal, comunitaria, privada, cooperativa), el Modelo Económico Social Comunitario Productivo (MESCP) y sus principios de diversidad, articulación y sostenibilidad.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos entidades local por actor (YPFB: estatal; tienda: privada; minera: cooperativa; quinua: comunitaria) y registramos los datos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los ACTORES DE LA ECONOMÍA PLURAL: estatal, comunitaria, privada y cooperativa con ejemplos concretos, para comprender el modelo económico boliviano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa local con entidades de cada actor de la economía plural y lo socializamos en clase con participación activa de todos los estudiantes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre la economía plural? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos la economía plural como modelo diverso de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Respeta y valora las diferentes formas de organización económica de las comunidades bolivianas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los actores de la economía plural y los principios del Modelo Económico Social Comunitario Productivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas regionales identificando entidades de cada actor de la economía plural boliviana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuatro actores, una economía: la economía plural de Bolivia.',
      'Analizamos los actores de la economía plural y el modelo económico de Bolivia.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Matriz productiva de Bolivia: sectores primario, secundario y terciario
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=1
      AND titulo='Matriz productiva de Bolivia: sectores primario, secundario y terciario';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',1,
      'Matriz productiva de Bolivia: sectores primario, secundario y terciario',
      'Matriz productiva como organización de la producción económica en sectores primario (agricultura, minería), secundario (industria, manufactura) y terciario (servicios, turismo), con énfasis en hidrocarburos, minería y agricultura.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos productos local por sector (soya: primario; textiles: secundario; turismo: terciario) y registramos los datos en un mapa ilustrado de Bolivia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la MATRIZ PRODUCTIVA: sector primario, secundario y terciario con ejemplos bolivianos, para comprender cómo se organiza la economía nacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa ilustrado de Bolivia con regiones productivas y sectores predominantes, socializando en clase con participación de todos los estudiantes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre la matriz productiva? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos la diversificación como desarrollo sostenible. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de diversificar la matriz productiva para el desarrollo económico sostenible.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la matriz productiva de Bolivia y los sectores primario, secundario y terciario con ejemplos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas ilustrados de regiones productivas de Bolivia con sectores económicos predominantes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cómo produce Bolivia: de la minería al turismo.',
      'Analizamos la matriz productiva boliviana y sus tres sectores económicos principales.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Políticas productivas y de seguridad con soberanía alimentaria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=1
      AND titulo='Políticas productivas y de seguridad con soberanía alimentaria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',1,
      'Políticas productivas y de seguridad con soberanía alimentaria',
      'Políticas productivas selectivas, política comercial estratégica, política de seguridad con soberanía alimentaria, política de financiamiento al sector productivo y política de innovación tecnológica en Bolivia.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos políticas de apoyo a la producción en nuestra región (BDP, PRO-BOLIVIA, seguro Pachamama) y registramos cómo benefician a los productores locales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las POLÍTICAS PRODUCTIVAS: selectivas, comercial estratégica, seguridad con soberanía alimentaria, financiamiento e innovación, para comprender el desarrollo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un cuadro sobre políticas productivas con ejemplos del contexto y un mapa conceptual, socializando en clase con participación activa de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre las políticas productivas? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos las políticas como oportunidades de desarrollo local. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume una actitud crítica y propositiva ante las políticas productivas y su impacto en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las políticas productivas y de seguridad alimentaria del Estado Plurinacional de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora cuadros y mapas conceptuales sobre políticas productivas con ejemplos del contexto regional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Políticas que impulsan la producción y la alimentación en Bolivia.',
      'Analizamos las políticas productivas y de soberanía alimentaria del Estado Plurinacional.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Sectores estratégicos: hidrocarburos, minería y electricidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=1
      AND titulo='Sectores estratégicos: hidrocarburos, minería y electricidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',1,
      'Sectores estratégicos: hidrocarburos, minería y electricidad',
      'Sectores estratégicos de Bolivia: hidrocarburos (exploración, YPFB), minería y metalurgia (estaño, zinc, plata, Mutún), y electricidad (hidroeléctrica, solar, eólica, Misicuni) con proyectos de energía renovable.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos proyectos estratégicos del departamento (gas, minería, parques eólicos, plantas solares) y registramos ubicación, tipo e impacto en una tabla del cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los SECTORES ESTRATÉGICOS: hidrocarburos, minería y electricidad con proyectos bolivianos, para comprender su rol en el desarrollo económico nacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa de Bolivia con los sectores estratégicos y creamos una encuesta en Google Forms sobre su importancia, socializando en clase con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre los sectores estratégicos? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos su rol estratégico en el desarrollo económico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de los sectores estratégicos y los recursos naturales para el desarrollo nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los sectores estratégicos de hidrocarburos, minería y electricidad y sus proyectos en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas de sectores estratégicos y encuestas en Google Forms sobre su importancia económica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Recursos estratégicos: hidrocarburos, minería y energía en Bolivia.',
      'Investigamos los sectores estratégicos de hidrocarburos, minería y electricidad en Bolivia.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Complejos productivos integrales y sectores generadores de empleo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=1
      AND titulo='Complejos productivos integrales y sectores generadores de empleo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',1,
      'Complejos productivos integrales y sectores generadores de empleo',
      'Los 13 complejos productivos de Bolivia (hidrocarburos, minería, alimentos, textiles, litio, turismo, otros), sectores generadores de ingresos y empleo (agropecuario, manufacturera, turismo, vivienda) y actividades del contexto.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Identificamos complejos productivos de la región (alimentos, textiles, cuero, turismo) y los sectores que generan empleo, registrando ejemplos en un cuadro del cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los COMPLEJOS PRODUCTIVOS y SECTORES DE EMPLEO: 13 complejos, agropecuario, manufactura, turismo y vivienda, para comprender la matriz laboral boliviana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa ilustrado de complejos productivos por región con imágenes y un cuadro de sectores de empleo, socializando en clase con participación de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre los complejos productivos? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos los complejos como motor de empleo regional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora el aporte de los complejos productivos al desarrollo económico y la generación de empleo regional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica los 13 complejos productivos de Bolivia y los sectores generadores de ingresos y empleo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas ilustrados de complejos productivos por región y cuadros de sectores de empleo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del campo a la fábrica: complejos productivos y empleo en Bolivia.',
      'Analizamos los complejos productivos integrales y los sectores generadores de empleo en Bolivia.',
      'productiva',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Métodos de investigación cuantitativa y cualitativa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=1
      AND titulo='Métodos de investigación cuantitativa y cualitativa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',1,
      'Métodos de investigación cuantitativa y cualitativa',
      'Métodos cuantitativo (datos numéricos, análisis estadístico, preguntas estructuradas) y cualitativo (datos no cuantificables, opiniones, experiencias), características de la investigación científica y tipos (exploratorio, descriptivo, correlacional, explicativo).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Identificamos un problema local (falta de agua, contaminación, desempleo) y discutimos si lo investigamos con método cuantitativo o cualitativo, justificando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los MÉTODOS DE INVESTIGACIÓN: cuantitativo, cualitativo y tipos (exploratorio, descriptivo, correlacional, explicativo), para investigar problemas comunitarios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un cuadro comparativo entre investigación cuantitativa y cualitativa y una infografía, socializando en clase con participación activa de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre los métodos de investigación? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos la investigación para transformar la realidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra rigor y curiosidad científica al identificar métodos de investigación para problemas comunitarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los métodos cuantitativo y cualitativo y los tipos de investigación científica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora cuadros comparativos e infografías sobre métodos y tipos de investigación científica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Investigar con números y con palabras: métodos cuantitativo y cualitativo.',
      'Distinguimos los métodos cuantitativo y cualitativo y los tipos de investigación científica.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Técnicas e instrumentos de investigación comunitaria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=1
      AND titulo='Técnicas e instrumentos de investigación comunitaria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',1,
      'Técnicas e instrumentos de investigación comunitaria',
      'Conceptos de metodología, método, técnicas e instrumentos, técnicas cuantitativas (observación, encuesta, entrevista estructurada, revisión documental) y cualitativas (entrevista abierta, grupo focal, estudio de caso, historia de vida).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Diseñamos una encuesta sencilla (5 preguntas) sobre un tema local (consumo de agua, lectura) y la aplicamos a tres compañeros, registrando respuestas en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las TÉCNICAS DE INVESTIGACIÓN: observación, encuesta, entrevista, grupo focal, estudio de caso e historia de vida, para investigar en la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos diseñamos una encuesta y una guía de entrevista sobre un problema comunitario, aplicamos ambas técnicas y elaboramos un cuadro comparativo, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre las técnicas de investigación? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos las técnicas para transformar la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad y respeto la aplicación de técnicas de investigación en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las técnicas e instrumentos de investigación cuantitativa y cualitativa y sus diferencias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Diseña y aplica encuestas y guías de entrevista sobre problemas comunitarios, comparando resultados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Herramientas para investigar en la comunidad.',
      'Distinguimos técnicas e instrumentos de investigación cuantitativa y cualitativa para la comunidad.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Fuentes primarias y secundarias de información
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=1
      AND titulo='Fuentes primarias y secundarias de información';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',1,
      'Fuentes primarias y secundarias de información',
      'Fuentes primarias (información original: cuestionarios, entrevistas, fotografías, videos de testigos) y fuentes secundarias (interpretaciones basadas en primarias: artículos, libros, reseñas, ensayos) para la investigación comunitaria.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos un tema local (historia local, producción tradicional) y clasificamos fuentes en primarias (entrevistas, fotos) y secundarias (libros, artículos) en un mapa mental. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las FUENTES DE INFORMACIÓN: primarias (entrevistas, fotos, videos) y secundarias (libros, artículos, ensayos), para contextualizar y validar investigaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas diseñamos un mapa mental sobre fuentes de información con ejemplos local y un cuadro comparativo, socializando en clase con participación activa de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre las fuentes de información? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos las fuentes para investigaciones confiables. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de usar fuentes confiables y verificables en la investigación comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Distingue las fuentes primarias de las secundarias y comprende su rol en la investigación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas mentales y cuadros comparativos sobre fuentes de información con ejemplos del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De dónde viene la información: fuentes primarias y secundarias.',
      'Identificamos y clasificamos fuentes primarias y secundarias para la investigación comunitaria.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Potencialidades productivas de Bolivia y sus departamentos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2
      AND titulo='Potencialidades productivas de Bolivia y sus departamentos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',2,
      'Potencialidades productivas de Bolivia y sus departamentos',
      'Potencialidades productivas como capacidad de mejorar actividades económicas considerando clima, geografía y recursos, y las potencialidades de cada departamento de Bolivia según el Atlas de Vocaciones y Potencialidades Productivas.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Ingresamos al SIIP (siip.produccion.gob.bo), seleccionamos nuestro departamento y observamos sus potencialidades, anotando vocaciones y porcentajes en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las POTENCIALIDADES PRODUCTIVAS: clima, geografía, recursos y Atlas de Vocaciones por departamento, para identificar oportunidades regionales de desarrollo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos una infografía (Canva) sobre potencialidades y vocaciones de nuestra provincia con datos del SIIP, socializando en clase con participación activa de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre las potencialidades productivas? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos su rol en el desarrollo comunitario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora las potencialidades productivas de su región como oportunidades para el desarrollo comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las potencialidades productivas de Bolivia y sus departamentos según el Atlas del SIIP.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora infografías sobre potencialidades productivas usando datos del SIIP y herramientas de diseño.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que cada región puede producir: potencialidades de Bolivia.',
      'Investigamos las potencialidades productivas de Bolivia y de cada departamento.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Vocación productiva y atlas de potencialidades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2
      AND titulo='Vocación productiva y atlas de potencialidades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',2,
      'Vocación productiva y atlas de potencialidades',
      'Vocación productiva como aptitud o capacidad especial de un municipio para producir con costo menor, el proceso de identificación de potencialidades (mapeo, formulación, aplicación, combinación) y el Atlas de Vocaciones Productivas.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos dos productos principales de nuestro departamento (quinua en Potosí, castaña en Pando, café en La Paz) y elaboramos una infografía con datos del Atlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la VOCACIÓN PRODUCTIVA y el ATLAS: aptitud del municipio, ventaja comparativa y proceso de identificación, para orientar inversiones y desarrollo regional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapeo de actividades productivas local con el proceso de identificación de potencialidades y un cuadro de vocaciones, socializando en clase con todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre la vocación productiva? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos las vocaciones como guía del proyecto de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad el conocimiento de las vocaciones productivas para orientar su proyecto de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la vocación productiva y el proceso de identificación de potencialidades del Atlas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapeos de actividades productivas y cuadros de vocaciones por departamento con datos del Atlas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Para qué somos buenos: vocación productiva localregión',
      'Analizamos la vocación productiva y el proceso de identificación de potencialidades regionales.',
      'productiva',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Proyecto de vida: guía metodológica y planificación futura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2
      AND titulo='Proyecto de vida: guía metodológica y planificación futura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',2,
      'Proyecto de vida: guía metodológica y planificación futura',
      'Guía metodológica del proyecto de vida: lectura de la realidad, historia de vida, manifestación de la vocación (test vocacional), planificación futura (formación, finanzas, habilidades), metas a corto, mediano y largo plazo (diagrama de Gantt).',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Realizamos el test de orientación vocacional (5 preguntas sobre materias, culturas, actividades, trabajos) y analizamos los resultados vinculados a las potencialidades local. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la GUÍA METODOLÓGICA DEL PROYECTO DE VIDA: lectura de la realidad, vocación, test, planificación y metas a corto, mediano y largo plazo, para planificar el futuro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un mapa de sueños con metas a corto, mediano y largo plazo y un diagrama de Gantt personal, socializando en clase con participación activa de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre el proyecto de vida? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos el proyecto de vida como brújula hacia el futuro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con compromiso y reflexión la planificación de su proyecto de vida vinculada a su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la guía metodológica del proyecto de vida y las etapas de planificación con metas temporales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas de sueños y diagramas de Gantt personal con metas a corto, mediano y largo plazo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diseñar mi futuro: guía metodológica del proyecto de vida.',
      'Aplicamos la guía metodológica del proyecto de vida con metas a corto, mediano y largo plazo.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Micro, pequeña y mediana empresa (MiPyME) en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2
      AND titulo='Micro, pequeña y mediana empresa (MiPyME) en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',2,
      'Micro, pequeña y mediana empresa (MiPyME) en Bolivia',
      'Unidades o entidades productivas (familiares, microempresas, pequeñas, medianas, grandes, cooperativas, públicas, comunales, asociaciones) y características de MiPyME según Decreto Supremo Nº 3564 con criterios de trabajadores, activos y ventas.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos tipos de entidades productivas local (microempresas, cooperativas, grandes empresas) y las ubicamos en un mapa económico regional, indicando sector e impacto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las UNIDADES PRODUCTIVAS y MiPyME: familiares, micro, pequeñas, medianas, grandes, cooperativas y Decreto 3564, para clasificar empresas bolivianas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa económico regional con tipos de entidades y un cuadro con criterios del DS 3564, socializando en clase con participación activa de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre las MiPyME? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos las MiPyME como motor del empleo y desarrollo local. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora el aporte de las MiPyME al desarrollo económico y la generación de empleo en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los tipos de unidades productivas y los criterios de clasificación de MiPyME en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas económicos regionales y cuadros clasificatorios de MiPyME con criterios del DS 3564.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la tienda familiar a la fábrica: tipos de empresas en Bolivia.',
      'Clasificamos las unidades productivas y las MiPyME según criterios del Decreto Supremo 3564.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Formas de organización y gestión de entidades productivas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2
      AND titulo='Formas de organización y gestión de entidades productivas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',2,
      'Formas de organización y gestión de entidades productivas',
      'Formas de organización (estatal, privada, social cooperativa, comunitaria), proceso de administración (planificación, organización, dirección, control) y gestión de entidades productivas con enfoque en planificación estratégica y recursos humanos.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Visitamos una entidad productiva local (tienda, cooperativa, taller) y observamos quién planifica, cómo se distribuyen tareas y cómo se controla, registrando en una ficha. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las FORMAS DE ORGANIZACIÓN y GESTIÓN: estatal, privada, cooperativa y comunitaria, con planificación, organización, dirección y control, para gestionar entidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un organigrama y un plan de gestión para una entidad productiva comunitaria con sus cuatro etapas, presentando en clase con participación activa de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre la gestión de entidades? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos la gestión como práctica esencial del emprendimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad y orden el proceso de gestión administrativa en entidades productivas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las formas de organización y el proceso de gestión (planificación, organización, dirección, control).','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora organigramas y planes de gestión para entidades productivas comunitarias con sus cuatro etapas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Organizar y gestionar: cómo funcionan las entidades productivas.',
      'Analizamos las formas de organización y el proceso de gestión administrativa de entidades productivas.',
      'productiva',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Gestión de recursos: humanos, financieros, materiales y tecnológicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2
      AND titulo='Gestión de recursos: humanos, financieros, materiales y tecnológicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',2,
      'Gestión de recursos: humanos, financieros, materiales y tecnológicos',
      'Gestión de recursos humanos (selección, capacitación, motivación), recursos económicos (presupuesto, flujo de caja), recursos materiales (inventario, almacenamiento) y recursos tecnológicos (hardware, software, ERP) en entidades productivas.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos cómo un emprendimiento local gestiona sus recursos (empleados, inventario, tecnología) y registramos los datos en un cuadro de tipos de recursos del cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la GESTIÓN DE RECURSOS: humanos, financieros, materiales y tecnológicos con sus componentes, para administrar entidades productivas comunitarias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un plan de gestión de recursos para una entidad comunitaria (humanos, financieros, materiales y tecnológicos) con ejemplos concretos, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre la gestión de recursos? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos la gestión eficiente como clave de la sostenibilidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de gestionar eficientemente los recursos en entidades productivas comunitarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la gestión de recursos humanos, financieros, materiales y tecnológicos en entidades productivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora planes de gestión de recursos para entidades comunitarias con ejemplos de cada tipo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Administrar los recursos de una entidad productiva.',
      'Analizamos la gestión de recursos humanos, financieros, materiales y tecnológicos en entidades productivas.',
      'productiva',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Establecimiento y formalización de entidades productivas en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2
      AND titulo='Establecimiento y formalización de entidades productivas en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',2,
      'Establecimiento y formalización de entidades productivas en Bolivia',
      'Proceso de establecimiento y formalización: Ciudadanía Digital, registro SEPREC, NIT en Impuestos Nacionales, licencia de funcionamiento, afiliación a Caja Nacional de Salud, Gestora y ROE en Ministerio de Trabajo.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos qué trámites necesita un emprendimiento local para funcionar legalmente (SEPREC, NIT, licencia municipal) y registramos los pasos en una lista de verificación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el ESTABLECIMIENTO y FORMALIZACIÓN: Ciudadanía Digital, SEPREC, NIT, licencia municipal, CNS, Gestora y ROE, para formalizar empresas en Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos una guía paso a paso del proceso de formalización (SEPREC, NIT, CNS, ROE) dirigida a emprendedores local, socializando en clase con participación de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre la formalización de empresas? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos la formalización como paso para la sostenibilidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad el cumplimiento de los procesos de formalización de entidades productivas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el proceso de establecimiento y formalización de entidades productivas en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora guías paso a paso del proceso de formalización de empresas dirigidas a emprendedores.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Formalizar una empresa paso a paso en Bolivia.',
      'Investigamos el proceso de registro y formalización de entidades productivas en Bolivia.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Asociaciones de productores y empresas comunitarias autogestionarias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2
      AND titulo='Asociaciones de productores y empresas comunitarias autogestionarias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',2,
      'Asociaciones de productores y empresas comunitarias autogestionarias',
      'Asociaciones de productores (quinua, café, cacao, castaña) y empresas comunitarias autogestionarias en Bolivia, sus principios de reciprocidad y solidaridad, y su rol en el desarrollo territorial con identidad cultural.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos asociaciones de productores de la región (ANAPQUI de quinua, FECAFEB de café, cooperativa de cacao) y registramos cómo se organizan y qué producen en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las ASOCIACIONES DE PRODUCTORES y EMPRESAS COMUNITARIAS: reciprocidad, solidaridad, autogestión y ejemplos, para comprender la economía comunitaria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa de asociaciones de productores y empresas comunitarias local con sus productos y principios, y lo socializamos con participación de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre las asociaciones comunitarias? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos las asociaciones como reciprocidad ancestral. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Respeta y valora los principios de reciprocidad y solidaridad de las asociaciones comunitarias bolivianas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las asociaciones de productores y empresas comunitarias autogestionarias y sus principios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas de asociaciones de productores y empresas comunitarias de su región con sus productos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Producir en comunidad: asociaciones y empresas autogestionarias.',
      'Investigamos las asociaciones de productores y empresas comunitarias autogestionarias de Bolivia.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Proyectos productivos sociocomunitarios y ciclo de proyecto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3
      AND titulo='Proyectos productivos sociocomunitarios y ciclo de proyecto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',3,
      'Proyectos productivos sociocomunitarios y ciclo de proyecto',
      'Proyectos productivos sociocomunitarios como conjunto de actividades para resolver problemas, ciclo de proyecto (preinversión, inversión, postinversión) y fases de preinversión (identificación, perfil, diseño) del proyecto productivo.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Identificamos un problema productivo local (transformación de alimentos, comercialización de artesanías) y registramos por qué es importante resolverlo en una ficha del cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los PROYECTOS PRODUCTIVOS y CICLO DE PROYECTO: preinversión, inversión y postinversión con sus fases, para planificar proyectos sociocomunitarios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos una ficha de identificación y un perfil de proyecto productivo para resolver un problema local (objetivos, actividades, recursos) y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre los proyectos productivos? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos los proyectos como vía del desarrollo comunitario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con compromiso y creatividad la planificación de proyectos productivos para su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los proyectos productivos sociocomunitarios y las fases del ciclo de proyecto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora fichas de identificación y perfiles de proyecto productivo con objetivos, actividades y recursos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del idea al proyecto: ciclo y fases de un proyecto productivo.',
      'Analizamos los proyectos productivos sociocomunitarios y el ciclo completo del proyecto.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Costos de producción: elementos y clasificación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3
      AND titulo='Costos de producción: elementos y clasificación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',3,
      'Costos de producción: elementos y clasificación',
      'Costos de producción como suma de gastos necesarios para fabricar un producto, elementos del costo (materia prima directa, mano de obra directa, costos indirectos de fabricación) y clasificación (fijos, variables, totales, unitarios).',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Visitamos un emprendimiento productivo local (panadería, carpintería, textilería) y preguntamos qué materia prima, mano de obra y costos indirectos tienen, anotando datos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los COSTOS DE PRODUCCIÓN: materia prima directa, mano de obra directa, CIF, costos fijos, variables, totales y unitarios, para calcular el costo de fabricar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un cuadro de costos de producción de un emprendimiento comunitario (materia prima, mano de obra, CIF) y calculamos costo total y unitario, socializando. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre los costos de producción? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos el cálculo de costos como base de precios justos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con orden y responsabilidad el cálculo de costos para la sostenibilidad de emprendimientos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los elementos del costo de producción y su clasificación en fijos, variables y unitarios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Calcula costos totales y unitarios de emprendimientos comunitarios con materia prima, mano de obra y CIF.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Calcular lo que cuesta producir: elementos del costo.',
      'Identificamos los elementos del costo de producción y su clasificación en un emprendimiento.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Punto de equilibrio y precio de venta del producto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3
      AND titulo='Punto de equilibrio y precio de venta del producto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',3,
      'Punto de equilibrio y precio de venta del producto',
      'Punto de equilibrio como nivel donde costos totales igualan ingresos totales (sin ganancia ni pérdida), cálculo en unidades y bolivianos, y fijación del precio de venta considerando costos, margen de utilidad y mercado.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Con costos de un emprendimiento local (fijos, variables, precio de venta) calculamos el punto de equilibrio en unidades y bolivianos, registrando el procedimiento en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el PUNTO DE EQUILIBRIO y PRECIO DE VENTA: costos iguales a ingresos, fórmulas en unidades y bolivianos, margen de utilidad, para fijar precios comunitarios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas calculamos el punto de equilibrio y el precio de venta de un producto de un emprendimiento comunitario y elaboramos un informe, socializando en clase con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre el punto de equilibrio? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos el punto de equilibrio para evitar pérdidas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con análisis y responsabilidad el cálculo del punto de equilibrio y la fijación de precios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el punto de equilibrio y los criterios para fijar el precio de venta de un producto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Calcula el punto de equilibrio en unidades y bolivianos y fija precios de venta con margen de utilidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuándo ni se pierde ni se gana: punto de equilibrio y precio.',
      'Calculamos el punto de equilibrio y fijamos el precio de venta de un producto comunitario.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Control de calidad: conceptos, normativas y herramientas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3
      AND titulo='Control de calidad: conceptos, normativas y herramientas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',3,
      'Control de calidad: conceptos, normativas y herramientas',
      'Control de calidad como vigilancia de que el producto cumpla especificaciones, normativas de calidad ISO (9000, 9001, 14000), IBNORCA en Bolivia y herramientas básicas (diagrama de Pareto, hoja de verificación, diagrama causa-efecto).',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos qué productos local tienen certificación IBNORCA o ISO (quinua, café, textiles) y registramos qué norma cumplen y cómo beneficia al productor en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el CONTROL DE CALIDAD: especificaciones, normas ISO (9000, 9001, 14000), IBNORCA y herramientas (Pareto, Ishikawa), para asegurar calidad comunitaria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un diagrama causa-efecto (Ishikawa) sobre un problema de calidad de un producto local (materia prima, mano de obra, maquinaria, método) y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre el control de calidad? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos el control de calidad como compromiso de excelencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad el control de calidad como práctica para mejorar productos comunitarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el control de calidad, las normativas ISO e IBNORCA y las herramientas básicas de calidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora diagramas causa-efecto (Ishikawa) y hojas de verificación sobre problemas de calidad regionales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Asegurar la calidad del producto: normas y herramientas.',
      'Aplicamos conceptos de control de calidad, normativas ISO e IBNORCA y herramientas básicas.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Creatividad, innovación y emprendimiento productivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3
      AND titulo='Creatividad, innovación y emprendimiento productivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',3,
      'Creatividad, innovación y emprendimiento productivo',
      'Creatividad como capacidad de generar ideas nuevas, innovación como transformación de ideas en productos o procesos, y emprendimiento como iniciativa que asume riesgos para crear valor, con tipos de innovación (producto, proceso, marketing, organizacional).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos emprendimientos innovadores local o de Bolivia (apps móviles, productos transformados, servicios nuevos) y describimos qué los hace creativos, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la CREATIVIDAD, INNOVACIÓN y EMPRENDIMIENTO: generar ideas, transformarlas en productos y tipos de innovación (producto, proceso, marketing), para emprender. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos proponemos una idea innovadora de emprendimiento para resolver un problema local y elaboramos un canvas de modelo de negocio, socializando en clase con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre la creatividad e innovación? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos la creatividad como motor del emprendimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra creatividad, iniciativa y apertura al proponer ideas innovadoras de emprendimiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la creatividad, la innovación y el emprendimiento y los tipos de innovación productiva.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Propone ideas de emprendimiento innovador y elabora canvas de modelo de negocio para su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Crear, innovar y emprender para transformar la comunidad.',
      'Analizamos la creatividad, la innovación y el emprendimiento productivo en el contexto.',
      'creativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Marketing digital y estrategias de comercialización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3
      AND titulo='Marketing digital y estrategias de comercialización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',3,
      'Marketing digital y estrategias de comercialización',
      'Marketing digital como promoción de productos mediante medios digitales (redes sociales, sitios web, email), estrategias de comercialización (estudio de mercado, segmentación, mix de marketing 4P) y herramientas digitales (Facebook Ads, Google Ads).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos cómo emprendimientos local usan redes sociales (Facebook, Instagram, WhatsApp) para promocionar productos y registramos qué estrategias usan, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el MARKETING DIGITAL y COMERCIALIZACIÓN: redes sociales, estudio de mercado, segmentación y mix 4P (producto, precio, plaza, promoción), para vender productos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un plan de marketing digital para un producto comunitario (perfil de cliente, redes, contenido, presupuesto) y lo socializamos con participación de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre el marketing digital? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Valoramos el marketing digital como herramienta de mercados. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora el marketing digital como herramienta para ampliar mercados de productos comunitarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el marketing digital, las estrategias de comercialización y el mix de marketing 4P.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora planes de marketing digital para productos comunitarios con redes sociales y Facebook Ads.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vender en la era digital: marketing y comercialización.',
      'Diseñamos estrategias de marketing digital y comercialización para productos comunitarios.',
      'productiva',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Propiedad intelectual y registro de marcas en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3
      AND titulo='Propiedad intelectual y registro de marcas en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',3,
      'Propiedad intelectual y registro de marcas en Bolivia',
      'Propiedad intelectual como derechos sobre creaciones de la mente (invenciones, obras, signos distintivos), derechos de autor, propiedad industrial, registro de marcas y patentes con SENAPI en Bolivia y su importancia para emprendedores.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos qué productos o marcas local están registrados en SENAPI (quinua Real, café de Yungas, artesanías) y registramos por qué es importante protegerlos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la PROPIEDAD INTELECTUAL: derechos de autor, propiedad industrial (patentes, marcas, diseños), SENAPI y signos distintivos, para proteger creaciones bolivianas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos una infografía (Canva) sobre el registro de marcas y patentes para emprendedores local con el proceso SENAPI, socializando en clase con participación de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre la propiedad intelectual? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos el registro como protección de creaciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad el respeto a la propiedad intelectual y el registro de creaciones propias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la propiedad intelectual, los derechos de autor y el registro de marcas con SENAPI.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora infografías sobre la importancia del registro de marcas y patentes con el proceso SENAPI.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Proteger nuestras creaciones: propiedad intelectual y marcas.',
      'Analizamos la propiedad intelectual, los derechos de autor y el registro de marcas con SENAPI.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Plan de negocios y evaluación de viabilidad del emprendimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3
      AND titulo='Plan de negocios y evaluación de viabilidad del emprendimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','3°',3,
      'Plan de negocios y evaluación de viabilidad del emprendimiento',
      'Plan de negocios como documento que describe el emprendimiento (resumen ejecutivo, mercado, marketing, operaciones, finanzas) y evaluación de viabilidad (técnica, económica, financiera, social) para determinar si el proyecto es factible.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Revisamos un plan de negocios de un emprendimiento exitoso local o de Bolivia y analizamos qué partes tiene (mercado, marketing, finanzas) y cómo se evalúa su viabilidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el PLAN DE NEGOCIOS y VIABILIDAD: resumen ejecutivo, mercado, marketing, operaciones, finanzas y viabilidad técnica y económica, para evaluar emprendimientos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un plan de negocios simplificado para un emprendimiento comunitario (mercado, marketing, operaciones, finanzas) y evaluamos su viabilidad, socializando. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendimos sobre el plan de negocios? ¿Cómo lo aprendimos? ¿Para qué nos sirve? ¿Qué dificultades tuvimos? Asumimos el plan de negocios como brújula del emprendimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con compromiso y responsabilidad la elaboración del plan de negocios para su emprendimiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el plan de negocios y los tipos de viabilidad para evaluar emprendimientos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora planes de negocios simplificados y evalúa viabilidad de emprendimientos comunitarios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Planificar el emprendimiento: plan de negocios y viabilidad.',
      'Elaboramos un plan de negocios y evaluamos la viabilidad de un emprendimiento comunitario.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

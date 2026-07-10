-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Técnica Tecnológica General · 2° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Técnica Tecnológica General, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Tecnologías de la Información y la Comunicación (TICs) y entornos digitales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1
      AND titulo='Tecnologías de la Información y la Comunicación (TICs) y entornos digitales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',1,
      'Tecnologías de la Información y la Comunicación (TICs) y entornos digitales',
      'TICs como conjunto de herramientas y dispositivos para gestionar y transmitir información, y entornos digitales como espacios virtuales de interacción, aprendizaje y trabajo en la era digital.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Conversamos sobre los dispositivos y apps que usamos a diario (celulares, WhatsApp, Google) e identificamos cuáles son TICs y cuáles entornos digitales, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las TICS y ENTORNOS DIGITALES: computadoras, móviles, tabletas, redes sociales y plataformas de aprendizaje, para comprender el mundo digital interconectado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos una infografía (Canva o PowerPoint) sobre las TICs y entornos digitales que usamos, destacando su impacto en el aprendizaje, y la socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre las TICs? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las TICs como herramientas que transforman la educación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora el uso responsable de las TICs y entornos digitales en su vida cotidiana y educativa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica las TICs y entornos digitales, sus características y su impacto en la educación y sociedad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora infografías sobre las TICs y entornos digitales usando herramientas de diseño en línea.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vivir en un mundo digital: TICs y entornos virtuales.',
      'Exploramos las TICs y los entornos digitales como espacios de interacción y aprendizaje.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Internet, redes sociales y herramientas educativas digitales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1
      AND titulo='Internet, redes sociales y herramientas educativas digitales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',1,
      'Internet, redes sociales y herramientas educativas digitales',
      'Internet como red global, redes sociales (Facebook, Instagram, TikTok, WhatsApp) como plataformas de interacción social, y herramientas educativas digitales (Google Classroom, Zoom, Kahoot, Moodle, Canva).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Enumeramos las herramientas educativas que usamos en clase (Classroom, Kahoot, Zoom, Canva) y discutimos cómo mejoran nuestro aprendizaje, registrando en una tabla del cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos INTERNET, REDES SOCIALES y HERRAMIENTAS EDUCATIVAS: red global, Facebook, TikTok, WhatsApp, Classroom, Kahoot y Canva, para aprovecharlas en el aprendizaje. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos creamos una presentación en Google Slides sobre herramientas educativas digitales y su impacto en el aprendizaje, y la socializamos con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre las herramientas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos las herramientas digitales como apoyo para aprender. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume una actitud proactiva y responsable ante el uso de redes sociales y herramientas educativas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el funcionamiento de internet, las redes sociales y las herramientas educativas digitales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Crea presentaciones y materiales educativos usando herramientas digitales en línea de forma autónoma.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Aprender y conectar: internet, redes sociales y herramientas educativas.',
      'Analizamos internet, las redes sociales y las herramientas educativas digitales para el aprendizaje.',
      'creativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Entorno digital y buenas prácticas de ciberseguridad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1
      AND titulo='Entorno digital y buenas prácticas de ciberseguridad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',1,
      'Entorno digital y buenas prácticas de ciberseguridad',
      'Entorno digital como espacio virtual de interacción, y buenas prácticas de ciberseguridad: contraseñas seguras, software actualizado, cautela con enlaces, redes seguras y privacidad en redes sociales.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Revisamos la privacidad de nuestras cuentas en redes sociales (Facebook, Instagram, WhatsApp) y verificamos si nuestras contraseñas son seguras, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el ENTORNO DIGITAL y la CIBERSEGURIDAD: contraseñas fuertes, software actualizado, cautela con enlaces, redes Wi-Fi seguras y VPN, para navegar de forma protegida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un manual digital con buenas prácticas de ciberseguridad (contraseñas, privacidad, antivirus) para la comunidad educativa, socializándolo en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre ciberseguridad? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la ciberseguridad como responsabilidad individual y comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad el cuidado de su información personal y la de su comunidad en el entorno digital.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las buenas prácticas de ciberseguridad y su importancia para proteger datos personales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora manuales digitales con buenas prácticas de ciberseguridad para la comunidad educativa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Navegar seguros: buenas prácticas en el entorno digital.',
      'Aplicamos buenas prácticas de ciberseguridad para protegernos en el entorno digital.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Tipos de delitos cibernéticos y prevención en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1
      AND titulo='Tipos de delitos cibernéticos y prevención en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',1,
      'Tipos de delitos cibernéticos y prevención en Bolivia',
      'Tipos de delitos cibernéticos (robo de identidad, ransomware, ciberestafas, hackeo, grooming, DDoS, sextorsión), el Observatorio de Delitos Informáticos Bolivia (ODIB) y acciones de prevención.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Analizamos casos reales de ciberdelitos en Bolivia (ciberestafas, robo de identidad) y discutimos cómo se podrían haber prevenido, registrando conclusiones en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los DELITOS CIBERNÉTICOS y PREVENCIÓN: robo de identidad, ransomware, ciberestafas, grooming, DDoS, sextorsión, ODIB y Patrullaje Cibernético FELCC, para prevenir. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos videos o material multimedia sobre prevención de ciberdelitos (phishing, robo de contraseñas, grooming) para la comunidad educativa, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre los ciberdelitos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la prevención de ciberdelitos como compromiso con la seguridad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume una actitud vigilante y responsable ante los riesgos de ciberdelitos en el entorno digital.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica los tipos de delitos cibernéticos, el ODIB y las acciones de prevención aplicables en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora videos y material multimedia sobre prevención de ciberdelitos para la comunidad educativa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer los ciberdelitos para prevenirlos en Bolivia.',
      'Investigamos los tipos de delitos cibernéticos, el ODIB y las acciones de prevención en Bolivia.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Microeconomía, macroeconomía y sistemas económicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1
      AND titulo='Microeconomía, macroeconomía y sistemas económicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',1,
      'Microeconomía, macroeconomía y sistemas económicos',
      'Microeconomía (comportamiento de individuos, familias y empresas) y macroeconomía (crecimiento, desempleo, inflación), y sistemas económicos: mercado, planificada y mixta, con ejemplos del contexto.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Conversamos con un comerciante local sobre cómo decide los precios y cuánto producir, e identificamos si su decisión es micro o macroeconómica, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la MICROECONOMÍA, MACROECONOMÍA y SISTEMAS ECONÓMICOS: individuos, familias, empresas, inflación, mercado, planificada y mixta, para comprender la economía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un cuadro comparativo de sistemas económicos con ejemplos de países (mercado, planificada, mixta) y un esquema micro-macroeconómico, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre micro y macroeconomía? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la economía como ciencia para tomar mejores decisiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de comprender los fenómenos económicos para la toma de decisiones en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Distingue la microeconomía de la macroeconomía y comprende los tipos de sistemas económicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora cuadros comparativos de sistemas económicos y esquemas micro-macroeconómicos con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Entender la economía desde lo micro hasta lo macro.',
      'Distinguimos microeconomía y macroeconomía y analizamos los sistemas económicos.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Economía plural y sectores de la economía en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1
      AND titulo='Economía plural y sectores de la economía en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',1,
      'Economía plural y sectores de la economía en Bolivia',
      'Economía plural de Bolivia (estatal, comunitaria, privada y cooperativa) y los tres sectores económicos: primario (agricultura, minería), secundario (industria, construcción) y terciario (servicios, turismo).',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Identificamos qué tipo de economía existe en la comunidad (estatal, comunitaria, privada, cooperativa) y qué sector predomina (agricultura, servicios), anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la ECONOMÍA PLURAL y SECTORES: estatal, comunitaria, privada, cooperativa, primario, secundario (industria, construcción) y terciario, para comprender Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos una maqueta o mapa parlante de los sectores económicos local y la economía plural boliviana, socializando en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la economía plural? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la economía plural como modelo que respeta la diversidad productiva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Respeta y valora las diversas formas de organización económica de las comunidades bolivianas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la economía plural de Bolivia y los tres sectores económicos con ejemplos del contexto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora maquetas y mapas parlantes de los sectores económicos de su región y la economía plural.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuatro formas de economía y tres sectores en Bolivia.',
      'Analizamos la economía plural boliviana y los tres sectores económicos con ejemplos regionales.',
      'cultural',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Factores de producción, dinero e inflación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1
      AND titulo='Factores de producción, dinero e inflación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',1,
      'Factores de producción, dinero e inflación',
      'Factores económicos de producción (tierra, capital, trabajo, tecnología, emprendimiento), el dinero como medio de intercambio, la inflación como aumento generalizado de precios y la estabilidad económica.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos el precio de productos de la canasta familiar (arroz, pan, leche) hace un año y ahora, calculamos la variación y discutimos si hay inflación, anotando en cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los FACTORES DE PRODUCCIÓN, DINERO e INFLACIÓN: tierra, capital, trabajo, tecnología, emprendimiento y aumento generalizado de precios, para comprender la economía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un cuadro de la canasta familiar con precios actuales y de hace un año, calculamos la inflación y un esquema de factores de producción, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre los factores de producción? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la importancia de cuidar los recursos familiares. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume una actitud responsable y planificada ante el manejo del dinero y los factores productivos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los factores de producción, el rol del dinero y el efecto de la inflación en la economía.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Calcula la variación de precios de la canasta familiar y elabora esquemas de factores de producción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Producir, comprar y cuidar el dinero de la inflación.',
      'Analizamos los factores de producción, el dinero y la inflación en la economía boliviana.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Comercio internacional, divisas y sistema financiero nacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1
      AND titulo='Comercio internacional, divisas y sistema financiero nacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',1,
      'Comercio internacional, divisas y sistema financiero nacional',
      'Comercio internacional y exterior, exportaciones e importaciones, divisas y tipo de cambio, balanza comercial, y el sistema financiero nacional con ASFI, operaciones activas y pasivas en Bolivia.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos los productos que Bolivia exporta e importa (soya, gas natural, quinua, vehículos) y registramos datos, identificando si hay balanza comercial positiva o negativa. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el COMERCIO INTERNACIONAL, DIVISAS y SISTEMA FINANCIERO: exportaciones, importaciones, tipo de cambio, ASFI, bancos, BCB y operaciones activas y pasivas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa de Bolivia con los productos más exportados por departamento y un esquema del sistema financiero, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el comercio y el sistema financiero? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el comercio como oportunidad de desarrollo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia del comercio internacional y del sistema financiero para el desarrollo del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el comercio internacional, las divisas, el tipo de cambio y el sistema financiero nacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas de productos exportados por departamento y esquemas del sistema financiero nacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comercio con el mundo: divisas, exportaciones y sistema financiero.',
      'Investigamos el comercio internacional, las divisas y el sistema financiero nacional de Bolivia.',
      'productiva',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Escalas y acotaciones en dibujo técnico productivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=2
      AND titulo='Escalas y acotaciones en dibujo técnico productivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',2,
      'Escalas y acotaciones en dibujo técnico productivo',
      'Escalas (natural 1:1, de ampliación 2:1, de reducción 1:2, 1:50, 1:100) y acotaciones (lineales, radiales, diametrales, de ángulo, de tolerancia) con sus elementos: línea de cota, auxiliar, flechas y cifras.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Medimos un objeto de nuestra aula (pupitre, puerta, ventana) con regla y calculamos qué escala usaríamos para dibujarlo en una hoja A4, registrando los cálculos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las ESCALAS y ACOTACIONES: natural 1:1, ampliación 2:1, reducción 1:2 y 1:100, lineales, radiales, línea de cota, flechas y cifras, para dimensionar planos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas realizamos un dibujo técnico a escala de un objeto del contexto (con acotaciones lineales y radiales) usando regla, escuadras y lápiz, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre escalas y acotaciones? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la precisión del dibujo técnico como base para fabricar productos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Demuestra orden y precisión al aplicar escalas y acotaciones en dibujos técnicos productivos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los tipos de escalas y acotaciones y sus elementos para dimensionar planos correctamente.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Realiza dibujos técnicos a escala con acotaciones lineales, radiales y diametrales de objetos del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir y acotar con precisión en el dibujo técnico.',
      'Aplicamos escalas y acotaciones en dibujos técnicos de piezas y objetos productivos.',
      'productiva',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Construcciones geométricas, simetría y proyecciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=2
      AND titulo='Construcciones geométricas, simetría y proyecciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',2,
      'Construcciones geométricas, simetría y proyecciones',
      'Construcciones geométricas bidimensionales y tridimensionales, conceptos de simetría y asimetría, y tipos de proyecciones: ortogonal, isométrica, cilíndrica y cónica para representar objetos en planos.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Observamos objetos (caja, vaso, cubo) e identificamos si son simétricos o asimétricos, y qué proyección (ortogonal, isométrica) sería mejor, dibujando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las CONSTRUCCIONES GEOMÉTRICAS, SIMETRÍA y PROYECCIONES: bidimensional, tridimensional, simetría, asimetría, ortogonal, isométrica, para representar objetos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un dibujo con proyección isométrica de un objeto del contexto (caja, mesa) incluyendo vistas frontal, superior y lateral, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre geometría y proyecciones? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las proyecciones para visualizar objetos en 3D. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra creatividad y precisión al construir figuras geométricas y aplicar proyecciones en dibujo técnico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las construcciones geométricas 2D y 3D, la simetría y los tipos de proyecciones técnicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Realiza dibujos con proyección isométrica y ortogonal de objetos del contexto con vistas múltiples.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Representar objetos en 2D y 3D con geometría y proyecciones.',
      'Construimos figuras geométricas, analizamos simetría y aplicamos proyecciones en dibujo técnico.',
      'creativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Software de diseño asistido por computadora (CAD) para dibujo técnico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=2
      AND titulo='Software de diseño asistido por computadora (CAD) para dibujo técnico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',2,
      'Software de diseño asistido por computadora (CAD) para dibujo técnico',
      'Software CAD (AutoCAD, LibreCAD, SketchUp, SolidWorks, BricsCAD) para dibujo técnico, sus características, ventajas, desventajas y aplicaciones móviles (AutoCAD Mobile, DWG FastView, Planner 5D).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Ingresamos a Tinkercad o un software CAD libre (LibreCAD) y exploramos su interfaz y opciones de dibujo, registrando las funciones que descubrimos en una ficha del cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el SOFTWARE CAD: AutoCAD, LibreCAD, SketchUp, SolidWorks, BricsCAD, aplicaciones móviles, vectorial, ventajas y desventajas, para diseñar piezas y planos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas usamos Tinkercad o LibreCAD para diseñar una pieza u objeto sencillo (vivienda, mesa) en 2D o 3D, guardamos el archivo y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el software CAD? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el software CAD que mejora el diseño técnico productivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra iniciativa y creatividad al explorar software CAD para diseño técnico productivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las características, ventajas y desventajas del software CAD aplicado al dibujo técnico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Diseña piezas y objetos en 2D y 3D usando software CAD como Tinkercad o LibreCAD de forma autónoma.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diseñar con la computadora: software CAD para producción.',
      'Exploramos software CAD de escritorio y móvil para diseño técnico productivo.',
      'productiva',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Componentes electrónicos: clasificación y funcionamiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=2
      AND titulo='Componentes electrónicos: clasificación y funcionamiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',2,
      'Componentes electrónicos: clasificación y funcionamiento',
      'Componentes electrónicos activos y pasivos, según estructura (discretos e integrados), tipo de energía (electromagnéticos, electroacústicos, optoelectrónicos) y según material (semiconductores y no semiconductores).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Observamos placas electrónicas en desuso (radio, juguete) e identificamos componentes visibles (resistencias, diodos, transistores), registrándolos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos los COMPONENTES ELECTRÓNICOS: activos (transistores, diodos), pasivos (resistencias, condensadores), electromagnéticos y optoelectrónicos, para identificarlos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un catálogo ilustrado de componentes electrónicos con su símbolo, función y clasificación (resistencia, diodo, LED, transistor), y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre los componentes? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los componentes electrónicos como base de los dispositivos diarios. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra curiosidad y respeto al manipular y clasificar componentes electrónicos de placas en desuso.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica y clasifica los componentes electrónicos según su funcionamiento, estructura y material.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora catálogos ilustrados de componentes electrónicos con símbolos, funciones y clasificación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer los componentes que dan vida a los circuitos electrónicos.',
      'Clasificamos los componentes electrónicos y comprendemos su funcionamiento en circuitos.',
      'investigativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Laboratorio de electrónica: herramientas y circuitos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=2
      AND titulo='Laboratorio de electrónica: herramientas y circuitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',2,
      'Laboratorio de electrónica: herramientas y circuitos',
      'Herramientas e instrumentos electrónicos (pulsera antiestática, osciloscopio, cautín, protoboard, multímetro, jumpers), inicios de la electrónica (transistor 1948) y circuitos en serie, paralelo y mixtos con componentes.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','En el laboratorio identificamos las herramientas (protoboard, multímetro, cautín) y armamos un circuito sencillo con LED, resistencia y batería de 9V, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las HERRAMIENTAS y CIRCUITOS ELECTRÓNICOS: pulsera antiestática, cautín, protoboard, multímetro, serie, paralelo y baterías, para armar circuitos básicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas armamos un circuito en protoboard que encienda un LED con resistencia y batería, medimos voltaje con multímetro y elaboramos un informe, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí en el laboratorio? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos las normas de seguridad del laboratorio como práctica obligatoria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad las normas de seguridad al trabajar en el laboratorio de electrónica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las herramientas del laboratorio electrónico y el funcionamiento de circuitos en serie y paralelo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Arma circuitos electrónicos en protoboard con LED y resistencias, midiendo voltaje con multímetro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Armar circuitos en el laboratorio de electrónica.',
      'Usamos herramientas de laboratorio para armar y medir circuitos electrónicos básicos.',
      'productiva',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Sistema tributario plurinacional y elementos del tributo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=2
      AND titulo='Sistema tributario plurinacional y elementos del tributo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',2,
      'Sistema tributario plurinacional y elementos del tributo',
      'Sistema tributario del Estado Plurinacional de Bolivia, sus elementos (política, norma y administración tributaria), el tributo y sus componentes (hecho generador, sujetos, base imponible, alícuota) y clasificación de tributos.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos qué impuestos se pagan en los negocios local (IVA, IT, IUE) y conversamos con un comerciante sobre cómo cumple sus obligaciones tributarias, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el SISTEMA TRIBUTARIO y ELEMENTOS DEL TRIBUTO: política, norma, hecho generador, sujetos, alícuota, impuestos y tasas, para comprender la tributación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un esquema del sistema tributario boliviano con sus elementos y un cuadro con la clasificación de tributos (IVA, IT, IUE, RC-IVA), socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el sistema tributario? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el cumplimiento tributario como responsabilidad con el país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad la importancia del cumplimiento tributario para el desarrollo de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el sistema tributario plurinacional y los elementos que conforman el tributo en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora esquemas y cuadros clasificatorios del sistema tributario boliviano con ejemplos de impuestos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comprender los tributos y el sistema tributario de Bolivia.',
      'Analizamos el sistema tributario plurinacional y los elementos que conforman el tributo.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Facturación: modalidades, NIT y tipos de contribuyentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=2
      AND titulo='Facturación: modalidades, NIT y tipos de contribuyentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',2,
      'Facturación: modalidades, NIT y tipos de contribuyentes',
      'Factura como documento tributario, partes de la factura, modalidades de facturación (manual, prevalorada, computarizada, electrónica, por ciclos), NIT, tipos de contribuyentes (régimen general, RTS, STI, RAU) y servicios virtuales del SIN.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Traemos una factura de una compra hecha en una tienda local e identificamos sus partes (NIT, número, CAED, descripción, precio total y fecha límite), anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la FACTURACIÓN: factura, partes, modalidades (manual, computarizada, electrónica, por ciclos), NIT, régimen general, PRICOS, RTS, para cumplir obligaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un cómic que escenifique el proceso de facturación y la importancia del pago impositivo, socializando en clase con participación responsable. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la facturación? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la factura como respaldo del aporte al desarrollo del Estado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de la facturación como aporte al desarrollo de la sociedad boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las modalidades de facturación, el NIT y los tipos de contribuyentes del sistema tributario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora cómics y materiales sobre el proceso de facturación y la importancia del pago de impuestos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Facturar correctamente: del NIT a la factura electrónica.',
      'Analizamos las modalidades de facturación, el NIT y los tipos de contribuyentes en Bolivia.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El contrabando y sus efectos en la economía nacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=2
      AND titulo='El contrabando y sus efectos en la economía nacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',2,
      'El contrabando y sus efectos en la economía nacional',
      'El contrabando como práctica ilegal de importación o exportación sin regulaciones, sus características (operaciones encubiertas, omisión de impuestos, documentación falsa) y consecuencias para el Estado y la economía nacional.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos noticias sobre contrabando (productos básicos desviados a países vecinos) y analizamos cómo afecta a productores y consumidores, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el CONTRABANDO y sus EFECTOS: práctica ilegal, operaciones encubiertas, omisión de aranceles y distorsión de mercados, para comprender su impacto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos completamos un cuadro sobre quién pierde con el contrabando y escribimos una reflexión sobre la cultura tributaria incaica, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el contrabando? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el rechazo al contrabando como compromiso con el desarrollo de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume una postura crítica y responsable de rechazo al contrabando y sus efectos en la economía nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el contrabando, sus características y las consecuencias económicas para el Estado boliviano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora cuadros de análisis y reflexiones sobre los efectos del contrabando en la economía nacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El contrabando daña a todos: entender sus consecuencias.',
      'Investigamos el contrabando, sus características y sus efectos en la economía boliviana.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Elementos básicos de la contabilidad y ecuaciones contables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3
      AND titulo='Elementos básicos de la contabilidad y ecuaciones contables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',3,
      'Elementos básicos de la contabilidad y ecuaciones contables',
      'Contabilidad como técnica y ciencia, elementos básicos (activos, pasivos, patrimonio, ingresos, gastos, capital social) y ecuaciones contables (Activo = Pasivo + Patrimonio; Utilidad = Ingresos - Gastos).',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Visitamos un emprendimiento o tienda local y preguntamos al encargado qué bienes tiene (activos), qué debe (pasivos) y cuánto ha invertido (capital), para plantear una ecuación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la CONTABILIDAD y sus ELEMENTOS: activos, pasivos, patrimonio neto, ingresos, gastos y ecuaciones básica y de resultados, para registrar transacciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un esquema con los elementos contables de un emprendimiento (activos, pasivos, patrimonio) y calculamos la ecuación contable básica, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la contabilidad? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la contabilidad para gestionar emprendimientos con transparencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la transparencia y el orden en el registro contable de unidades productivas comunitarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los elementos básicos de la contabilidad y las ecuaciones contables fundamentales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Calcula ecuaciones contables básicas y elabora esquemas de elementos contables de emprendimientos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los números del negocio: elementos y ecuaciones contables.',
      'Identificamos los elementos básicos de la contabilidad y aplicamos las ecuaciones contables.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La partida doble y catálogo de cuentas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3
      AND titulo='La partida doble y catálogo de cuentas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',3,
      'La partida doble y catálogo de cuentas',
      'La partida doble como doble anotación de movimientos económicos (débito y crédito), el catálogo de cuentas como enumeración organizada de cuentas (activos, pasivos, capital, ingresos, gastos) y el registro contable.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Simulamos la compra de materiales para un emprendimiento (Bs 100 en efectivo) y registramos la partida doble: débito en inventario y crédito en caja, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la PARTIDA DOBLE y CATÁLOGO DE CUENTAS: débito, crédito y cuentas clasificadas (activos, pasivos, capital, ingresos, gastos), para mantener libros ordenados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un catálogo de cuentas para un emprendimiento (caja, inventario, ventas, gastos) y registramos tres transacciones con partida doble, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la partida doble? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el registro contable ordenado para la transparencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con orden y responsabilidad el registro de transacciones usando la partida doble.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la partida doble, el catálogo de cuentas y el registro contable en unidades productivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Registra transacciones con partida doble y elabora catálogos de cuentas para emprendimientos comunitarios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Registrar cada movimiento: partida doble y catálogo de cuentas.',
      'Aplicamos la partida doble y organizamos el catálogo de cuentas en unidades productivas.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ciclo contable: libro diario, mayor y balance de comprobación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3
      AND titulo='Ciclo contable: libro diario, mayor y balance de comprobación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',3,
      'Ciclo contable: libro diario, mayor y balance de comprobación',
      'Ciclo contable completo: balance de apertura, libro diario (registro cronológico con partida doble), libro mayor (traspaso a cuentas), balance de comprobación por sumas y saldos, y generación de estados financieros.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Registramos en un libro diario cinco transacciones de un emprendimiento (ventas, compras, gastos, pagos) con fecha, cuenta, descripción, debe y haber, verificando las sumas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el CICLO CONTABLE: balance de apertura, libro diario (cronológico, partida doble), libro mayor y estados financieros, para gestionar unidades productivas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos el ciclo contable completo de un emprendimiento (diario, mayor y balance de comprobación) con cinco transacciones, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el ciclo contable? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el ciclo contable como sistema de orden y transparencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Demuestra orden, precisión y responsabilidad al desarrollar el ciclo contable de unidades productivas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las etapas del ciclo contable: balance de apertura, diario, mayor y balance de comprobación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora libros diario y mayor, y balance de comprobación con transacciones de emprendimientos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del diario al balance: recorrer el ciclo contable.',
      'Aplicamos el ciclo contable completo desde el libro diario hasta el balance de comprobación.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Introducción a la robótica y morfología de los robots
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3
      AND titulo='Introducción a la robótica y morfología de los robots';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',3,
      'Introducción a la robótica y morfología de los robots',
      'Introducción a la robótica como disciplina multidisciplinaria, leyes de Asimov, clasificación de robots por estructura (poliarticulados, móviles, zoomórficos, androides, híbridos) y morfología (sistemas de control, sensorial y mecánico).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos robots que se usan en Bolivia (robots educativos, competencias First Global) y describimos su morfología, clasificación y función, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la ROBÓTICA y MORFOLOGÍA: leyes de Asimov, poliarticulados, móviles, androides, híbridos, control, sensorial y mecánico, para comprender su estructura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un robot BEAM con materiales reciclables (vaso plástico, motor DC, batería, interruptor, marcadores) donde solo el motor vibre, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre robótica y morfología? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la robótica como disciplina creativa, lógica y tecnológica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra interés, creatividad y respeto al construir robots con materiales del contexto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la robótica, las leyes de Asimov, la clasificación por estructura y la morfología de robots.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Construye robots BEAM con materiales reciclables identificando sistemas de control y mecánico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Robots: estructura, leyes y morfología.',
      'Analizamos la robótica, las leyes de Asimov, la clasificación y morfología de los robots.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Simulación y construcción de robots con plataformas libres
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3
      AND titulo='Simulación y construcción de robots con plataformas libres';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',3,
      'Simulación y construcción de robots con plataformas libres',
      'Programas simuladores de robótica (Tinkercad, Arduino, VEXcode VR, CoppeliaSIM, Open Roberta), plataforma Arduino como hardware libre, componentes electrónicos para robots (sensores, actuadores, procesador).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Ingresamos a Tinkercad o Open Roberta Lab y exploramos el entorno de simulación, identificando componentes (motores, sensores, LED, Arduino) y registrando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la SIMULACIÓN y CONSTRUCCIÓN DE ROBOTS: Tinkercad, Arduino, VEXcode VR, Open Roberta, hardware libre, sensores, actuadores y procesador, para diseñar robots. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas simulamos un robot en Tinkercad que encienda un LED con un sensor de luz (fotorresistencia LDR) y Arduino, guardamos el proyecto y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la simulación de robots? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la robótica como oportunidad para resolver problemas locales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con creatividad y perseverancia los desafíos de la simulación y construcción de robots.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los simuladores de robótica, la plataforma Arduino y los componentes de un robot.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Simula robots en Tinkercad con Arduino, sensores y actuadores, guardando proyectos digitales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Simular y construir robots con Arduino y plataformas libres.',
      'Exploramos simuladores de robótica y la plataforma Arduino para construir robots.',
      'productiva',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Programación de robots con Arduino: conexiones y entornos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3
      AND titulo='Programación de robots con Arduino: conexiones y entornos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',3,
      'Programación de robots con Arduino: conexiones y entornos',
      'Conexiones eléctricas del Arduino (Vin, GND, TX, RX), conexión de sensores y motores, entornos de programación textual (IDE Arduino, variables, setup, loop) y visual (bloques), con proyectos prácticos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Observamos una placa Arduino e identificamos sus pines (Vin, GND, TX, RX, digitales, analógicos), luego en Tinkercad conectamos un sensor y un motor DC, registrando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la PROGRAMACIÓN DE ARDUINO: conexiones (Vin, GND, TX, RX), sensores, motores, PWM, IDE Arduino, variables, setup, loop, bloques y C++, para programar robots. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos diseñamos un plan de innovación con robótica para resolver un problema ambiental, elaboramos un prototipo con materiales reciclados y Arduino, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la programación de Arduino? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la programación para dar vida a robots útiles. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra creatividad y compromiso al diseñar soluciones robóticas para problemas de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las conexiones de Arduino, los entornos de programación y la estructura del código (setup, loop).','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Programa robots con Arduino conectando sensores y motores, usando el IDE y entornos visuales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Programar robots: conexiones, código y entornos de Arduino.',
      'Conectamos componentes y programamos robots usando el IDE de Arduino con entornos textuales y visuales.',
      'creativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Economía familiar: presupuesto, gastos y ahorro
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3
      AND titulo='Economía familiar: presupuesto, gastos y ahorro';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',3,
      'Economía familiar: presupuesto, gastos y ahorro',
      'Economía familiar y presupuesto como registro de ingresos y egresos, tipos de gastos (fijos obligatorios, variables necesarios, discrecionales), el ahorro como acción sistemática y riesgos financieros en la familia.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Conversamos con la familia sobre los ingresos y gastos (alquiler, comida, transporte) y elaboramos una tabla con gastos fijos, variables y discrecionales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la ECONOMÍA FAMILIAR y el AHORRO: presupuesto, ingresos, gastos fijos, variables, discrecionales y riesgos financieros, para gestionar recursos con criterio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un presupuesto mensual para la familia (con ingresos, gastos clasificados y un plan de ahorro) y un plan de ahorro personal, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el presupuesto familiar? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la planificación financiera como hábito que mejora la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad la planificación financiera y el ahorro como hábitos de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la economía familiar, los tipos de gastos y la importancia del ahorro sistemático.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora presupuestos familiares mensuales y planes de ahorro personal con metas a corto plazo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Administrar el dinero de casa: presupuesto y ahorro familiar.',
      'Elaboramos un presupuesto familiar identificando ingresos, gastos y oportunidades de ahorro.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Crédito, microcrédito y medios de pago electrónicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3
      AND titulo='Crédito, microcrédito y medios de pago electrónicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','2°',3,
      'Crédito, microcrédito y medios de pago electrónicos',
      'El crédito como préstamo con interés, tipos de crédito (empresarial, vivienda, PYME, microcrédito, consumo), tasa de interés, medios de pago tradicionales (efectivo, cheques) y electrónicos (transferencias, QR, BDP).',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos qué tipos de crédito ofrecen entidades financieras local (bancos, cooperativas, BDP) y comparamos las tasas de interés en un cuadro comparativo del cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el CRÉDITO y MEDIOS DE PAGO: empresarial, vivienda, PYME, microcrédito, tasa de interés, efectivo, cheques, transferencias, QR y BDP, para pagar con seguridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa mental sobre tipos de crédito y medios de pago, y un cuadro comparativo de tasas de interés de entidades local, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el crédito y los medios de pago? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el crédito responsable como herramienta para emprender. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora el uso responsable del crédito y los medios de pago electrónicos en la economía comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los tipos de crédito, la tasa de interés y los medios de pago tradicionales y electrónicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora cuadros comparativos de tasas de interés y mapas mentales sobre crédito y medios de pago.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pedir prestado y pagar: crédito y medios de pago modernos.',
      'Analizamos los tipos de crédito, la tasa de interés y los medios de pago electrónicos en Bolivia.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Técnica Tecnológica General · 1° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Técnica Tecnológica General, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Historia y entornos digitales de la ofimática
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=1
      AND titulo='Historia y entornos digitales de la ofimática';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',1,
      'Historia y entornos digitales de la ofimática',
      'Historia de la ofimática desde las máquinas de escribir hasta las suites en la nube y entornos digitales, para comprender su evolución y rol productivo actual.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Visitamos una tienda u oficina local y preguntamos qué programas usan para registrar ventas (Word, Excel, facturadores), y anotamos las respuestas en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la OFIMÁTICA: máquinas de escribir, suites en la nube, entornos digitales y evolución con internet, para comprender su rol productivo actual. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos una infografía digital (Canva o PowerPoint) sobre la evolución de la ofimática y la socializamos en clase con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la ofimática? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la ofimática como herramienta clave para producir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de la ofimática en los procesos productivos de su contexto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica la historia y los entornos digitales de la ofimática y su evolución tecnológica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora infografías digitales sobre la evolución de la ofimática usando herramientas tecnológicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la máquina de escribir a la nube.',
      'Recorremos la evolución de la ofimática y sus entornos digitales hasta la nube.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Procesadores de texto y hojas de cálculo aplicados a emprendimientos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=1
      AND titulo='Procesadores de texto y hojas de cálculo aplicados a emprendimientos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',1,
      'Procesadores de texto y hojas de cálculo aplicados a emprendimientos',
      'Procesadores de texto (Word, Google Docs) y hojas de cálculo (Excel, Calc) aplicados a la gestión de emprendimientos comunitarios: planillas, inventarios y facturas.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Conversamos con un emprendedor del barrio sobre cómo registra ventas y gastos (cuadernos, planillas Excel, facturas), y anotamos qué herramientas usa y le faltan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos PROCESADORES DE TEXTO y HOJAS DE CÁLCULO: documentos, tipografías, fórmulas, funciones, planillas e inventarios, para gestionar emprendimientos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un informe en Word con la idea de emprendimiento y una planilla en Excel con facturas e inventario, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre Word y Excel? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos las herramientas ofimáticas como apoyo para emprender. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad el uso de herramientas ofimáticas para la gestión productiva.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las funciones de procesadores de texto y hojas de cálculo aplicadas a emprendimientos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora documentos y planillas de cálculo para gestionar inventarios y facturas de un emprendimiento.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Word y Excel al servicio de nuestra idea de negocio.',
      'Aplicamos procesadores de texto y hojas de cálculo para gestionar un emprendimiento comunitario.',
      'productiva',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Presentaciones multimedia y bases de datos ofimáticas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=1
      AND titulo='Presentaciones multimedia y bases de datos ofimáticas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',1,
      'Presentaciones multimedia y bases de datos ofimáticas',
      'Herramientas de presentación multimedia (PowerPoint, Google Slides) y bases de datos (Access, MySQL) para promocionar productos y centralizar información de emprendimientos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Observamos presentaciones publicitarias de productos bolivianos (videos, diapositivas, catálogos) y discutimos cuál llama más nuestra atención, registrando datos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos PRESENTACIONES MULTIMEDIA y BASES DE DATOS: texto, gráficos, animación, tablas, consulta SQL, almacenamiento, para promocionar y gestionar datos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas creamos una presentación PowerPoint para promocionar un producto comunitario y una base de datos en Access con tablas, socializando con creatividad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre presentaciones y bases de datos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las multimedia como medio de promoción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Demuestra creatividad e iniciativa al diseñar presentaciones multimedia para productos comunitarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Distingue las funciones de presentaciones multimedia y bases de datos en la gestión de información.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Construye presentaciones multimedia y bases de datos simples para promocionar y organizar productos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Presentar y organizar la información de nuestro emprendimiento.',
      'Creamos presentaciones multimedia y bases de datos para promocionar y organizar emprendimientos.',
      'creativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ciencia, técnica y tecnología: conceptos fundamentales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=1
      AND titulo='Ciencia, técnica y tecnología: conceptos fundamentales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',1,
      'Ciencia, técnica y tecnología: conceptos fundamentales',
      'Conceptos de ciencia, técnica y tecnología, sus diferencias y su relación en la vida cotidiana y productiva, con ejemplos del contexto boliviano y ancestral.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Observamos imágenes de tecnologías ancestrales y modernas de Bolivia (acequias, molinos, computadoras) e identificamos similitudes y diferencias, respondiendo en clase. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos CIENCIA, TÉCNICA y TECNOLOGÍA: conocimiento organizado, procedimientos prácticos, saber científico aplicado, para comprender su impacto cotidiano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa mental sobre ciencia, técnica y tecnología con ejemplos del contexto boliviano (chuño, tacú, acequias) y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre ciencia y técnica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la tecnología como puente entre saber y hacer. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Respeta las técnicas y tecnologías propias y ancestrales de las comunidades bolivianas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los conceptos de ciencia, técnica y tecnología y sus diferencias fundamentales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas mentales que relacionan ciencia, técnica y tecnología con ejemplos del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comprender la ciencia, la técnica y la tecnología en nuestra vida.',
      'Distinguimos ciencia, técnica y tecnología y su impacto en la vida cotidiana y productiva.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La técnica como sistema y sus clases
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=1
      AND titulo='La técnica como sistema y sus clases';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',1,
      'La técnica como sistema y sus clases',
      'Sistema técnico (artefacto + materiales + energía + usuario), clases de técnicas (artesanal, semi-industrial, industrial) y elementos comunes: imaginación, conocimiento, destreza y producción.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Visitamos un taller artesanal local (textilería, carpintería, cerámica) y observamos cómo se organiza el trabajo: herramientas, materiales y quien opera, registrando datos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el SISTEMA TÉCNICO y sus CLASES: artefacto, materiales, energía, usuario, artesanal, semi-industrial e industrial, para comprender procesos productivos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un cuadro comparativo de clases de técnicas con ejemplos bolivianos (tejido jalqa, confección, fábrica textil) y lo presentamos con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el sistema técnico? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la técnica como sistema que organiza la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora el trabajo artesanal y sus técnicas como expresión de la diversidad cultural boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica el sistema técnico, sus elementos y las clases de técnicas con ejemplos del contexto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora cuadros comparativos sobre clases de técnicas aplicadas a procesos productivos locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De lo artesanal a lo industrial: entender la técnica como sistema.',
      'Analizamos el sistema técnico y las clases de técnicas desde lo artesanal hasta lo industrial.',
      'productiva',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Materias primas y clasificación de materiales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=1
      AND titulo='Materias primas y clasificación de materiales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',1,
      'Materias primas y clasificación de materiales',
      'Materias primas (aire, agua, rocas, petróleo, vegetales, animales) y clasificación de materiales: naturales, artificiales, sintéticos y compuestos, con ejemplos del contexto boliviano.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Recorremos la comunidad y recolectamos muestras de materiales (madera, arcilla, tela, plástico, metal) que clasificamos según su origen, registrando en una tabla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos MATERIAS PRIMAS y CLASIFICACIÓN DE MATERIALES: aire, agua, rocas, petróleo, vegetales, animales, naturales, artificiales, para identificar recursos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un mural clasificatorio con muestras de materiales del contexto (lana, cuero, tetrabrik, fibra óptica) y lo socializamos en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre materias primas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las materias primas como base de la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Respeta y valora los recursos naturales como materias primas de la producción regional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica las materias primas y clasifica los materiales según su origen y propiedades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora murales clasificatorios con muestras de materiales del contexto comunitario.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la naturaleza al producto: materias primas y materiales.',
      'Investigamos las materias primas y clasificamos los materiales según su origen y transformación.',
      'investigativa',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Propiedades físicas, químicas y mecánicas de los materiales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=1
      AND titulo='Propiedades físicas, químicas y mecánicas de los materiales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',1,
      'Propiedades físicas, químicas y mecánicas de los materiales',
      'Propiedades físicas (olor, color, densidad), químicas (oxidación, combustión) y mecánicas (fragilidad, dureza, flexibilidad, elasticidad) de los materiales, con ejemplos y experimentación.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Manipulamos objetos de casa (vaso de vidrio, liga, clavo, madera) y observamos qué pasa al doblarlos, golpearlos o exponerlos al agua, registrando en una ficha. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos PROPIEDADES DE LOS MATERIALES: físicas (olor, color, densidad), químicas (oxidación, combustión) y mecánicas (dureza, flexibilidad), para seleccionarlos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos una ficha de propiedades de materiales del contexto (lana, cuero, plástico, metal) con pruebas de dureza y flexibilidad, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre las propiedades? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las propiedades como criterio para elegir materiales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra curiosidad y rigor al experimentar las propiedades de los materiales del entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las propiedades físicas, químicas y mecánicas de los materiales y su importancia técnica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Realiza pruebas experimentales para identificar propiedades mecánicas de materiales del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer cómo se comportan los materiales ante las fuerzas y el entorno.',
      'Experimentamos las propiedades físicas, químicas y mecánicas de los materiales del contexto.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Cadena productiva e impacto ambiental de los procesos de transformación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=1
      AND titulo='Cadena productiva e impacto ambiental de los procesos de transformación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',1,
      'Cadena productiva e impacto ambiental de los procesos de transformación',
      'Cadena productiva (extracción, transformación, comercialización), procesos de transformación de metales, madera, petróleo, textiles y alimentos, y su impacto ambiental en Bolivia.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Visitamos un emprendimiento de transformación de alimentos del contexto (mermelada, queso, pan) y aplicamos una entrevista sobre cómo obtiene la materia prima y residuos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos CADENA PRODUCTIVA e IMPACTO AMBIENTAL: extracción, transformación, comercialización, contaminación del aire, agua y suelo, para comprender el ciclo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un mapa de la cadena productiva de un alimento del contexto (de la materia prima al consumidor) identificando el impacto ambiental, y socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la cadena productiva? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el cuidado ambiental como parte de producir responsablemente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume una actitud crítica y responsable ante el impacto ambiental de los procesos productivos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica las fases de la cadena productiva y el impacto ambiental de los procesos de transformación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas de cadena productiva identificando procesos de transformación e impacto ambiental.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la materia prima al producto: cuidar la cadena productiva.',
      'Analizamos la cadena productiva y el impacto ambiental de los procesos de transformación en Bolivia.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Herramientas manuales y eléctricas para la producción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2
      AND titulo='Herramientas manuales y eléctricas para la producción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',2,
      'Herramientas manuales y eléctricas para la producción',
      'Herramientas manuales (martillo, destornillador, alicate) y eléctricas o mecánicas (taladro, sierra circular, lijadora), sus usos y aplicaciones en talleres y procesos productivos del contexto.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Revisamos la caja de herramientas de casa o taller del barrio (martillo, destornillador, taladro, sierra) y clasificamos cuáles son manuales y eléctricas, en una tabla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos las HERRAMIENTAS: manuales (martillo, destornillador, alicate) y eléctricas (taladro, sierra circular, lijadora), para seleccionar la adecuada en cada tarea. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos construimos un mecanismo sencillo con material reutilizable usando herramientas manuales y eléctricas (polea, palanca), socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre las herramientas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las herramientas como extensión de nuestras manos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Respeta las normas de seguridad en el uso de herramientas manuales y eléctricas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Distingue las herramientas manuales de las eléctricas y comprende sus aplicaciones productivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Construye mecanismos sencillos utilizando herramientas manuales y eléctricas con material reutilizable.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Elegir y usar las herramientas correctas para cada tarea.',
      'Clasificamos y usamos herramientas manuales y eléctricas en procesos productivos del contexto.',
      'productiva',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Mecanismos de transmisión y transformación de movimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2
      AND titulo='Mecanismos de transmisión y transformación de movimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',2,
      'Mecanismos de transmisión y transformación de movimiento',
      'Mecanismos de transmisión (palanca, polea, engranaje, leva, tornillo) y de transformación de movimiento (embrague, biela-manivela, torno), con aplicaciones en máquinas y dispositivos cotidianos.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Observamos bicicletas, molinos o juguetes con mecanismos locales e identificamos cómo se transmite el movimiento (pedales, cadena, engranajes), dibujando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos MECANISMOS DE TRANSMISIÓN y TRANSFORMACIÓN: palanca, polea, engranaje, leva, tornillo, biela-manivela, embrague, para comprender cómo se transfiere el movimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas construimos un mecanismo de transmisión (polea o engranaje) con materiales reciclables (cartón, tapas, elásticos) y lo presentamos con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre los mecanismos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los mecanismos como base del funcionamiento de las máquinas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra interés y curiosidad al analizar el funcionamiento de mecanismos en máquinas cotidianas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende cómo los mecanismos de transmisión y transformación operan en máquinas y dispositivos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Construye mecanismos de transmisión y transformación con materiales reciclables del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Transmitir y transformar el movimiento con mecanismos.',
      'Analizamos mecanismos de transmisión y transformación de movimiento en máquinas y dispositivos.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Mecanismos auxiliares y clasificación de máquinas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2
      AND titulo='Mecanismos auxiliares y clasificación de máquinas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',2,
      'Mecanismos auxiliares y clasificación de máquinas',
      'Mecanismos auxiliares (frenos, refrigeración, control, alimentación) y clasificación de máquinas según complejidad, utilidad y funcionamiento (simples, complejas, térmicas, automáticas, CNC).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos qué máquinas hay en talleres o fábricas del departamento (licuadora industrial, torno CNC, tractor) y clasificamos según su funcionamiento, en una tabla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos MECANISMOS AUXILIARES y CLASIFICACIÓN DE MÁQUINAS: frenos, refrigeración, control, alimentación, simples, térmicas, automáticas, CNC, para comprender su rol. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un catálogo ilustrado de máquinas locales clasificadas por funcionamiento (manuales, semiautomáticas, automáticas, CNC) y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre máquinas y mecanismos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las máquinas como motor del desarrollo productivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de las máquinas y equipos en el desarrollo industrial de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica los mecanismos auxiliares y clasifica las máquinas según su complejidad y funcionamiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora catálogos ilustrados clasificando máquinas de su región según su funcionamiento.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comprender los mecanismos auxiliares y clasificar las máquinas.',
      'Estudiamos los mecanismos auxiliares y la clasificación de máquinas según su funcionamiento.',
      'productiva',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Estructura y clasificación de los robots
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2
      AND titulo='Estructura y clasificación de los robots';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',2,
      'Estructura y clasificación de los robots',
      'Estructura de un robot (estructura mecánica, actuadores, control, extremo de brazo) y clasificación por cronología (cinco generaciones), movilidad y función o sector productivo.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Observamos videos o imágenes de robots industriales, domésticos, educativos y médicos usados en Bolivia y el mundo, identificando sus partes principales en una ficha. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos ESTRUCTURA y CLASIFICACIÓN DE ROBOTS: estructura mecánica, actuadores, control, extremo de brazo, cinco generaciones, movilidad, para comprender su evolución. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos una maqueta de robot con materiales reciclables (cartón, tapas, motor) identificando sus partes, y la presentamos con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre los robots? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la robótica como herramienta que transforma la industria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra interés y apertura ante los avances de la robótica y su impacto en la sociedad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica la estructura de un robot y clasifica los robots según su generación, movilidad y función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Construye maquetas de robots con materiales reciclables identificando sus componentes principales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer a los robots: estructura, tipos y aplicaciones.',
      'Analizamos la estructura y clasificación de los robots según su generación, movilidad y función.',
      'investigativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Análisis histórico cultural y morfológico de objetos tecnológicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2
      AND titulo='Análisis histórico cultural y morfológico de objetos tecnológicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',2,
      'Análisis histórico cultural y morfológico de objetos tecnológicos',
      'Análisis histórico cultural (evolución e influencia cultural) y análisis morfológico (forma, aspecto, características visibles) de objetos tecnológicos del contexto, como herramientas y electrodomésticos.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Traemos de casa un objeto tecnológico simple o compuesto (martillo, licuadora, radio) y observamos su forma, materiales y evolución histórica, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el ANÁLISIS HISTÓRICO CULTURAL y MORFOLÓGICO: evolución, influencia cultural, forma, aspecto y características visibles, para comprender su diseño y uso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos la ficha técnica de un objeto tecnológico del contexto con análisis histórico cultural y morfológico (radio, teléfono), socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el análisis de objetos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los objetos como expresión cultural y técnica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora el contexto cultural e histórico de los objetos tecnológicos de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el análisis histórico cultural y morfológico de objetos tecnológicos y sus criterios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora fichas técnicas con análisis histórico cultural y morfológico de objetos del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mirar los objetos tecnológicos desde su historia y su forma.',
      'Realizamos análisis histórico cultural y morfológico de objetos tecnológicos del contexto.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Análisis estructural y funcional de objetos tecnológicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2
      AND titulo='Análisis estructural y funcional de objetos tecnológicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',2,
      'Análisis estructural y funcional de objetos tecnológicos',
      'Análisis estructural (descomposición en partes, interconexiones) y análisis funcional y de funcionamiento (funciones específicas, operación, costo de operación) de objetos tecnológicos compuestos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Desarmamos con cuidado un objeto tecnológico de casa (juguete con mecanismos, radio, ventilador) e identificamos sus partes, conexiones y funciones, registrando datos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el ANÁLISIS ESTRUCTURAL y FUNCIONAL: descomposición en partes, interconexiones, funciones, operación, costo y desempeño, para comprender cómo opera el objeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un diagrama de despiece de un objeto tecnológico (con sus partes identificadas y funciones) y lo presentamos en clase con participación activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el análisis estructural? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el análisis como método para comprender y mejorar objetos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Demuestra cuidado y precisión al desarmar y analizar objetos tecnológicos del entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el análisis estructural y funcional de objetos tecnológicos y su relación de componentes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Realiza diagramas de despiece identificando partes y funciones de objetos tecnológicos compuestos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Desarmar y entender cómo funciona un objeto tecnológico.',
      'Realizamos análisis estructural y funcional de objetos tecnológicos compuestos del contexto.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Análisis tecnológico y económico de objetos tecnológicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2
      AND titulo='Análisis tecnológico y económico de objetos tecnológicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',2,
      'Análisis tecnológico y económico de objetos tecnológicos',
      'Análisis tecnológico (materiales, sistemas de control, electrónica) y análisis económico (costos de producción, materiales, mano de obra, precio de venta) de objetos tecnológicos del contexto boliviano.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos el costo y materiales de un objeto fabricado en Bolivia (mueble de madera, herramienta de metal, tela) y registramos datos sobre mano de obra y precio de venta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el ANÁLISIS TECNOLÓGICO y ECONÓMICO: materiales, control, electrónica, costos, mano de obra, embalaje, transporte, precio de venta, para evaluar viabilidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un informe de análisis tecnológico y económico de un objeto productivo del contexto (con costos y materiales), socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre los costos de los objetos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el análisis económico para emprender con criterio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume una actitud analítica y crítica al evaluar los costos de producción de objetos tecnológicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende el análisis tecnológico y económico de objetos y su relación con la viabilidad productiva.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora informes de análisis tecnológico y económico con cálculos de costos de objetos del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Evaluar la tecnología y el costo de los objetos que usamos.',
      'Aplicamos análisis tecnológico y económico a objetos tecnológicos del contexto productivo.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Análisis comparativo, relacional y despiece de objetos tecnológicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2
      AND titulo='Análisis comparativo, relacional y despiece de objetos tecnológicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',2,
      'Análisis comparativo, relacional y despiece de objetos tecnológicos',
      'Análisis comparativo (similitudes y diferencias entre productos), análisis relacional y de impacto ambiental, y despiece o dibujo de despiece del objeto tecnológico con perspectiva explosionada.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Comparamos dos objetos tecnológicos similares de marcas distintas (dos licuadoras, dos teléfonos) e identificamos diferencias en función, forma e impacto ambiental. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el ANÁLISIS COMPARATIVO, RELACIONAL y DESPIECE: similitudes, diferencias, impacto en sociedad y medio ambiente, dibujo explosionado, para evaluar objetos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un dibujo de despiece (perspectiva explosionada) de un objeto tecnológico y un análisis comparativo con otro similar, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el análisis comparativo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos el análisis integral para crear y mejorar objetos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Respeta el medio ambiente al evaluar el impacto de los objetos tecnológicos en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Distingue los tipos de análisis de objetos tecnológicos y comprende el despiece como herramienta de diseño.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Realiza dibujos de despiece y análisis comparativo de objetos tecnológicos con perspectiva explosionada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comparar, evaluar el impacto y dibujar el despiece de objetos.',
      'Aplicamos análisis comparativo, relacional y de despiece a objetos tecnológicos del contexto.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Introducción y características del dibujo técnico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=3
      AND titulo='Introducción y características del dibujo técnico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',3,
      'Introducción y características del dibujo técnico',
      'Introducción al dibujo técnico, diferencia con dibujo artístico, características (precisión, normas internacionales, información completa, instrumentos específicos) y aplicaciones en arquitectura, mecánica y electricidad.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Comparamos un dibujo a mano alzada con un plano técnico de una vivienda o pieza mecánica del contexto e identificamos diferencias de precisión y normas, en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el DIBUJO TÉCNICO: diferencia con el artístico, precisión, normas internacionales, información completa, instrumentos, para comunicar diseños productivos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas realizamos un dibujo técnico básico de un objeto del contexto (viga, mesa, pieza) usando escuadras, regla y lápiz, y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el dibujo técnico? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos el dibujo técnico como lenguaje universal de la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Demuestra precisión y orden al realizar dibujos técnicos con instrumentos básicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las características del dibujo técnico y sus diferencias con el dibujo artístico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Realiza dibujos técnicos básicos de objetos del contexto usando escuadras, regla y compás.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Trazar con precisión: el lenguaje del dibujo técnico.',
      'Introducimos el dibujo técnico, sus características y aplicaciones en la producción.',
      'productiva',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Rotulado, caligrafía técnica y plegado de planos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=3
      AND titulo='Rotulado, caligrafía técnica y plegado de planos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',3,
      'Rotulado, caligrafía técnica y plegado de planos',
      'Rotulado y caligrafía técnica (Gótico Comercial, DIN 16 y DIN 17), tipos de líneas en dibujo técnico (gruesa, fina, segmentada, trazo y punto) y plegado de planos según norma DIN (A0 a A4).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Escribimos el abecedario con caligrafía técnica (Gótico Comercial) en hojas bond usando lápices de distintos grados (HB, 2H, 2B), y practicamos trazos de líneas en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos ROTULADO, CALIGRAFÍA TÉCNICA y PLEGADO: Gótico Comercial, DIN 16, DIN 17, línea gruesa, fina, segmentada, formatos A0-A4, para presentar planos con normas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un plano con rotulado, tipos de líneas y plegado correcto (formato A4) de un objeto del contexto, socializándolo con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre rotulado y líneas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos las normas del dibujo técnico como lenguaje universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra orden y dedicación al practicar la caligrafía técnica y el rotulado de planos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica los tipos de líneas, caligrafía técnica y formatos de plegado de planos según normas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Realiza planos con rotulado, tipos de líneas y plegado correcto aplicando normas del dibujo técnico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Letras, líneas y pliegues: la norma del dibujo técnico.',
      'Practicamos rotulado, caligrafía técnica, tipos de líneas y plegado de planos según normas.',
      'productiva',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Origen y evolución de los sistemas automáticos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=3
      AND titulo='Origen y evolución de los sistemas automáticos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',3,
      'Origen y evolución de los sistemas automáticos',
      'Origen de la automatización desde la prehistoria (rueda, palanca), energía animal y renovable, mecanismos de relojería, autómatas y primeros robots como Elektro, hasta la automatización moderna.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos en internet o biblioteca sobre el robot Elektro y los primeros autómatas, y elaboramos una ficha de lectura con datos clave sobre la automatización. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos el ORIGEN DE LOS SISTEMAS AUTOMÁTICOS: rueda, palanca, energía animal y renovable, mecanismos de relojería, autómatas, Elektro, para comprender la evolución. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos una línea de tiempo ilustrada sobre la evolución de los sistemas automáticos (rueda, relojes, Elektro, robots) y la socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre el origen de la automatización? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la automatización como producto del ingenio humano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora el ingenio humano y la evolución histórica de la automatización en beneficio de la sociedad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica el origen y la evolución de los sistemas automáticos desde la prehistoria hasta la actualidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora líneas de tiempo ilustradas sobre la evolución de los sistemas automáticos con datos investigados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la rueda al robot: el origen de la automatización.',
      'Recorremos la historia y evolución de los sistemas automáticos desde sus orígenes.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Tipos de sistemas automáticos y de control
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=3
      AND titulo='Tipos de sistemas automáticos y de control';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',3,
      'Tipos de sistemas automáticos y de control',
      'Tipos de sistemas automáticos según aplicación (secuenciales, continuos, discretos, combinados), según control (lazo abierto, lazo cerrado) y según automatización (fija, programable, flexible).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Identificamos sistemas automáticos de nuestra vida cotidiana (lavadora, semáforo, termostato) y discutimos si son de lazo abierto o cerrado, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos TIPOS DE SISTEMAS AUTOMÁTICOS: secuenciales, continuos, discretos, lazo abierto, lazo cerrado, automatización fija, programable, para clasificar sistemas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un cuadro clasificatorio de sistemas automáticos del contexto (lavadora, semáforo, robot) indicando tipo de control, y lo socializamos en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre los tipos de sistemas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos los sistemas automáticos como herramientas que facilitan la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Muestra interés y análisis al identificar sistemas automáticos en su entorno cotidiano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los tipos de sistemas automáticos según aplicación, control y nivel de automatización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora cuadros clasificatorios de sistemas automáticos del contexto según su tipo de control.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Clasificar los sistemas automáticos y su tipo de control.',
      'Analizamos los tipos de sistemas automáticos según su aplicación, control y automatización.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Automatización en procesos productivos y sistemas programables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=3
      AND titulo='Automatización en procesos productivos y sistemas programables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',3,
      'Automatización en procesos productivos y sistemas programables',
      'Procesos de automatización en la industria manufacturera, PLC y PAC como sistemas programables, y aplicaciones en empresas y fábricas para el control y la producción con eficiencia.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos qué procesos automatizados existen en fábricas de Bolivia (embotellado, envasado, ensamblaje) y registramos cómo los PLC controlan las máquinas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos la AUTOMATIZACIÓN INDUSTRIAL y SISTEMAS PROGRAMABLES: manufactura, PLC, PAC, control, sensores, actuadores, para comprender la industria 4.0. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un diagrama de un proceso automatizado de producción de alimentos (sensores, controlador, actuadores, salida) y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la automatización industrial? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos la automatización como oportunidad productiva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume una postura crítica sobre el impacto de la automatización en el empleo y la industria nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende los procesos de automatización industrial y el rol de los sistemas programables (PLC, PAC).','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora diagramas de procesos automatizados identificando sensores, controladores y actuadores.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Automatizar para producir mejor: PLC y sistemas programables.',
      'Analizamos la automatización de procesos productivos y los sistemas programables industriales.',
      'productiva',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Corriente eléctrica y magnitudes eléctricas fundamentales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=3
      AND titulo='Corriente eléctrica y magnitudes eléctricas fundamentales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',3,
      'Corriente eléctrica y magnitudes eléctricas fundamentales',
      'Corriente eléctrica (continua y alterna), generadores de electricidad (hidroeléctrica, termoeléctrica, eólica, solar, nuclear) y magnitudes eléctricas: tensión, intensidad, resistencia y potencia con sus unidades.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Investigamos qué plantas generadoras de electricidad existen en Bolivia (hidroeléctricas, termoeléctricas, solares, eólicas) y registramos datos con ubicación y tipo de energía. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos CORRIENTE ELÉCTRICA y MAGNITUDES: corriente continua y alterna, tensión (voltios), intensidad (amperios), resistencia, potencia, para comprender la electricidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas elaboramos un mapa de Bolivia ubicando las plantas generadoras de electricidad e identificamos las magnitudes de un dispositivo del contexto, socializando. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre la corriente eléctrica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la electricidad como recurso para el desarrollo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Valora la importancia de la energía eléctrica y las fuentes renovables para el desarrollo sostenible.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende la corriente eléctrica, sus magnitudes y los tipos de plantas generadoras de electricidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora mapas ubicando plantas generadoras de electricidad en Bolivia y mide magnitudes eléctricas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Entender la electricidad: corriente, magnitudes y generación.',
      'Estudiamos la corriente eléctrica, sus magnitudes y las plantas generadoras de Bolivia.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Simbología eléctrica y herramientas del electricista
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=3
      AND titulo='Simbología eléctrica y herramientas del electricista';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',3,
      'Simbología eléctrica y herramientas del electricista',
      'Simbología eléctrica normalizada (unifilar y multifilar, IEC 60617 y NB 777) y herramientas e instrumentos del electricista: alicates, destornilladores, multímetro, pinza amperimétrica y busca polo.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Observamos un plano eléctrico de casa o escuela e identificamos símbolos (interruptor, lámpara, tomacorriente) usando la norma NB 777, registrando en una tabla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos SIMBOLOGÍA ELÉCTRICA y HERRAMIENTAS: símbolos unifilares y multifilares, interruptor, lámpara, alicates, multímetro, pinza amperimétrica, para leer planos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En grupos elaboramos un plano eléctrico simbólico de una habitación con interruptores y lámparas (norma NB 777) e identificamos herramientas, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre simbología eléctrica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Valoramos la simbología para entender instalaciones eléctricas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Respeta las normas eléctricas bolivianas al interpretar planos y usar herramientas del electricista.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Identifica la simbología eléctrica normalizada y las herramientas e instrumentos del electricista.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Elabora planos eléctricos con simbología normalizada de habitaciones del contexto comunitario.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Leer planos eléctricos y usar las herramientas del electricista.',
      'Aprendemos la simbología eléctrica normalizada y las herramientas básicas del electricista.',
      'productiva',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Circuitos en serie, paralelo y mixto: simulación y normas de seguridad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=3
      AND titulo='Circuitos en serie, paralelo y mixto: simulación y normas de seguridad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Técnica Tecnológica General','1°',3,
      'Circuitos en serie, paralelo y mixto: simulación y normas de seguridad',
      'Circuitos eléctricos en serie, paralelo y mixto, sus características y cálculos, software de simulación (Proteus, Tinkercad, Cade Simu) y normas de seguridad en instalaciones eléctricas (NB 777, NEC).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Práctica','Ingresamos a Tinkercad o Cade Simu y armamos un circuito con pilas, cables y lámparas en serie y paralelo, observando qué pasa al desconectar una, en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Teoría','Sistematizamos CIRCUITOS EN SERIE, PARALELO y MIXTO: suma de voltajes, intensidad constante, divisores de corriente, leyes de Ohm y Kirchhoff, para diseñar con seguridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Producción','En parejas simulamos un circuito mixto en Tinkercad o Cade Simu (con lámparas en serie y paralelo) y elaboramos un cartel con normas de seguridad, socializando en clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Técnica Tecnológica General','Valoración','¿Qué aprendí sobre los circuitos eléctricos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Asumimos las normas de seguridad al trabajar con electricidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SER','Asume con responsabilidad las normas de seguridad al trabajar con circuitos eléctricos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','SABER','Comprende las características de los circuitos en serie, paralelo y mixto y las normas de seguridad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Técnica Tecnológica General','HACER','Simula circuitos en serie, paralelo y mixto usando software y aplica normas de seguridad eléctrica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diseñar y simular circuitos eléctricos con seguridad.',
      'Construimos y simulamos circuitos en serie, paralelo y mixto aplicando normas de seguridad.',
      'productiva',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

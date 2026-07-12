-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Biología-Geografía · 2° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Ciencias Naturales, 2° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La sexualidad humana integral en la adolescencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=1
      AND titulo='La sexualidad humana integral en la adolescencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',1,
      'La sexualidad humana integral en la adolescencia',
      'Aborda la sexualidad como dimensión central del ser humano: sus componentes biológicos, emocionales, de género y socioculturales. Sirve para vivir la adolescencia con identidad y criterio propios.',
      1, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de situaciones cotidianas de nuestra comunidad (cambios del cuerpo, presión del grupo, mensajes en redes) y conversamos con respeto sobre qué entendemos por sexualidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la SEXUALIDAD INTEGRAL: sus dimensiones biológica, emocional, de género, reproductiva y sociocultural, para comprendernos y cuidar nuestra salud con criterio propio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mural de dimensiones de la sexualidad con ejemplos respetuosos, y lo compartimos con el curso promoviendo un diálogo abierto y sin tabúes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las dimensiones de la sexualidad? ¿Cómo lo aprendí al dialogar con mis compañeros? ¿Para qué me sirve en mi comunidad, donde a veces es un tabú? ¿Qué dificultades tuve al expresarme? Concluimos que comprender nuestra sexualidad de manera integral fortalece nuestra identidad y autocuidado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos una actitud de respeto y apertura al hablar de sexualidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las dimensiones biológica, emocional, de género y sociocultural de la sexualidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Representamos las dimensiones de la sexualidad en un producto comunicable.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Crecer con identidad, decidir con criterio.',
      'Reconocemos la sexualidad como parte integral de la vida y la salud.',
      'cultural',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema de apego y la biología de las relaciones afectivas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=1
      AND titulo='El sistema de apego y la biología de las relaciones afectivas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',1,
      'El sistema de apego y la biología de las relaciones afectivas',
      'Estudia la base hormonal del apego (oxitocina, dopamina, estrógenos, testosterona) y las señales de alerta en las relaciones. Sirve para construir vínculos sanos y prevenir la violencia.',
      1, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de historias cercanas de noviazgo adolescente (celos, chantaje emocional, «red flags») y reflexionamos sobre qué conductas nos hacen sentir seguras y cuáles nos alertan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el APEGO: hormonas como la oxitocina y la dopamina que generan vínculo y placer, y las señales de violencia física, sexual o psicológica que debemos reconocer. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Diseñamos en parejas una guía visual de vínculos sanos frente a vínculos violentos, y la difundimos en la comunidad educativa para prevenir el maltrato. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la base biológica del apego? ¿Cómo lo aprendí analizando casos? ¿Para qué me sirve en mi comunidad para prevenir la violencia? ¿Qué dificultades tuve al reconocer las señales de alerta? Concluimos que entender la química del afecto nos ayuda a construir relaciones respetuosas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos las relaciones afectivas basadas en el respeto y el buen trato.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Relacionamos las hormonas del apego con las conductas afectivas y sus señales de alerta.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una guía preventiva para distinguir vínculos sanos de vínculos violentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vínculos que cuidan, no que lastiman.',
      'Comprendemos la química del afecto y detectamos señales de alerta.',
      'integrada',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Reproducción humana y prevención del embarazo adolescente
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=1
      AND titulo='Reproducción humana y prevención del embarazo adolescente';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',1,
      'Reproducción humana y prevención del embarazo adolescente',
      'Analiza el ciclo menstrual, los métodos de planificación familiar y los factores de riesgo del embarazo a temprana edad. Sirve para tomar decisiones informadas y cuidar la vida.',
      2, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de datos reales de embarazo adolescente en Bolivia (cifras de nuestra región, casos de deserción escolar) y nos preguntamos qué factores los provocan y cómo prevenirlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la REPRODUCCIÓN HUMANA: ciclo menstrual, fecundación, métodos anticonceptivos y factores de riesgo del embarazo adolescente, para tomar decisiones responsables. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Investigamos en fuentes de salud y elaboramos en grupos un tríptico informativo sobre prevención, que compartimos con estudiantes menores y la familia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la reproducción y sus riesgos? ¿Cómo lo aprendí investigando datos reales? ¿Para qué me sirve en mi comunidad, donde hay embarazos tempranos? ¿Qué dificultades tuve al buscar información confiable? Concluimos que la información oportuna previene riesgos para la vida de las adolescentes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos con responsabilidad el cuidado de nuestra salud reproductiva.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Describimos el proceso reproductivo y los factores de riesgo del embarazo adolescente.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Producimos material informativo de prevención con datos confiables.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer mi cuerpo, proyectar mi futuro.',
      'Investigamos la reproducción y los riesgos del embarazo adolescente.',
      'investigativa',6,'tecnológicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La alimentación y los nutrientes que requieren los seres vivos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=1
      AND titulo='La alimentación y los nutrientes que requieren los seres vivos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',1,
      'La alimentación y los nutrientes que requieren los seres vivos',
      'Estudia la nutrición como proceso vital, la digestión y el transporte de nutrientes a las células. Sirve para valorar la alimentación como sostén del funcionamiento del organismo.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de nuestra dieta diaria y alimentos andinos (quinua, tarwi, chuño, papa) y observamos qué comemos, cómo el cuerpo lo procesa y para qué nos sirve cada bocado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la NUTRICIÓN: proceso por el que las células reciben energía y sustancias mediante la digestión, la absorción y el transporte por la sangre, para sostener la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un menú semanal equilibrado con alimentos locales y explicamos qué aporta cada uno, socializándolo con nuestras familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre cómo el cuerpo aprovecha los alimentos? ¿Cómo lo aprendí analizando mi dieta? ¿Para qué me sirve en mi comunidad para alimentarme mejor? ¿Qué dificultades tuve al identificar los nutrientes? Concluimos que una buena alimentación con productos locales sostiene la vida y la salud. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la alimentación saludable con productos de nuestra tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la nutrición como proceso de obtención y transporte de nutrientes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Diseñamos un menú equilibrado con alimentos andinos justificando su aporte.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cuerpo trabaja en equipo para vivir.',
      'Comprendemos cómo los nutrientes sostienen las funciones vitales.',
      'productiva',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Clasificación de los nutrientes y el arco de la alimentación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=1
      AND titulo='Clasificación de los nutrientes y el arco de la alimentación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',1,
      'Clasificación de los nutrientes y el arco de la alimentación',
      'Clasifica los nutrientes en energéticos, constructores y reguladores según el arco de la alimentación. Sirve para armar dietas balanceadas y evitar excesos o carencias.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de una feria de alimentos del mercado local (frutas, cereales, carnes, verduras) y jugamos a clasificarlos según lo que aportan a nuestro cuerpo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los NUTRIENTES: energéticos (carbohidratos, grasas), constructores (proteínas) y reguladores (vitaminas, minerales) según el arco de la alimentación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un arco de la alimentación con recortes o alimentos reales y lo exponemos, recomendando porciones adecuadas a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los grupos de nutrientes? ¿Cómo lo aprendí clasificando alimentos? ¿Para qué me sirve en mi comunidad para orientar una buena dieta? ¿Qué dificultades tuve al ubicar cada alimento? Concluimos que clasificar los nutrientes nos ayuda a comer de forma equilibrada y consciente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos alimentarios equilibrados y responsables.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Clasificamos los nutrientes en energéticos, constructores y reguladores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un arco de la alimentación con alimentos locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comer con equilibrio, según el arco.',
      'Ordenamos los nutrientes según su función en el organismo.',
      'ludica',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Problemas de nutrición: anemia, desnutrición y obesidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=1
      AND titulo='Problemas de nutrición: anemia, desnutrición y obesidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',1,
      'Problemas de nutrición: anemia, desnutrición y obesidad',
      'Estudia los trastornos por déficit o exceso de nutrientes, con énfasis en la anemia por falta de hierro en adolescentes. Sirve para prevenir enfermedades nutricionales en la comunidad.',
      3, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de casos frecuentes en nuestra región (cansancio por anemia, malnutrición infantil, sobrepeso por comida chatarra) y nos preguntamos qué los origina y cómo evitarlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los PROBLEMAS DE NUTRICIÓN: anemia por déficit de hierro, desnutrición, sobrepeso y obesidad por dietas desequilibradas, para reconocer sus causas y prevenirlos a tiempo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Investigamos alimentos ricos en hierro locales y elaboramos en grupos una campaña de prevención de la anemia que difundimos en la escuela y las familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los trastornos nutricionales? ¿Cómo lo aprendí investigando casos reales? ¿Para qué me sirve en mi comunidad para prevenir la anemia? ¿Qué dificultades tuve al distinguir causas? Concluimos que conocer los problemas de nutrición nos permite cuidar la salud desde la alimentación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Nos comprometemos con la prevención de las enfermedades nutricionales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Identificamos las causas de la anemia, la desnutrición y la obesidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una campaña de prevención con alimentos ricos en hierro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Prevenir hoy para vivir sanos mañana.',
      'Investigamos los problemas de nutrición y cómo prevenirlos.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los sistemas sensoriales: la estesiología
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=1
      AND titulo='Los sistemas sensoriales: la estesiología';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',1,
      'Los sistemas sensoriales: la estesiología',
      'Analiza los órganos de los sentidos como receptores de estímulos y su procesamiento por el sistema nervioso. Sirve para comprender cómo nos conectamos con el mundo y cuidar los sentidos.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de experiencias directas (probar sabores con los ojos vendados, reconocer texturas y olores) y observamos cómo cada sentido capta un estímulo distinto del entorno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la ESTESIOLOGÍA: los órganos de la vista, el oído, el olfato, el gusto y el tacto como receptores que envían señales al encéfalo, para conectarnos con el mundo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos una estación de experimentos sensoriales para el curso y explicamos qué órgano y estímulo interviene en cada prueba. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los sistemas sensoriales? ¿Cómo lo aprendí experimentando con los sentidos? ¿Para qué me sirve en mi comunidad para valorar y cuidar los sentidos? ¿Qué dificultades tuve al identificar los receptores? Concluimos que los sentidos nos conectan con el mundo y merecen cuidado permanente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el cuidado de los órganos de los sentidos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos cómo los órganos sensoriales captan y transmiten estímulos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Montamos estaciones de experimentación sensorial guiada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los sentidos, ventanas al mundo.',
      'Exploramos cómo los órganos sensoriales captan los estímulos.',
      'creativa',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Patologías de los sentidos y su prevención
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=1
      AND titulo='Patologías de los sentidos y su prevención';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',1,
      'Patologías de los sentidos y su prevención',
      'Estudia las enfermedades de la vista, el oído, el olfato, el gusto y el tacto, y las medidas de higiene sensorial. Sirve para prevenir afecciones y mantener sanos los órganos sensoriales.',
      4, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de molestias cotidianas en nuestro entorno (ver borroso, dolor de oído, perder el olfato con un resfrío) y nos preguntamos qué las causa y cómo prevenirlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las PATOLOGÍAS SENSORIALES: miopía y cataratas en la vista, otitis e hipoacusia en el oído, anosmia, ageusia y anestesia táctil, para conocer sus causas y aplicar higiene preventiva. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Investigamos hábitos de riesgo (audífonos a alto volumen, exceso de pantallas) y elaboramos en grupos recomendaciones de higiene sensorial para difundir en la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las patologías de los sentidos? ¿Cómo lo aprendí investigando sus causas? ¿Para qué me sirve en mi comunidad para prevenirlas? ¿Qué dificultades tuve al relacionar síntoma y enfermedad? Concluimos que la higiene y el chequeo oportuno protegen nuestros órganos sensoriales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos de higiene para prevenir enfermedades sensoriales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Identificamos las principales patologías de cada sentido y sus causas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Formulamos recomendaciones de higiene sensorial para la comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar los sentidos es cuidar la vida.',
      'Reconocemos las patologías sensoriales y cómo prevenirlas.',
      'investigativa',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La clasificación de los seres vivos: dominios, reinos y nomenclatura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=2
      AND titulo='La clasificación de los seres vivos: dominios, reinos y nomenclatura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',2,
      'La clasificación de los seres vivos: dominios, reinos y nomenclatura',
      'Presenta la taxonomía, los dominios y reinos, y la nomenclatura binomial de Linneo. Sirve para ordenar la enorme diversidad de la vida con un lenguaje científico universal.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de seres vivos de nuestro entorno (una llama, un cactus, un hongo del patio, una bacteria de la leche) y nos preguntamos cómo agruparlos y por qué se parecen o difieren. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la TAXONOMÍA: los dominios y reinos de la vida junto a la nomenclatura binomial de Linneo (género y especie), para clasificar y nombrar a los seres vivos con un lenguaje universal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una clave de clasificación sencilla de especies locales, asignando su nombre científico, y la exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la clasificación de la vida? ¿Cómo lo aprendí agrupando seres reales? ¿Para qué me sirve en mi comunidad para reconocer especies? ¿Qué dificultades tuve con la nomenclatura? Concluimos que clasificar la vida nos permite comprender y comunicar su diversidad con precisión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el orden científico como forma de comprender la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los dominios, reinos y la nomenclatura binomial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos una clave de clasificación de especies locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Poner orden a la diversidad de la vida.',
      'Investigamos cómo la ciencia clasifica a los seres vivos.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los virus y la salud comunitaria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=2
      AND titulo='Los virus y la salud comunitaria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',2,
      'Los virus y la salud comunitaria',
      'Analiza la naturaleza de los virus entre lo vivo y lo inerte, y las enfermedades infecciosas que provocan. Sirve para comprender contagios y medidas de prevención en la comunidad.',
      1, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de enfermedades conocidas en Bolivia (gripe, dengue, COVID-19) y conversamos sobre cómo se contagian, qué medidas tomamos y qué mitos existen en nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los VIRUS: agentes en el límite entre lo vivo y lo inerte que necesitan una célula para reproducirse, causantes de enfermedades infecciosas, para comprender el contagio y su prevención. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un afiche sobre una enfermedad viral local con sus formas de contagio y prevención, y lo difundimos en la escuela y el barrio. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los virus? ¿Cómo lo aprendí analizando enfermedades reales? ¿Para qué me sirve en mi comunidad para prevenir contagios? ¿Qué dificultades tuve al entender su reproducción? Concluimos que conocer los virus fortalece la prevención y desmiente creencias erróneas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos medidas responsables de prevención frente a enfermedades virales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Describimos la naturaleza de los virus y su forma de contagio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos material preventivo sobre una enfermedad viral local.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo invisible que afecta a la comunidad.',
      'Comprendemos qué son los virus y cómo prevenir el contagio.',
      'cultural',6,'tecnológicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La fotosíntesis, la respiración y la nutrición vegetal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=2
      AND titulo='La fotosíntesis, la respiración y la nutrición vegetal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',2,
      'La fotosíntesis, la respiración y la nutrición vegetal',
      'Estudia cómo las plantas producen su alimento y transforman energía solar, junto a la respiración y transpiración. Sirve para valorar a las plantas como base de la vida y el oxígeno.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de un experimento con una planta de nuestro jardín (hojas al sol y a la sombra) y observamos cómo la luz influye en su color, crecimiento y vigor. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la FISIOLOGÍA VEGETAL: la fotosíntesis que transforma luz, agua y dióxido de carbono en alimento y oxígeno, más la respiración y la transpiración de las plantas autótrofas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Montamos en grupos un experimento sencillo de fotosíntesis o transpiración, registramos los resultados y presentamos nuestras conclusiones al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la fotosíntesis? ¿Cómo lo aprendí experimentando con plantas? ¿Para qué me sirve en mi comunidad para valorar la vegetación? ¿Qué dificultades tuve al interpretar los resultados? Concluimos que las plantas sostienen la vida al producir alimento y oxígeno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos a las plantas como fuente de oxígeno y alimento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la fotosíntesis, la respiración y la transpiración vegetal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Realizamos un experimento sobre un proceso fisiológico de las plantas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las plantas, fábricas de vida y oxígeno.',
      'Investigamos cómo las plantas producen alimento y liberan oxígeno.',
      'investigativa',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La reproducción de las plantas y su cultivo en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=2
      AND titulo='La reproducción de las plantas y su cultivo en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',2,
      'La reproducción de las plantas y su cultivo en la comunidad',
      'Analiza la reproducción sexual y asexual de las plantas y las técnicas de cultivo. Sirve para producir alimentos y aplicar saberes agrícolas en el huerto escolar y comunitario.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de prácticas agrícolas de nuestra región (siembra de semillas, esquejes de kantuta, injertos de frutales) y observamos las distintas formas en que se multiplican las plantas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la REPRODUCCIÓN VEGETAL: la reproducción sexual por flor, fruto y semilla y la asexual por esquejes, bulbos o injertos, para comprender cómo cultivar y multiplicar plantas útiles. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Instalamos en grupos un pequeño huerto o almácigo escolar con especies locales y llevamos un registro de germinación que compartimos con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la reproducción de las plantas? ¿Cómo lo aprendí sembrando? ¿Para qué me sirve en mi comunidad para producir alimentos? ¿Qué dificultades tuve en el cultivo? Concluimos que dominar la reproducción vegetal fortalece la seguridad alimentaria comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos con compromiso el cuidado del huerto y la producción local.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distinguimos la reproducción sexual y asexual de las plantas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Instalamos un huerto o almácigo con especies locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sembrar saberes, cosechar comunidad.',
      'Producimos plantas aplicando su reproducción y cultivo.',
      'productiva',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fisiología animal: nutrición, relación y reproducción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=2
      AND titulo='Fisiología animal: nutrición, relación y reproducción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',2,
      'Fisiología animal: nutrición, relación y reproducción',
      'Estudia las funciones vitales de los animales invertebrados y vertebrados: nutrición, relación y reproducción. Sirve para comprender la diversidad de estrategias de vida del reino animal.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de animales de nuestro entorno (llama, cóndor, sapo, lombriz, insecto) y observamos cómo se alimentan, se relacionan con el medio y se reproducen de maneras distintas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la FISIOLOGÍA ANIMAL: las funciones de nutrición, relación y reproducción en invertebrados y vertebrados, para comprender cómo los animales sostienen su vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un cuadro comparativo de funciones vitales de varias especies bolivianas y lo exponemos con ejemplos observados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las funciones vitales animales? ¿Cómo lo aprendí observando especies? ¿Para qué me sirve en mi comunidad para conocer la fauna? ¿Qué dificultades tuve al comparar? Concluimos que comprender las funciones vitales nos ayuda a valorar la diversidad animal de nuestro territorio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Respetamos y valoramos la vida animal de nuestro territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las funciones de nutrición, relación y reproducción en los animales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un cuadro comparativo de funciones vitales de especies locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las funciones vitales del mundo animal.',
      'Comparamos cómo los animales cumplen sus funciones vitales.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La biodiversidad de Bolivia: un país megadiverso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=2
      AND titulo='La biodiversidad de Bolivia: un país megadiverso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',2,
      'La biodiversidad de Bolivia: un país megadiverso',
      'Presenta a Bolivia como país megadiverso, sus especies endémicas y su riqueza en ecorregiones. Sirve para reconocer y valorar el patrimonio natural del territorio plurinacional.',
      3, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de especies emblemáticas bolivianas (paraba barba azul, titi del Titicaca, quirquincho, puya raimondi) y nos preguntamos por qué nuestro país alberga tanta variedad de vida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la BIODIVERSIDAD: Bolivia como uno de los países megadiversos del mundo, con sus especies endémicas y sus 12 ecorregiones, para valorar y proteger nuestro patrimonio natural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Investigamos especies endémicas y elaboramos en grupos un catálogo ilustrado de biodiversidad boliviana que compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la megadiversidad de Bolivia? ¿Cómo lo aprendí investigando especies? ¿Para qué me sirve en mi comunidad para valorar la naturaleza? ¿Qué dificultades tuve al hallar información? Concluimos que reconocer nuestra biodiversidad nos compromete a conservarla como patrimonio de la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la biodiversidad boliviana como patrimonio de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos por qué Bolivia es un país megadiverso y sus especies endémicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un catálogo ilustrado de biodiversidad boliviana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Bolivia, tesoro vivo del planeta.',
      'Reconocemos la riqueza biológica de nuestro país megadiverso.',
      'cultural',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Adaptaciones de los seres vivos a los pisos ecológicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=2
      AND titulo='Adaptaciones de los seres vivos a los pisos ecológicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',2,
      'Adaptaciones de los seres vivos a los pisos ecológicos',
      'Analiza las adaptaciones de la flora y fauna a los pisos ecológicos bolivianos (altiplano, valles, llanos). Sirve para comprender la relación entre los seres vivos y su ambiente.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de organismos de distintos pisos ecológicos (yareta y vicuña en el altiplano, maíz en los valles, jaguar en los llanos) y observamos cómo cada uno se ajusta a su ambiente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ADAPTACIONES: los rasgos morfológicos y fisiológicos con que la flora y fauna sobreviven en altiplano, valles y llanos, para comprender la relación entre los seres vivos y su medio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un perfil altitudinal de Bolivia ubicando especies y sus adaptaciones, y lo presentamos explicando cada piso ecológico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las adaptaciones? ¿Cómo lo aprendí comparando pisos ecológicos? ¿Para qué me sirve en mi comunidad para entender nuestro entorno? ¿Qué dificultades tuve al relacionar especie y ambiente? Concluimos que cada ser vivo se adapta a las condiciones de su piso ecológico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la relación armónica entre los seres vivos y su ambiente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las adaptaciones de la vida a los pisos ecológicos bolivianos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un perfil altitudinal con especies y sus adaptaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La vida se ajusta a cada altura.',
      'Estudiamos cómo la vida se adapta a los pisos ecológicos.',
      'integrada',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las áreas protegidas y la conservación de la vida silvestre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=2
      AND titulo='Las áreas protegidas y la conservación de la vida silvestre';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',2,
      'Las áreas protegidas y la conservación de la vida silvestre',
      'Estudia las áreas protegidas de Bolivia y las estrategias de conservación frente a las amenazas. Sirve para asumir un rol activo en el cuidado de la vida silvestre del territorio.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de áreas protegidas bolivianas (Madidi, Sajama, Amboró) y de amenazas reales (chaqueos, caza furtiva, minería) y nos preguntamos cómo cuidar nuestra vida silvestre. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la CONSERVACIÓN: las áreas protegidas y parques nacionales, las especies amenazadas y las estrategias de manejo sostenible, para asumir el cuidado de la vida silvestre como comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Diseñamos en grupos una propuesta de conservación para un área o especie local y la presentamos como compromiso ante la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las áreas protegidas? ¿Cómo lo aprendí analizando amenazas? ¿Para qué me sirve en mi comunidad para cuidar la naturaleza? ¿Qué dificultades tuve al proponer soluciones? Concluimos que proteger la vida silvestre exige el compromiso responsable de toda la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos un compromiso activo con la conservación de la vida silvestre.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Describimos las áreas protegidas de Bolivia y las amenazas a la biodiversidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Diseñamos una propuesta de conservación para un área o especie local.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Proteger la vida es tarea de todos.',
      'Analizamos las áreas protegidas y cómo conservar la vida silvestre.',
      'productiva',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La astronomía y la estructura del sistema solar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=3
      AND titulo='La astronomía y la estructura del sistema solar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',3,
      'La astronomía y la estructura del sistema solar',
      'Estudia el origen y la estructura del sistema solar, las órbitas planetarias y los periodos siderales y sinódicos. Sirve para comprender nuestro lugar en el cosmos desde la ciencia.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la observación del cielo nocturno boliviano y del observatorio de Tarija, y nos preguntamos cómo se organizan el Sol, los planetas y sus órbitas alrededor nuestro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA SOLAR: su origen, el Sol y los planetas interiores y exteriores, las órbitas elípticas de Kepler y los periodos siderales y sinódicos, para ubicarnos en el cosmos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos una maqueta o representación a escala del sistema solar y explicamos las órbitas y los periodos de cada planeta al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema solar? ¿Cómo lo aprendí construyendo una maqueta? ¿Para qué me sirve en mi comunidad para comprender el cielo? ¿Qué dificultades tuve con las escalas y órbitas? Concluimos que conocer el sistema solar amplía nuestra visión del universo y de nuestro lugar en él. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Manifestamos curiosidad científica por la observación del cosmos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Describimos la estructura del sistema solar, las órbitas y los periodos siderales y sinódicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos una representación a escala del sistema solar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mirar el cielo para comprender el cosmos.',
      'Investigamos la estructura y las órbitas del sistema solar.',
      'investigativa',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El Sol, los movimientos de la Tierra y la Luna
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=3
      AND titulo='El Sol, los movimientos de la Tierra y la Luna';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',3,
      'El Sol, los movimientos de la Tierra y la Luna',
      'Analiza la rotación y traslación terrestres, las estaciones, y la influencia lunar en las mareas y el clima. Sirve para explicar fenómenos cotidianos como el día, la noche y las estaciones.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de hechos cotidianos (el amanecer, el cambio de estaciones, las fases de la Luna) y nos preguntamos qué movimientos de la Tierra y la Luna los producen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los MOVIMIENTOS: la rotación que genera el día y la noche, la traslación e inclinación que producen las estaciones y la órbita lunar que incide en las mareas y el clima. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Representamos en grupos con esferas y una linterna los movimientos de la Tierra y la Luna, simulando estaciones y fases, y lo explicamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los movimientos terrestres y lunares? ¿Cómo lo aprendí con la simulación? ¿Para qué me sirve en mi comunidad para entender el tiempo y el clima? ¿Qué dificultades tuve al representarlos? Concluimos que los movimientos astronómicos explican fenómenos que vivimos cada día. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la ciencia para comprender los fenómenos naturales cotidianos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la rotación, la traslación, las estaciones y la influencia lunar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Simulamos los movimientos de la Tierra y la Luna con materiales sencillos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El baile de la Tierra, el Sol y la Luna.',
      'Explicamos los movimientos que rigen el día, el año y las mareas.',
      'creativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Saberes astronómicos ancestrales y el calendario agrícola andino
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=3
      AND titulo='Saberes astronómicos ancestrales y el calendario agrícola andino';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',3,
      'Saberes astronómicos ancestrales y el calendario agrícola andino',
      'Recupera los saberes astronómicos de las culturas andinas y su relación con los ciclos agrícolas del altiplano. Sirve para dialogar entre la ciencia y los conocimientos ancestrales.',
      2, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de prácticas de nuestras comunidades (la observación de las Pléyades o «qutu», el Año Nuevo Andino, las señas para sembrar) y dialogamos sobre cómo el cielo guía la agricultura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los SABERES ASTRONÓMICOS ANDINOS: la observación de estrellas, solsticios y constelaciones que marcan los ciclos agrícolas del altiplano, para unir ciencia y saber ancestral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Investigamos con sabios o abuelos y elaboramos en grupos un calendario agrícola-astronómico de nuestra región que compartimos con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los saberes astronómicos andinos? ¿Cómo lo aprendí dialogando con la comunidad? ¿Para qué me sirve en mi comunidad para valorar nuestra cultura? ¿Qué dificultades tuve al recoger los saberes? Concluimos que la astronomía ancestral y la ciencia se enriquecen mutuamente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos los saberes astronómicos ancestrales de nuestros pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Relacionamos la observación astronómica andina con los ciclos agrícolas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un calendario agrícola-astronómico con saberes de la comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cielo que guía la siembra andina.',
      'Recuperamos los saberes astronómicos que orientan la agricultura andina.',
      'cultural',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El flujo de energía en la Madre Tierra y las redes tróficas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=3
      AND titulo='El flujo de energía en la Madre Tierra y las redes tróficas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',3,
      'El flujo de energía en la Madre Tierra y las redes tróficas',
      'Estudia el flujo de energía a través de los niveles tróficos, desde los productores hasta los descomponedores. Sirve para comprender cómo se sostiene la vida en los ecosistemas.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de un ecosistema cercano (un bosque, un río, un pastizal altiplánico) y observamos quién produce el alimento, quién lo consume y quién descompone los restos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el FLUJO DE ENERGÍA: su recorrido desde el Sol a los productores y por los consumidores y descomponedores en cadenas y redes tróficas, para entender cómo se sostiene la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos una red trófica de un ecosistema boliviano con especies reales y explicamos por dónde fluye la energía y la materia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el flujo de energía? ¿Cómo lo aprendí analizando un ecosistema? ¿Para qué me sirve en mi comunidad para entender el equilibrio natural? ¿Qué dificultades tuve al armar la red trófica? Concluimos que la energía fluye y sostiene toda la vida de la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el equilibrio energético de los ecosistemas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos el flujo de energía por los niveles tróficos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos una red trófica de un ecosistema boliviano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La energía que recorre la vida.',
      'Seguimos el recorrido de la energía por los niveles tróficos.',
      'investigativa',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los ciclos biogeoquímicos y el reciclaje de nutrientes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=3
      AND titulo='Los ciclos biogeoquímicos y el reciclaje de nutrientes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',3,
      'Los ciclos biogeoquímicos y el reciclaje de nutrientes',
      'Analiza los ciclos del carbono, el agua y otros elementos que reciclan la materia en la biosfera. Sirve para comprender la interdependencia de la vida y los efectos de alterarlos.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de fenómenos observables (el agua que se evapora y llueve, la hoja que se pudre y nutre el suelo) y nos preguntamos cómo los elementos vuelven a circular en la naturaleza. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los CICLOS BIOGEOQUÍMICOS: los ciclos del carbono, del agua y de los nutrientes que la descomposición devuelve a la Madre Tierra, para comprender la interdependencia de la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema de un ciclo biogeoquímico aplicado a nuestro entorno y proponemos acciones para no alterarlo, socializándolas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los ciclos de la materia? ¿Cómo lo aprendí observando fenómenos? ¿Para qué me sirve en mi comunidad para cuidar el ambiente? ¿Qué dificultades tuve al esquematizar el ciclo? Concluimos que la materia se recicla sin cesar y que alterarla rompe el equilibrio de la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos responsabilidad por el equilibrio de los ciclos naturales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los ciclos del carbono, el agua y los nutrientes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Esquematizamos un ciclo biogeoquímico de nuestro entorno con acciones de cuidado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La materia que la Tierra recicla sin cesar.',
      'Investigamos cómo circula y se recicla la materia en la biosfera.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La biomasa y las energías renovables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=3
      AND titulo='La biomasa y las energías renovables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',3,
      'La biomasa y las energías renovables',
      'Estudia la biomasa como energía de residuos orgánicos y otras fuentes renovables frente al calentamiento global. Sirve para valorar alternativas energéticas limpias en la comunidad.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de residuos y recursos de nuestra comunidad (estiércol, restos vegetales, sol y viento del altiplano) y nos preguntamos cómo convertirlos en energía útil y limpia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ENERGÍAS RENOVABLES: la biomasa que aprovecha residuos orgánicos junto a la solar, eólica e hidráulica, para reducir la dependencia de combustibles fósiles y cuidar el clima. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Diseñamos en grupos un prototipo o maqueta de aprovechamiento de biomasa u otra energía limpia y lo presentamos proponiendo su uso comunitario. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la biomasa y las renovables? ¿Cómo lo aprendí diseñando un prototipo? ¿Para qué me sirve en mi comunidad para tener energía limpia? ¿Qué dificultades tuve al idear la solución? Concluimos que aprovechar energías renovables cuida el clima y la vida de la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos las energías limpias como cuidado de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la biomasa y las principales fuentes de energía renovable.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Diseñamos un prototipo de aprovechamiento de energía renovable.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Energía limpia desde la Madre Tierra.',
      'Producimos ideas sobre biomasa y energías renovables locales.',
      'productiva',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los biomas del mundo y de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=3
      AND titulo='Los biomas del mundo y de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',3,
      'Los biomas del mundo y de Bolivia',
      'Presenta los biomas terrestres y acuáticos del planeta y los cuatro biomas terrestres y tres de agua dulce de Bolivia. Sirve para comprender la interacción de la vida en el espacio geográfico.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de paisajes que conocemos (la puna, la selva del Madidi, la sabana benina) y los comparamos con biomas lejanos como la tundra o la taiga según su clima y su vida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los BIOMAS: grandes ecosistemas de clima y vegetación similares (selva, sabana, puna, desierto, acuáticos) y los cuatro biomas terrestres y tres de agua dulce de Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mapa de biomas de Bolivia con su flora, fauna y clima, y construimos un pequeño terrario que representa uno de ellos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los biomas? ¿Cómo lo aprendí comparando paisajes? ¿Para qué me sirve en mi comunidad para valorar mi territorio? ¿Qué dificultades tuve al clasificar los biomas? Concluimos que los biomas muestran cómo la vida se organiza según el clima en el espacio geográfico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la diversidad de biomas de nuestro territorio y del mundo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Caracterizamos los biomas del mundo y los biomas de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un mapa de biomas de Bolivia y un terrario representativo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Grandes paisajes vivos de la Tierra.',
      'Comparamos los biomas del mundo y los de Bolivia.',
      'integrada',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Manejo integral de bosques y cuencas en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°' AND trimestre=3
      AND titulo='Manejo integral de bosques y cuencas en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','2°',3,
      'Manejo integral de bosques y cuencas en la comunidad',
      'Analiza las funciones de los bosques y las cuencas hidrográficas y su manejo sostenible. Sirve para proteger el agua, el suelo y la producción de vida en el territorio comunitario.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la situación de una cuenca o bosque cercano (deforestación, contaminación del río, sequía) y nos preguntamos cómo manejarlos de forma sostenible para la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el MANEJO INTEGRAL: las funciones de los bosques y cuencas en la provisión de agua, alimento y sustento, y sus prácticas sostenibles, para proteger la vida del territorio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una infografía sobre el manejo integral de un bosque o cuenca de nuestra región y la difundimos como propuesta ante la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el manejo de bosques y cuencas? ¿Cómo lo aprendí analizando mi territorio? ¿Para qué me sirve en mi comunidad para cuidar el agua y el suelo? ¿Qué dificultades tuve al diseñar la infografía? Concluimos que el manejo integral de bosques y cuencas sostiene la vida y el bienestar de la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Nos comprometemos con el cuidado sostenible de los bosques y las cuencas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las funciones y el manejo integral de bosques y cuencas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una infografía de manejo integral de un bosque o cuenca local.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar el bosque y el agua es cuidar la vida.',
      'Elaboramos propuestas de manejo integral de bosques y cuencas.',
      'productiva',6,'tecnológicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='Visión de los pueblos originarios de tierras altas, tierras bajas y Chaco' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Escuchamos relatos de tierras altas, tierras bajas y Chaco (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las visiones de los pueblos originarios sobre la vida, la mujer y la comunidad: chacha-warmi, complementariedad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa conceptual sobre visiones de los pueblos originarios (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas visiones? ¿Qué es la complementariedad? ¿Se practica realmente? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora las cosmovisiones originarias.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las visiones de los pueblos originarios.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales sobre visiones de los pueblos originarios.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Visiones de los pueblos originarios','Visiones de los pueblos originarios','cultural',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='Las sufragistas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre la lucha por el voto femenino (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el movimiento sufragista en el mundo y la conquista del voto femenino en Bolivia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo del voto femenino (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las sufragistas? ¿Cuándo votaron las mujeres en Bolivia? ¿Qué falta conquistar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la igualdad de género.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el movimiento sufragista.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre las sufragistas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las sufragistas','Las sufragistas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='Personajes importantes en la política, educación, Literatura, economía en el mundo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Cada grupo elige una mujer destacada (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos personajes femeninos importantes en política, educación, literatura y economía en el mundo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una galería biográfica (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas mujeres? ¿Qué obstáculos enfrentaron? ¿Cuál me inspira? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el aporte de las mujeres.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe el aporte de mujeres destacadas en el mundo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora galerías biográficas sobre mujeres que cambiaron el mundo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Mujeres que cambiaron el mundo','Mujeres que cambiaron el mundo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='El rol de la mujer en nuestra sociedad y en la actualidad' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Encuestamos a familiares sobre los roles en casa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Analizamos el rol de la mujer en nuestra sociedad actual: trabajo, participación política, educación (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un informe con gráficos de la encuesta (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del rol de la mujer hoy? ¿Qué cambió? ¿Qué debo cambiar yo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la igualdad de género.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Analiza el rol de la mujer en la sociedad actual.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora informes con datos sobre la mujer hoy.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La mujer hoy','La mujer hoy','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='Personajes importantes en la política, educación, Literatura, economía en Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Investigamos a una mujer destacada de nuestra región (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos personajes femeninos importantes en la política, educación, literatura y economía de Bolivia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una galería de mujeres bolivianas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de ellas? ¿Por qué se conocen poco? ¿Quién me inspira? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el aporte de las mujeres bolivianas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe el aporte de mujeres bolivianas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora galerías biográficas sobre mujeres bolivianas destacadas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Mujeres bolivianas destacadas','Mujeres bolivianas destacadas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='El género, como una construcción social. La necesidad de eliminar los roles de género en la familia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Clasificamos juguetes y tareas «de niños» y «de niñas» y lo discutimos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el género como construcción social y la necesidad de eliminar los roles de género en la familia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una campaña sobre tareas compartidas en casa (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del género? ¿Qué roles aprendí en casa? ¿Qué puedo cambiar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Practica la corresponsabilidad en el hogar.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el género como construcción social.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce campañas sobre igualdad.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El género como construcción social','El género como construcción social','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='La discriminación a la mujer en las instituciones' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos datos de mujeres en cargos de decisión (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la discriminación a la mujer en las instituciones: laboral, salarial y política (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un gráfico y propuestas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la discriminación institucional? ¿Qué datos me sorprendieron? ¿Qué propongo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la discriminación.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la discriminación a la mujer en las instituciones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza datos y propone soluciones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Discriminación en las instituciones','Discriminación en las instituciones','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='La reproducción de sistemas de creencias patriarcales en la familia, la escuela, los medios de comunicación y' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos publicidades y canciones con mensajes machistas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la reproducción de creencias patriarcales en la familia, la escuela, los medios y las iglesias (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una publicidad alternativa sin estereotipos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del patriarcado? ¿Dónde lo veo? ¿Cómo lo cuestiono? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza los estereotipos de género.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la reproducción de creencias patriarcales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce mensajes sin estereotipos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Creencias patriarcales','Creencias patriarcales','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='La violencia doméstica y la violencia de género' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Identificamos señales de alerta en relatos ficticios (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la violencia doméstica y de género: tipos, ciclo de la violencia y rutas de denuncia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un violentómetro para el curso (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la violencia de género? ¿Qué señales reconozco? ¿A quién acudo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza toda forma de violencia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los tipos y el ciclo de la violencia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora material de prevención sobre la violencia doméstica y de género.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Violencia doméstica y de género','Violencia doméstica y de género','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='Las altas tasas de feminicidios en Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos estadísticas oficiales de feminicidios (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las altas tasas de feminicidios en Bolivia, causas y prevención (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una campaña de prevención sobre los feminicidios en Bolivia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los feminicidios? ¿Qué causas hay? ¿Qué podemos hacer como curso? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la violencia contra las mujeres.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Analiza los feminicidios en Bolivia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce campañas de prevención sobre los feminicidios en Bolivia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los feminicidios en Bolivia','Los feminicidios en Bolivia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='El decreto Supremo 4650, 2022, año de la Revolución Cultural para la despatriarcalización: Por una vida libre' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el decreto que declara 2022 año de la despatriarcalización (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el DS 4650: Revolución Cultural para la despatriarcalización por una vida libre de violencia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis del decreto y su aplicación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del decreto? ¿Qué propone? ¿Se nota en mi entorno? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora una vida libre de violencia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el Decreto Supremo 4650.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza normas sobre el Decreto Supremo 4650.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El Decreto Supremo 4650','El Decreto Supremo 4650','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='Despatriarcalización y descolonización' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Relacionamos ejemplos de patriarcado y colonialismo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la despatriarcalización y la descolonización como procesos complementarios (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa conceptual que los relacione (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de ambos procesos? ¿Por qué van juntos? ¿Qué cambio puedo empezar yo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la igualdad y la diversidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la despatriarcalización y la descolonización.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales sobre despatriarcalización y descolonización.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Despatriarcalización y descolonización','Despatriarcalización y descolonización','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Definición tradicional y positivista de la historia: “El recuento cronológico de los hechos acontecidos en el' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Escribimos en una frase qué es para nosotros la historia y las comparamos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Analizamos la definición tradicional y positivista de la historia como recuento cronológico de hechos del pasado (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro con ventajas y límites de esa definición (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la definición positivista? ¿Qué deja fuera? ¿Para qué sirve la historia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la definición tradicional y positivista de la historia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza definiciones con argumentos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Qué es la historia?','¿Qué es la historia?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Problematizaciones de esa definición tradicional' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Intentamos contar «todo» lo que pasó ayer en el curso y vemos que es imposible (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Analizamos los problemas de la historia tradicional: selección de hechos, causas y consecuencias, quién escribe la historia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Escribimos un mismo hecho desde dos miradas distintas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los problemas de la historia? ¿Quién elige qué se cuenta? ¿Cómo cambia la mirada? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla una mirada crítica de las fuentes.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los problemas de la definición tradicional de la historia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Narra hechos desde distintas perspectivas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Problemas de la definición tradicional','Problemas de la definición tradicional','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Las crecientes contradicciones entre el sur esclavista y el norte industrializado' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa de EE.UU. los estados del norte y del sur (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las contradicciones entre el sur esclavista y algodonero y el norte industrializado (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo de ambas economías (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta contradicción? ¿Qué intereses chocaban? ¿Qué papel tenía la esclavitud? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la esclavitud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las contradicciones entre el norte y el sur de EE.UU.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara los modelos económicos del sur esclavista y el norte industrial.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Sur esclavista y norte industrial','Sur esclavista y norte industrial','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='El tratado de Missouri' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el compromiso de Missouri (1820) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el tratado de Missouri: equilibrio entre estados libres y esclavistas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de estados libres y esclavistas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del compromiso de Missouri? ¿Qué buscaba? ¿Por qué no resolvió el problema? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el compromiso de Missouri.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa la división territorial en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El compromiso de Missouri','El compromiso de Missouri','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='El quiebre del equilibrio con el avance hacia el oeste y el surgimiento de nuevos Estados' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Trazamos en el mapa la expansión hacia el oeste (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el avance hacia el oeste, los nuevos estados y la ruptura del equilibrio, y el despojo indígena (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la expansión (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la marcha al oeste? ¿Qué pasó con los pueblos indígenas? ¿Por qué se rompió el equilibrio? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el despojo de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la expansión hacia el oeste.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa procesos en mapas sobre la marcha al oeste.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La marcha al oeste','La marcha al oeste','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La Guerra con México y la anexión de Texas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos mapas de México antes y después de 1848 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la anexión de Texas y la guerra con México: causas, tratado de Guadalupe Hidalgo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de los territorios perdidos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta guerra? ¿Cuánto territorio perdió México? ¿Qué semejanza tiene con nuestra historia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la guerra entre EE.UU. y México.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa cambios territoriales sobre la guerra con México.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La guerra con México','La guerra con México','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='El triunfo electoral de Lincoln y el desequilibrio de fuerzas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el discurso «una casa dividida» (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el triunfo electoral de Lincoln y la secesión de los estados del sur (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de Lincoln y su programa (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Lincoln? ¿Por qué su elección dividió al país? ¿Qué opino de la secesión? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la unidad y la igualdad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el triunfo de Lincoln y sus efectos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas históricas sobre el triunfo de Lincoln.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El triunfo de Lincoln','El triunfo de Lincoln','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La Confederación contra la Unión' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Seguimos en el mapa las batallas principales (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Guerra de Secesión: Confederación contra Unión, Gettysburg y la Proclamación de Emancipación (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de la guerra entre la Confederación y la Unión (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Guerra de Secesión? ¿Qué se decidió? ¿Cuál fue su costo humano? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y la libertad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la Guerra de Secesión.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la guerra entre la Confederación y la Unión.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Confederación contra Unión','Confederación contra Unión','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Las consecuencias de la Guerra. El Ku Klux Klan' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos imágenes de la Reconstrucción (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las consecuencias de la guerra: abolición, Reconstrucción, segregación y el Ku Klux Klan (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de causas y efectos del racismo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las consecuencias? ¿Por qué siguió el racismo? ¿Qué es la segregación? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el racismo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las consecuencias de la Guerra de Secesión.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza las consecuencias de la guerra de Secesión.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Consecuencias de la guerra','Consecuencias de la guerra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La lucha por los derechos civiles en el siglo XX. Martín Luter King' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Escuchamos o leemos «Tengo un sueño» (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la lucha por los derechos civiles en el siglo XX: Rosa Parks, Martin Luther King y la no violencia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Escribimos nuestro propio «Tengo un sueño» para Bolivia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Luther King? ¿Qué es la lucha no violenta? ¿Cuál es mi sueño para el país? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha pacífica por los derechos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la lucha por los derechos civiles.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce discursos argumentativos sobre Martin Luther King.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Martin Luther King','Martin Luther King','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La industrialización como fenómeno global' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Revisamos etiquetas de origen de objetos del aula (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la industrialización como fenómeno global: expansión fuera de Inglaterra (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la industrialización en el mundo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la industrialización global? ¿Dónde se producen las cosas hoy? ¿Qué lugar ocupa Bolivia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la producción nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la industrialización como fenómeno global.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa procesos en mapas sobre la industrialización global.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La industrialización global','La industrialización global','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La máquina de vapor y otros inventos que revolucionaron la producción' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos imágenes de inventos del siglo XIX (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la máquina de vapor y otros inventos: telégrafo, electricidad, motor de combustión (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de inventos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los inventos? ¿Cuál cambió más la vida? ¿Qué invento actual se compara? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la creatividad humana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe los inventos que revolucionaron la producción.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre los inventos que cambiaron la producción.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Inventos que cambiaron la producción','Inventos que cambiaron la producción','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='El fenómeno de la expansión urbana y la migración del campo a las ciudades' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos datos de población urbana y rural de Bolivia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la expansión urbana y la migración del campo a la ciudad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos gráficos con datos del INE sobre expansión urbana y migración (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la migración? ¿Por qué se migra? ¿Cómo es en mi familia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la vida digna en el campo y la ciudad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la expansión urbana y la migración.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora gráficos con datos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Expansión urbana y migración','Expansión urbana y migración','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='El surgimiento de la clase obrera y el desarrollo del pensamiento socialista' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos un fragmento del Manifiesto Comunista (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el surgimiento de la clase obrera y el desarrollo del pensamiento socialista (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa conceptual sobre la clase obrera y el socialismo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del socialismo? ¿Por qué surgió? ¿Qué derechos laborales conquistó el movimiento obrero? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los derechos laborales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el surgimiento de la clase obrera y el socialismo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales sobre la clase obrera y el socialismo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La clase obrera y el socialismo','La clase obrera y el socialismo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La acumulación de capital y la búsqueda de nuevas fuentes de recursos naturales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Relacionamos materias primas bolivianas con industrias extranjeras (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la acumulación de capital y la búsqueda de nuevas fuentes de recursos naturales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de la división internacional del trabajo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la acumulación de capital? ¿Qué papel tuvo Bolivia? ¿Qué pasa hoy con el litio? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía sobre los recursos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la acumulación de capital y la búsqueda de recursos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa las relaciones entre capital y recursos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Capital y recursos','Capital y recursos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La organización científica del trabajo industrial: Técnicas de producción en masa y ensamblaje móvil' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Simulamos una cadena de montaje en el aula (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la organización científica del trabajo: taylorismo, fordismo, producción en masa y ensamblaje móvil (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Comparamos tiempos y calidad de producción artesanal y en cadena (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del taylorismo? ¿Qué gana y qué pierde el trabajador? ¿Cómo me sentí en la cadena? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el trabajo digno.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la organización científica del trabajo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Simula procesos productivos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Taylor y Ford','Taylor y Ford','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Innovaciones bancarias y financieras: La emergencia de las asociaciones empresariales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos el logotipo de grandes empresas y bancos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las innovaciones bancarias y financieras y las asociaciones empresariales: trust, cártel, holding (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de tipos de asociaciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las asociaciones empresariales? ¿Qué es un monopolio? ¿A quién perjudica? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las innovaciones financieras y las asociaciones empresariales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza información en cuadros sobre bancos y empresas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Bancos y empresas','Bancos y empresas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Apertura del canal de Panamá, reconfiguración en la economía mundial' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos en el mapa una ruta con y sin el canal (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la apertura del canal de Panamá y la reconfiguración de la economía mundial (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Calculamos distancias y tiempos de navegación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del canal? ¿Qué cambió en el comercio? ¿Quién lo controlaba? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la importancia del canal de Panamá.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Calcula distancias en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El canal de Panamá','El canal de Panamá','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='El Sistema Colonial británico' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos un mapa del imperio británico en 1900 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el sistema colonial británico: India, África, Asia y Oceanía (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa del imperio británico (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del imperio británico? ¿Cómo dominaba? ¿Qué consecuencias dejó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el colonialismo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el sistema colonial británico.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa imperios en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El imperio británico','El imperio británico','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La Conferencia de Berlín; el reparto de África' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos un mapa étnico de África con sus fronteras actuales (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Conferencia de Berlín y el reparto de África (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa del reparto colonial (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del reparto de África? ¿Por qué hay fronteras rectas? ¿Qué conflictos dejó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el colonialismo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la Conferencia de Berlín.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa el reparto en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El reparto de África','El reparto de África','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Las otras potencias coloniales europeas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Cada grupo investiga una potencia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Francia, Alemania, Bélgica, Portugal, Italia y Holanda como potencias coloniales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo sobre otras potencias coloniales (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las potencias coloniales? ¿Qué tenían en común? ¿Qué legado dejaron? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el colonialismo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe las potencias coloniales europeas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos sobre otras potencias coloniales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Otras potencias coloniales','Otras potencias coloniales','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='El porfiriato. Antecedentes económicas y sociales de la Revolución' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos fotos del México de Porfirio Díaz (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el porfiriato: modernización, haciendas, desigualdad y antecedentes de la Revolución mexicana (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de causas de la Revolución (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del porfiriato? ¿Quién se benefició del progreso? ¿Por qué estalló la revolución? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la justicia social.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el porfiriato y los antecedentes de la Revolución mexicana.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza causas en esquemas sobre el porfiriato.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El porfiriato','El porfiriato','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Francisco Madero y el plan de San Luis' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos fragmentos del plan de San Luis (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Francisco Madero, «sufragio efectivo, no reelección», y el plan de San Luis (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis del plan (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Madero? ¿Qué proponía? ¿Por qué es importante la no reelección? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la democracia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el plan de San Luis.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza documentos políticos sobre Madero y el plan de San Luis.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Madero y el plan de San Luis','Madero y el plan de San Luis','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Emiliano Zapata y el plan de Ayala, el programa agrario' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos «la tierra es de quien la trabaja» (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Emiliano Zapata, el plan de Ayala y el programa agrario (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Comparamos el plan de Ayala con la Reforma Agraria boliviana de 1953 (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Zapata? ¿Qué semejanzas hay con Bolivia? ¿Qué significa la tierra para el campesino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el derecho a la tierra.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el plan de Ayala.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara reformas agrarias.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Zapata y el plan de Ayala','Zapata y el plan de Ayala','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Huerta y La decena trágica' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ordenamos los hechos de febrero de 1913 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el golpe de Huerta, la decena trágica y el asesinato de Madero (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo sobre la decena trágica (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la decena trágica? ¿Por qué se rompió el orden democrático? ¿Qué papel jugó EE.UU.? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza los golpes de Estado.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la decena trágica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la decena trágica.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La decena trágica','La decena trágica','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='Carranza y el plan de Guadalupe' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el plan de Guadalupe (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Carranza, el plan de Guadalupe y el ejército constitucionalista (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de caudillos y sus programas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Carranza? ¿Qué diferencias tenía con Zapata y Villa? ¿Quién ganó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el plan de Guadalupe.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza el programa político de Carranza y el plan de Guadalupe.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Carranza y el plan de Guadalupe','Carranza y el plan de Guadalupe','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=1 AND titulo='La Constitución de Querétaro y su relevancia internacional' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos los artículos 27 y 123 de la Constitución mexicana de 1917 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Constitución de Querétaro: derechos sociales, tierra y trabajo, y su relevancia internacional (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Comparamos sus derechos sociales con la CPE boliviana (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Querétaro? ¿Por qué fue pionera? ¿Qué derechos sociales tenemos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los derechos sociales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la Constitución de Querétaro.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara constituciones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La Constitución de Querétaro','La Constitución de Querétaro','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='La Paz armada y el vacío de poder generado en los Balcanes' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa la Triple Alianza y la Triple Entente (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la paz armada, las alianzas y el vacío de poder en los Balcanes; el atentado de Sarajevo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de alianzas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la paz armada? ¿Por qué un atentado desató la guerra? ¿Armarse trae paz? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las causas de la Primera Guerra Mundial.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa alianzas en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La paz armada y los Balcanes','La paz armada y los Balcanes','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Desarrollo y etapas de la guerra en Europa, Asia, África, y los océanos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Seguimos en el mapa los frentes de guerra (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el desarrollo y las etapas de la Primera Guerra Mundial en Europa, Asia, África y los océanos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de la guerra (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la guerra? ¿Qué fue la guerra de trincheras? ¿Cuál fue su costo humano? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el desarrollo de la Primera Guerra Mundial.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre las etapas de la Gran Guerra.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Etapas de la Gran Guerra','Etapas de la Gran Guerra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Nuevas armas y nuevos frentes de Guerra: Los submarinos, La aviación de guerra, La guerra bacteriológica' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos imágenes de submarinos, aviones y máscaras antigás (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las nuevas armas y frentes: submarinos, aviación, armas químicas y bacteriológicas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un informe sobre las armas y el derecho humanitario (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las nuevas armas? ¿Qué límites pone el derecho? ¿Qué opino de las armas químicas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza las armas de destrucción masiva.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las nuevas armas de la Primera Guerra Mundial.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora informes sobre las nuevas armas de la Gran Guerra.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Nuevas armas','Nuevas armas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Los orígenes del socialismo como ideología de las clases obreras en el mundo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos fragmentos de Marx y de los socialistas utópicos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los orígenes del socialismo como ideología obrera: utópico y científico (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo sobre los orígenes del socialismo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del socialismo? ¿Qué diferencia hay entre utópico y científico? ¿Qué ideas siguen vigentes? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los orígenes del socialismo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara corrientes ideológicas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Orígenes del socialismo','Orígenes del socialismo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='El efecto de la Guerra Mundial en Rusia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos datos de pérdidas rusas en la guerra (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el efecto de la Primera Guerra Mundial en Rusia: crisis, hambre y descontento (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de causas de la revolución (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Rusia en la guerra? ¿Cómo provocó la revolución? ¿Qué sufrió el pueblo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el efecto de la guerra en Rusia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza causas en esquemas sobre Rusia en la guerra.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Rusia en la guerra','Rusia en la guerra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='La Revolución de febrero y el fin de la monarquía zarista' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre la abdicación del zar (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la revolución de febrero de 1917 y el fin de la monarquía zarista (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo sobre la revolución de febrero (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la revolución de febrero? ¿Quiénes la hicieron? ¿Qué quedó pendiente? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la revolución de febrero.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la revolución de febrero.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La revolución de febrero','La revolución de febrero','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Los Soviets y las tesis de abril' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos «paz, pan y tierra» (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los soviets y las tesis de abril de Lenin (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de las tesis (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los soviets? ¿Qué proponía Lenin? ¿Por qué atraía a obreros y campesinos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los soviets y las tesis de abril.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza documentos políticos sobre los soviets y las tesis de abril.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los soviets y las tesis de abril','Los soviets y las tesis de abril','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='La Revolución de octubre y la instauración del socialismo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ordenamos los hechos de octubre de 1917 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la revolución de octubre y la instauración del socialismo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de medidas del nuevo gobierno (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la revolución de octubre? ¿Qué cambió? ¿Qué opino de sus métodos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la revolución de octubre.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza medidas en cuadros sobre la revolución de octubre.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La revolución de octubre','La revolución de octubre','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='La Paz de Brest Litovsk y la guerra civil' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa los territorios cedidos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la paz de Brest-Litovsk y la guerra civil entre rojos y blancos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la guerra civil (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Brest-Litovsk? ¿Por qué Rusia cedió territorio? ¿Qué costó la guerra civil? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la paz de Brest-Litovsk y la guerra civil rusa.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa procesos en mapas sobre Brest-Litovsk y la guerra civil.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Brest-Litovsk y la guerra civil','Brest-Litovsk y la guerra civil','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='La Invasión del Japón a China' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos Manchuria en el mapa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la invasión del Japón a China: Manchuria, Nankín y el expansionismo japonés (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un informe sobre la invasión japonesa a China (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la invasión japonesa? ¿Qué sufrió la población? ¿Por qué la Sociedad de Naciones no lo evitó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la agresión entre pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la invasión del Japón a China.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora informes históricos sobre la invasión japonesa a China.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Japón invade China','Japón invade China','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Invasión de Italia a Abisinia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos Etiopía en el mapa de África (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la invasión de la Italia fascista a Abisinia y la debilidad de la Sociedad de Naciones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha del conflicto (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta invasión? ¿Qué es el fascismo? ¿Por qué fracasó la Sociedad de Naciones? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el fascismo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la invasión de Italia a Abisinia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas históricas sobre la invasión italiana a Abisinia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Italia invade Abisinia','Italia invade Abisinia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='El carácter de la crisis: una crisis de sobreproducción. La imposibilidad de las empresas de realizar sus' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Simulamos una bolsa de valores que sube y se derrumba (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la crisis de 1929: sobreproducción, especulación y derrumbe de la bolsa (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de causas y efectos sobre el crack del 29 (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del crack del 29? ¿Qué es la especulación? ¿Cómo me sentí en la simulación? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el consumo responsable.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la crisis de 1929.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa causas y efectos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El crack del 29','El crack del 29','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='El crecimiento abrupto de la desocupación' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos gráficos de desempleo de 1929 a 1933 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el crecimiento abrupto de la desocupación y sus efectos sociales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un gráfico y un análisis sobre la desocupación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la desocupación? ¿Cómo afecta a las familias? ¿Qué pasa hoy en Bolivia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el trabajo digno.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la desocupación de la Gran Depresión.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Interpreta gráficos de la desocupación.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La desocupación','La desocupación','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Los efectos de la crisis en Latinoamérica y Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos la caída del precio del estaño (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los efectos de la crisis en Latinoamérica y Bolivia: caída de exportaciones y crisis fiscal (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un gráfico de exportaciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la crisis en Bolivia? ¿Por qué nos afectó tanto? ¿Qué es depender de un solo producto? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la diversificación productiva.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los efectos de la crisis de 1929 en Bolivia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora gráficos económicos sobre la crisis en América Latina y Bolivia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La crisis en América Latina y Bolivia','La crisis en América Latina y Bolivia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='La recuperación de la crisis: El “New Deal” en Estados Unidos. Las políticas keynesianas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos una política de ajuste con una de inversión pública (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la recuperación de la crisis: New Deal y políticas keynesianas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de medidas sobre el New Deal (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del New Deal? ¿Qué papel tiene el Estado en la economía? ¿Qué opino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el New Deal y las políticas keynesianas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza medidas en cuadros sobre el New Deal.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El New Deal','El New Deal','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Lázaro Cárdenas y la herencia de la Revolución mexicana en México' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre la expropiación petrolera de 1938 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Lázaro Cárdenas: reforma agraria, nacionalización del petróleo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Comparamos con la nacionalización de la Standard Oil en Bolivia (1937) (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Cárdenas? ¿Qué semejanzas hay con Bolivia? ¿Qué es nacionalizar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía sobre los recursos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el gobierno de Lázaro Cárdenas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara procesos de nacionalización.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Lázaro Cárdenas','Lázaro Cárdenas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Getulio Vargas y el Estado Novo en Brasil' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre el Estado Novo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Getulio Vargas y el Estado Novo en Brasil: industrialización y autoritarismo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de su gobierno sobre Getulio Vargas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Vargas? ¿Qué logró? ¿Qué opino de su autoritarismo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el Estado Novo de Getulio Vargas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas sobre Getulio Vargas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Getulio Vargas','Getulio Vargas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Haya de la Torre y el APRA peruano' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el programa del APRA (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Haya de la Torre y el APRA peruano: antiimperialismo y unidad latinoamericana (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis del programa (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del APRA? ¿Qué proponía para América Latina? ¿Qué ideas siguen vigentes? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integración latinoamericana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el APRA y su programa.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza el programa político de Haya de la Torre y el APRA.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Haya de la Torre y el APRA','Haya de la Torre y el APRA','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Juan Domingo Perón y el justicialismo en Argentina' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre los derechos del trabajador en el peronismo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Juan Domingo Perón y el justicialismo en Argentina (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de medidas y críticas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Perón? ¿Qué es el populismo? ¿Qué opino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el justicialismo de Perón.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza medidas y críticas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Perón y el justicialismo','Perón y el justicialismo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=2 AND titulo='Movimientos revolucionarios Nicaragua y El Salvador' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Sandino y Farabundo Martí (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los movimientos revolucionarios de Nicaragua y El Salvador (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos fichas de los movimientos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estos movimientos? ¿Por qué lucharon? ¿Qué intervención extranjera hubo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los movimientos revolucionarios de Centroamérica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas históricas sobre Nicaragua y El Salvador.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Nicaragua y El Salvador','Nicaragua y El Salvador','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='El tratado de 1904 y la cesión definitiva de Atacama' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos artículos del tratado de paz y amistad con Chile (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el tratado de 1904 y la cesión definitiva de Atacama (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis del tratado y sus compensaciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del tratado de 1904? ¿Qué perdió Bolivia? ¿Qué dice hoy la CPE sobre el mar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la reivindicación marítima.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el tratado de 1904.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza tratados.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El tratado de 1904','El tratado de 1904','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La pretensión de concentrar capital con los tratados de Petrópolis y la sesión territorial de 1904' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos mapas antes y después de 1903 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el tratado de Petrópolis: cesión del Acre a Brasil y concentración de capitales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la cesión (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Petrópolis? ¿Qué recibió Bolivia? ¿Valió la pena? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integridad territorial.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el tratado de Petrópolis.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa cesiones territoriales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El tratado de Petrópolis','El tratado de Petrópolis','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='El ferrocarril Arica-La Paz' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Trazamos el recorrido en el mapa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el ferrocarril Arica-La Paz como compensación del tratado de 1904 y su uso (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha del ferrocarril (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del ferrocarril? ¿A quién benefició? ¿Funciona hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integración nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el ferrocarril Arica-La Paz.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas sobre el ferrocarril Arica-La Paz.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El ferrocarril Arica-La Paz','El ferrocarril Arica-La Paz','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='El contraste de la pretendida modernidad con la represión del movimiento indígena de los apoderados' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre los caciques apoderados (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el contraste entre la modernidad liberal y la represión del movimiento indígena de los caciques apoderados (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de demandas y respuestas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los apoderados? ¿Qué reclamaban? ¿Por qué se los reprimió? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha indígena.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el movimiento de los caciques apoderados.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza demandas y respuestas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Modernidad y represión indígena','Modernidad y represión indígena','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La escisión del partido liberal y el surgimiento del partido republicano' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos programas de ambos partidos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la escisión del partido liberal y el surgimiento del partido republicano (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo sobre liberales y republicanos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta escisión? ¿Qué cambió realmente? ¿Qué es el caudillismo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el surgimiento del partido republicano.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara partidos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Liberales y republicanos','Liberales y republicanos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La masacre de Jesús de Machaca' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos Jesús de Machaca en el mapa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la masacre de Jesús de Machaca (1921): causas, represión y memoria (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mural de memoria sobre Jesús de Machaca (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Jesús de Machaca? ¿Por qué ocurrió? ¿Cómo se recuerda hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria histórica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la masacre de Jesús de Machaca.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce murales de memoria sobre Jesús de Machaca.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Jesús de Machaca','Jesús de Machaca','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Las repercusiones del crack del 29 en la economía boliviana' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos el precio del estaño entre 1928 y 1932 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las repercusiones del crack del 29 en la economía boliviana: minería, desempleo y crisis fiscal (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un gráfico de precios (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la crisis en Bolivia? ¿Cómo se vivió? ¿Qué relación tiene con la Guerra del Chaco? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la diversificación económica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las repercusiones del crack del 29 en Bolivia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Interpreta gráficos del crack en Bolivia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El crack en Bolivia','El crack en Bolivia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='El desarrollo del movimiento obrero: del mutualismo al sindicalismo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos una mutual y un sindicato (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el desarrollo del movimiento obrero boliviano: del mutualismo al sindicalismo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo sobre el paso del mutualismo al sindicalismo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del movimiento obrero? ¿Qué conquistó? ¿Qué sindicatos hay en mi región? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la organización de los trabajadores.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el desarrollo del movimiento obrero.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre el paso del mutualismo al sindicalismo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Del mutualismo al sindicalismo','Del mutualismo al sindicalismo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Antecedentes: la disputa boliviana con el Paraguay: El uti posidetis juris vs el uti posidetis de facto' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos los dos principios en un caso de terreno en disputa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la disputa con el Paraguay: uti possidetis juris contra uti possidetis de facto (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de ambos principios (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta disputa? ¿Qué principio defendía cada país? ¿Por qué no se resolvió pacíficamente? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la solución pacífica de controversias.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los principios jurídicos de la disputa del Chaco.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza los argumentos jurídicos del uti possidetis.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Uti possidetis','Uti possidetis','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La toma del fortín vanguardia y las escaramuzas del año 28. Salamanca y su consigna de “Pisar fuerte en el' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos los fortines en el mapa del Chaco (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la toma del fortín Vanguardia, las escaramuzas de 1928 y la consigna de Salamanca (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo previa a la guerra (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estos hechos? ¿Qué significaba «pisar fuerte»? ¿Se pudo evitar la guerra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los antecedentes inmediatos de la Guerra del Chaco.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre Fortín Vanguardia y «pisar fuerte».','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Fortín Vanguardia y «pisar fuerte»','Fortín Vanguardia y «pisar fuerte»','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Los intereses de la Standard Oil y la Royal Dutch Shell. El avance de los fortines de los contendientes hasta' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos un mapa de concesiones petroleras (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los intereses de la Standard Oil y la Royal Dutch Shell y el incidente de la laguna Pitiantuta (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de intereses (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las petroleras? ¿Qué papel jugaron? ¿Fue una guerra por petróleo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía sobre los recursos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los intereses petroleros en la Guerra del Chaco.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa intereses en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Petroleras y Pitiantuta','Petroleras y Pitiantuta','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Hans Kundt y su intento de tomar la iniciativa hasta la Batalla de Nanawa' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios de la batalla de Nanawa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Hans Kundt y su ofensiva hasta la batalla de Nanawa (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de la batalla (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Nanawa? ¿Por qué fracasó la ofensiva? ¿Qué sufrieron los soldados? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria de los combatientes.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la ofensiva de Kundt y Nanawa.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas sobre Kundt y Nanawa.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Kundt y Nanawa','Kundt y Nanawa','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='El corralito de Villamontes' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre la destitución de Salamanca (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el corralito de Villamontes: crisis entre el mando militar y el presidente (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis del hecho (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del corralito? ¿Qué revela de la conducción de la guerra? ¿Qué opino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el corralito de Villamontes.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza el corralito de Villamontes como hecho político.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El corralito de Villamontes','El corralito de Villamontes','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Los reclutamientos forzados de Indígenas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios de soldados indígenas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los reclutamientos forzados de indígenas y su experiencia en la guerra (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una carta imaginaria de un soldado (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del reclutamiento? ¿Cómo vivieron la guerra? ¿Qué cambió al volver? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria de los combatientes indígenas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el reclutamiento forzado de indígenas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce textos con empatía histórica sobre reclutamiento forzado de indígenas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Reclutamiento forzado de indígenas','Reclutamiento forzado de indígenas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Evaluación de la Guerra: emergencia de la nueva conciencia Nacional' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos cifras de muertos y territorio perdido (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la evaluación de la Guerra del Chaco y la emergencia de una nueva conciencia nacional (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un balance de la guerra (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del balance? ¿Qué perdió Bolivia? ¿Qué nació de la guerra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Evalúa las consecuencias de la Guerra del Chaco.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora un balance histórico de la Guerra del Chaco.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Evaluación de la guerra','Evaluación de la guerra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Las repercusiones de la guerra: La Guerra como un espejo en el que Bolivia se ve' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos fragmentos de «Sangre de mestizos» de Céspedes (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las repercusiones de la guerra como espejo en el que Bolivia se ve (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis literario-histórico (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del espejo de la guerra? ¿Qué vio Bolivia de sí misma? ¿Qué nos dice la literatura? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la reflexión sobre la identidad nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la guerra como espejo de la sociedad boliviana.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza fuentes literarias sobre la guerra como espejo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La guerra como espejo','La guerra como espejo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La nueva Conciencia del Chaco' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos ideas políticas antes y después de la guerra (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la nueva conciencia del Chaco: nacionalismo, crítica a la oligarquía y nuevos movimientos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa conceptual sobre la nueva conciencia del Chaco (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la conciencia del Chaco? ¿Qué cambió en el pensamiento? ¿Qué produjo después? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la conciencia nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la nueva conciencia del Chaco.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales sobre la nueva conciencia del Chaco.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La nueva conciencia del Chaco','La nueva conciencia del Chaco','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='El Militarismo toma el poder' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ordenamos los gobiernos de Toro y Busch (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el socialismo militar: Toro, Busch y la nacionalización de la Standard Oil (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro con las medidas de los gobiernos militares (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del socialismo militar? ¿Qué medidas tomó? ¿Qué opino de los gobiernos militares? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el socialismo militar.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza en cuadros las medidas de los gobiernos militares.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El militarismo al poder','El militarismo al poder','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='El código del trabajo Las reformas sociales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos artículos de la Ley General del Trabajo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el código del trabajo y las reformas sociales de Busch (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un afiche de derechos laborales (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del código del trabajo? ¿Qué derechos conquistó? ¿Se cumplen hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los derechos laborales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el código del trabajo y las reformas sociales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce afiches de derechos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El código del trabajo','El código del trabajo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La convención de 1938' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Simulamos una convención constituyente (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la convención de 1938: debates y nuevas ideas sociales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un acta de la convención simulada (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la convención? ¿Qué se debatió? ¿Quiénes participaron? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Practica la participación democrática.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la convención de 1938.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Simula procesos deliberativos sobre la convención de 1938.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La convención de 1938','La convención de 1938','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La nueva Constitución inspirada en el Constitucionalismo social. Los nuevos principios constitucionales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos la CPE de 1938 con la anterior (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Constitución de 1938 inspirada en el constitucionalismo social: función social de la propiedad, derechos laborales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de nuevos principios (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del constitucionalismo social? ¿Qué cambió? ¿Qué se conserva en la CPE actual? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los derechos sociales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la Constitución de 1938.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara constituciones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El constitucionalismo social','El constitucionalismo social','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La nueva generación de Partidos Políticos: el MNR, el PIR, el POR y la FSB' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Cada grupo investiga un partido (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la nueva generación de partidos: MNR, PIR, POR y FSB (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo sobre nuevos partidos políticos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los nuevos partidos? ¿Qué ideologías representaban? ¿Cuál influyó más? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el pluralismo político.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Compara los partidos políticos de la posguerra.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos sobre nuevos partidos políticos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Nuevos partidos políticos','Nuevos partidos políticos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='El golpe de la RADEPA' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre la logia RADEPA (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el golpe de RADEPA y el gobierno de Villarroel: Congreso Indigenal y abolición del pongueaje (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha del gobierno (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Villarroel? ¿Qué medidas tomó? ¿Por qué fue resistido? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el gobierno de RADEPA y Villarroel.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas sobre RADEPA y Villarroel.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'RADEPA y Villarroel','RADEPA y Villarroel','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Las matanzas de Chuspipata' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios sobre Chuspipata (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las matanzas de Chuspipata y la represión política (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mural de memoria sobre Chuspipata (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Chuspipata? ¿Por qué hubo violencia política? ¿Cómo evitarla? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la violencia política.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las matanzas de Chuspipata.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce murales de memoria sobre Chuspipata.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Chuspipata','Chuspipata','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='La Revolución del 21 de julio y el colgamiento de Villarroel' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos fotografías de la plaza Murillo en 1946 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la revolución del 21 de julio y el colgamiento de Villarroel (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo sobre el 21 de julio de 1946 (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del 21 de julio? ¿Quiénes participaron? ¿Qué opino de la justicia por mano propia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la violencia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la revolución del 21 de julio de 1946.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre el 21 de julio de 1946.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El 21 de julio de 1946','El 21 de julio de 1946','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
    AND trimestre=3 AND titulo='Las elecciones de 1951 y el mamertazo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos los resultados de 1951 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las elecciones de 1951, el triunfo del MNR y el mamertazo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de la crisis (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del mamertazo? ¿Por qué se desconoció el voto? ¿Qué provocó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el respeto al voto.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las elecciones de 1951 y el mamertazo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza la crisis política de las elecciones de 1951 y el mamertazo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las elecciones de 1951 y el mamertazo','Las elecciones de 1951 y el mamertazo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='El carácter de las contradicciones internacionales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Clasificamos conflictos de 1930 en tarjetas por tipo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el carácter de las contradicciones internacionales antes de 1939: interimperialistas, capitalismo-socialismo y potencias-pueblos coloniales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa conceptual de las contradicciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas contradicciones? ¿Cuál fue más decisiva? ¿Se repiten hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las contradicciones internacionales previas a la Segunda Guerra Mundial.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales sobre las contradicciones internacionales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las contradicciones internacionales','Las contradicciones internacionales','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='El “anschluss” (la anexión de Austria) y la invasión a Checoslovaquia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos mapas de Europa en 1937 y 1939 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la anexión de Austria, la invasión a Checoslovaquia y la política de apaciguamiento (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la expansión nazi (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del Anschluss? ¿Por qué no se frenó a Hitler? ¿Qué es el apaciguamiento? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el autoritarismo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la expansión nazi previa a la guerra.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa en mapas la expansión nazi: Anschluss y Checoslovaquia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Anschluss y Checoslovaquia','Anschluss y Checoslovaquia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='El estallido de la Guerra: La blitz krieg en Polonia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios de la invasión a Polonia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el estallido de la Segunda Guerra Mundial y la Blitzkrieg en Polonia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de septiembre de 1939 (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Blitzkrieg? ¿Qué sufrió Polonia? ¿Por qué fue tan rápida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el estallido de la guerra y la Blitzkrieg.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la guerra relámpago en Polonia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La guerra relámpago en Polonia','La guerra relámpago en Polonia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='El frente Occidental: Invasiones nazis a Polonia, Bélgica, Francia y el Bombardeo a Inglaterra' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Seguimos en el mapa la invasión de Bélgica y Francia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el frente occidental: invasión a Bélgica y Francia, Dunkerque y el bombardeo a Inglaterra (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa del frente (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del frente occidental? ¿Cómo resistió Inglaterra? ¿Qué sufrió la población civil? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la resistencia de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el frente occidental.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa frentes en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El frente occidental','El frente occidental','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='El Frente Oriental: La operación Barbaroja. Invasión a la Unión Soviética' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa el avance hacia Moscú y Leningrado (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la invasión a la Unión Soviética: operación Barbarroja y sitio de Leningrado (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un informe con datos de víctimas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Barbarroja? ¿Por qué fue tan cruenta? ¿Qué papel tuvo el invierno? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria de las víctimas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la operación Barbarroja.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora informes con datos sobre la operación Barbarroja.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La operación Barbarroja','La operación Barbarroja','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='Frente del Norte de África: La toma del África Korps del norte de África' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa Tobruk y El Alamein (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el frente del norte de África: el Afrika Korps de Rommel (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa del frente (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del frente africano? ¿Por qué era importante? ¿Qué pasó con los pueblos africanos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el colonialismo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el frente del norte de África.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa frentes en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El frente del norte de África','El frente del norte de África','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='El Frente en el Asia: El ataque a Pearl Harbor y las invasiones japonesas al Sudeste asiático' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos Pearl Harbor y el sudeste asiático (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el ataque a Pearl Harbor y las invasiones japonesas en Asia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de la guerra en el Pacífico (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Pearl Harbor? ¿Por qué entró EE.UU. a la guerra? ¿Qué sufrieron los pueblos asiáticos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la guerra en el Pacífico.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre Pearl Harbor y el Pacífico.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Pearl Harbor y el Pacífico','Pearl Harbor y el Pacífico','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='Los puntos de quiebre de la ofensiva de las fuerzas del eje: Stalingrado, Midway, El Alamein y el desembarco' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ordenamos en una línea del tiempo Stalingrado, Midway, El Alamein y Normandía (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los puntos de quiebre de la ofensiva del Eje (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa con los cuatro quiebres (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los quiebres? ¿Cuál fue decisivo? ¿Por qué cambió la guerra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria histórica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los puntos de quiebre de la Segunda Guerra Mundial.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa en mapas las batallas que cambiaron el curso de la guerra.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los puntos de quiebre','Los puntos de quiebre','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='La contraofensiva de las fuerzas Aliadas: Kursk, La invasión aliada a Italia, Iwo Jima, La toma de Berlín, el' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios de sobrevivientes de Hiroshima (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la contraofensiva aliada: Kursk, Italia, Iwo Jima, Berlín y los ataques atómicos a Hiroshima y Nagasaki (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Organizamos un debate sobre el uso de armas nucleares (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la contraofensiva? ¿Se justificó la bomba atómica? ¿Qué dice el derecho internacional? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza las armas nucleares.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la contraofensiva aliada y los ataques atómicos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta en debates sobre la contraofensiva aliada y Hiroshima.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La contraofensiva aliada y Hiroshima','La contraofensiva aliada y Hiroshima','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='Las cumbres de Yalta, Teherán y Postdam' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Simulamos una cumbre de los tres grandes (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las cumbres de Yalta, Teherán y Potsdam y el reparto del mundo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de zonas de influencia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las cumbres? ¿Quién decidió el futuro del mundo? ¿Quiénes no estuvieron? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las cumbres de Yalta, Teherán y Potsdam.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa zonas de influencia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Yalta, Teherán y Potsdam','Yalta, Teherán y Potsdam','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='Fundación de la OTAN' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa los países fundadores de la OTAN y del Pacto de Varsovia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la fundación de la OTAN y el inicio de la Guerra Fría (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de bloques (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la OTAN? ¿Qué es la Guerra Fría? ¿Sigue vigente hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz entre naciones.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la fundación de la OTAN.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa en mapas los bloques de la OTAN y el Pacto de Varsovia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La OTAN','La OTAN','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='La guerra de Corea, la acción policial de la ONU, la entrada de China a la guerra y el cese hostilidades' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos el paralelo 38 en el mapa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la guerra de Corea, la acción de la ONU, la entrada de China y la Revolución cultural china (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa y una línea del tiempo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Corea? ¿Por qué sigue dividida? ¿Qué fue la Revolución china? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la guerra de Corea y la Revolución china.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas y líneas del tiempo sobre Corea y la Revolución china.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Corea y la Revolución china','Corea y la Revolución china','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='La invasión soviética de Afganistán y la resistencia muyahidín' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos Afganistán en el mapa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la invasión soviética de Afganistán y la resistencia muyahidín (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un informe de consecuencias (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Afganistán? ¿Por qué fue invadido? ¿Qué consecuencias tuvo después? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la invasión soviética de Afganistán.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora informes sobre Afganistán.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Afganistán','Afganistán','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='Recuperación de la soberanía sobre el canal de Panamá' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos los tratados Torrijos-Carter (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la recuperación de la soberanía panameña sobre el canal (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo del canal (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Panamá? ¿Cómo recuperó su canal? ¿Qué enseña a Bolivia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la recuperación del canal de Panamá.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la recuperación del canal de Panamá.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Panamá recupera su canal','Panamá recupera su canal','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='La política de distención entre Estados Unidos y la Unión Soviética' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos tratados de control de armas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la política de distensión entre EE.UU. y la Unión Soviética (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de acuerdos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la distensión? ¿Qué se logró? ¿Por qué el diálogo evita guerras? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la política de distensión.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza acuerdos en cuadros.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La distensión','La distensión','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=1 AND titulo='La independencia de la India. Movimiento de lucha pacífica Gandhi' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos frases de Gandhi sobre la no violencia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la independencia de la India y el movimiento de lucha pacífica de Gandhi (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un afiche sobre la no violencia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Gandhi? ¿Qué es la desobediencia civil? ¿Cómo resuelvo conflictos sin violencia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Practica la resolución pacífica de conflictos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la independencia de la India.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce afiches sobre Gandhi y la India.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Gandhi y la India','Gandhi y la India','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=2 AND titulo='La sublevación popular y la liquidación del ejército' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios del 9 de abril (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la sublevación popular de 1952 y la liquidación del ejército (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de los tres días (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del 9 de abril? ¿Quiénes la hicieron? ¿Qué cambió? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la participación popular.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la insurrección de abril de 1952.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la insurrección de abril de 1952.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La insurrección de abril de 1952','La insurrección de abril de 1952','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=2 AND titulo='La fundación de la COB' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Juan Lechín (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la fundación de la Central Obrera Boliviana y su papel (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de la COB (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la COB? ¿Qué papel tuvo en 1952? ¿Qué papel tiene hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la organización de los trabajadores.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la fundación de la COB.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas sobre la fundación de la COB.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La fundación de la COB','La fundación de la COB','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=2 AND titulo='El cogobierno COB-MNR' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos un organigrama del cogobierno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el cogobierno COB-MNR: ministros obreros y tensiones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de ventajas y conflictos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del cogobierno? ¿Por qué era único? ¿Por qué se rompió? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el cogobierno COB-MNR.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza procesos políticos sobre el cogobierno COB-MNR.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El cogobierno COB-MNR','El cogobierno COB-MNR','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=2 AND titulo='La indemnización por la expropiación' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Calculamos lo pagado a los barones del estaño (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la nacionalización de las minas y la indemnización a Patiño, Hochschild y Aramayo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Organizamos un debate sobre la indemnización (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la indemnización? ¿Era justa? ¿Qué opino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la nacionalización de las minas y la indemnización.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta en debates sobre la indemnización a los barones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La indemnización a los barones','La indemnización a los barones','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=2 AND titulo='El Control Obrero' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Simulamos una asamblea de control obrero (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el control obrero en la COMIBOL (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de su funcionamiento (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del control obrero? ¿Qué funciones tenía? ¿Funcionó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la participación de los trabajadores.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el control obrero.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa el funcionamiento del control obrero.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El control obrero','El control obrero','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=2 AND titulo='El descenso paulatino de la ley del estaño y los supernumerarios en desmedro de la minería nacionalizada' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos datos de producción y personal en COMIBOL (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el descenso de la ley del estaño y los supernumerarios en la minería nacionalizada (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos gráficos sobre la ley del estaño y los supernumerarios (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la crisis minera? ¿Qué factores la causaron? ¿Qué aprendemos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la crisis de la minería nacionalizada.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora gráficos sobre la ley del estaño y los supernumerarios.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Ley del estaño y supernumerarios','Ley del estaño y supernumerarios','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
    AND trimestre=2 AND titulo='La Reforma Agraria: La abolición del latifundio y de la servidumbre' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el decreto de Ucureña de 1953 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Reforma Agraria: abolición del latifundio y de la servidumbre (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo sobre la Reforma Agraria (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Reforma Agraria? ¿Qué cambió para los campesinos? ¿Qué quedó pendiente? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el derecho a la tierra.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la Reforma Agraria de 1953.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la Reforma Agraria.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La Reforma Agraria','La Reforma Agraria','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

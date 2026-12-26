DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='Levantamiento de Antonio Gallardo - 1661' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre el levantamiento de 1661 en La Paz (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el levantamiento de Antonio Gallardo: causas, desarrollo y represión (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha del levantamiento (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del levantamiento? ¿Por qué se rebelaron? ¿Qué consecuencias tuvo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha por la justicia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el levantamiento de Antonio Gallardo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas de levantamientos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Antonio Gallardo','Antonio Gallardo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='La sublevación mestiza liderada por Alejo Calatayud en Cochabamba en 1731' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre la sublevación de 1730 en Cochabamba (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la sublevación mestiza de Alejo Calatayud: causas (revisita y tributo), desarrollo y desenlace (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una dramatización breve (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Calatayud? ¿Por qué se sublevaron los mestizos? ¿Qué legado dejó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha social.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la sublevación de Alejo Calatayud.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa hechos históricos sobre Alejo Calatayud.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Alejo Calatayud','Alejo Calatayud','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='La Revolución en 1781 en Oruro liderada por Santos y S. Pagador. La participación de todas las castas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre los hermanos Rodríguez y la participación popular en Oruro (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la revolución de Oruro de 1781: líderes, participación de todas las castas oprimidas y desenlace (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de actores y demandas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la revolución de Oruro? ¿Qué unió a las castas? ¿Por qué fracasó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la unidad en la lucha social.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la revolución de Oruro de 1781.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza actores y demandas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Oruro 1781','Oruro 1781','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='La sublevación de Tomás Katari' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre el viaje de Tomás Katari a Buenos Aires (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la sublevación de Tomás Katari en Chayanta: demandas, viaje, prisión y muerte (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de su lucha (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Tomás Katari? ¿Qué reclamaba? ¿Qué nos enseña su lucha? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha por la justicia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la sublevación de Tomás Katari.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre Tomás Katari.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Tomás Katari','Tomás Katari','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='La rebelión del cacique de Tungasuka' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre José Gabriel Condorcanqui (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la rebelión del cacique de Tungasuca: causas, proclamas y alcance (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de sus proclamas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la rebelión? ¿Qué proponía? ¿Por qué fue importante? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha anticolonial.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la rebelión de Tungasuca.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza proclamas históricas sobre el cacique de Tungasuca.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El cacique de Tungasuca','El cacique de Tungasuca','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='Tupac Amaru. El cerco al Cuzco' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa el área de la rebelión (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Túpac Amaru II, el cerco al Cusco, la derrota y la represión (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una historieta de su rebelión (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Túpac Amaru? ¿Por qué fracasó el cerco? ¿Qué legado dejó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha anticolonial.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la rebelión de Túpac Amaru II.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Narra hechos en historietas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Túpac Amaru y el cerco al Cusco','Túpac Amaru y el cerco al Cusco','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='Tupak Katari y el cerco a La Paz' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Bartolina Sisa y Gregoria Apaza (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Túpac Katari, el cerco a La Paz (1781), el papel de Bartolina Sisa y Gregoria Apaza y su muerte (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una dramatización sobre el cerco (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del cerco a La Paz? ¿Qué papel tuvieron las mujeres? ¿Qué significa «volveré y seré millones»? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha de hombres y mujeres originarios.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el cerco a La Paz y sus líderes.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa hechos históricos sobre Túpac Katari y el cerco a La Paz.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Túpac Katari y el cerco a La Paz','Túpac Katari y el cerco a La Paz','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='La participación de Pedro Domingo Murillo en la represión a los rebeldes indígenas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos documentos sobre Pedro Domingo Murillo en 1781 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Analizamos críticamente la participación de Murillo en la represión a los rebeldes indígenas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Organizamos un debate sobre los héroes y sus contradicciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Murillo? ¿Cómo analizo a los personajes históricos? ¿Qué opino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Analiza críticamente la actuación de Murillo en 1781.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta en debates históricos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Murillo y la represión','Murillo y la represión','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
    AND trimestre=3 AND titulo='La tesis de la negación de la “leyenda negra de España” vs la tesis descolonizadora: “No fue descubrimiento' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos dos textos opuestos sobre la llegada de los españoles (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Analizamos la tesis de la «leyenda negra» y la tesis descolonizadora «no fue descubrimiento, fue invasión» (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un ensayo argumentativo con nuestra postura (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del debate? ¿Qué postura asumí? ¿Por qué es importante descolonizar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla una mirada crítica y descolonizadora.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las tesis sobre la llegada de los españoles.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta posturas en ensayos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Descubrimiento o invasión?','¿Descubrimiento o invasión?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='El Corán y la Sharía' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos imágenes de un ejemplar del Corán y de una mezquita (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el Corán como libro sagrado del Islam y la Sharía como ley religiosa: fuentes, normas y ámbitos que regula (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo entre la Sharía y una constitución laica como la CPE (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del Corán y la Sharía? ¿Qué diferencia hay entre ley religiosa y ley civil? ¿Por qué el Estado boliviano es laico? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Respeta la diversidad religiosa.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el Corán y la Sharía como bases del Islam.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara sistemas normativos religiosos y civiles.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El Corán y la Sharía','El Corán y la Sharía','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='La Ummah (Comunidad musulmana) al Estado Omeya' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en un mapa La Meca, Medina y Damasco (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la formación de la Ummah con Mahoma, la Hégira y el paso al califato Omeya con capital en Damasco (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo desde la Hégira hasta los Omeyas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Ummah? ¿Cómo una comunidad se volvió Estado? ¿Qué me llamó la atención? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la diversidad de las civilizaciones.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el paso de la Ummah al Estado Omeya.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo históricas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'De la Ummah al Estado Omeya','De la Ummah al Estado Omeya','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Los califatos y la expansión del Islam desde la Península Ibérica (Al-Andaluz) hasta la India' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Trazamos en un mapa la expansión del Islam desde Arabia hasta Al-Ándalus y la India (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los califatos y la expansión del Islam: Omeyas, Abasíes y Al-Ándalus en la Península Ibérica (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la expansión con fechas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la expansión del Islam? ¿Qué factores la explican? ¿Qué huella dejó en España y en América? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el intercambio cultural entre pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la expansión del Islam y sus califatos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa procesos de expansión en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La expansión del Islam','La expansión del Islam','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='La Yihad o “Guerra Santa”' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos dos definiciones distintas de la palabra yihad (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Analizamos el concepto de Yihad: esfuerzo espiritual y «guerra santa», y sus usos históricos y actuales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Organizamos un debate sobre los prejuicios hacia el mundo musulmán (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Yihad? ¿Qué prejuicios descubrí? ¿Cómo evito generalizar sobre un pueblo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza los prejuicios religiosos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los significados del concepto de Yihad.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta contra los estereotipos en debates.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La Yihad','La Yihad','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Los grandes avances científicos de la civilización Musulmana en matemáticas (sistema arábigo, el concepto del' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Escribimos un número con números romanos y luego con cifras arábigas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los avances de la civilización musulmana: sistema arábigo, el cero, álgebra, química, astronomía, medicina e ingeniería hidráulica (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un museo de aportes con fichas y ejemplos de uso actual (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la ciencia musulmana? ¿Qué uso a diario sin saberlo? ¿Por qué es importante reconocerlo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los aportes científicos de otras culturas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe los avances científicos de la civilización musulmana.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza exposiciones sobre aportes científicos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los aportes científicos musulmanes','Los aportes científicos musulmanes','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='El cristianismo y las persecuciones a los cristianos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos un fragmento sobre los mártires cristianos en Roma (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el origen del cristianismo, su expansión en el Imperio romano, las persecuciones y el Edicto de Milán (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de la persecución a la oficialización (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del cristianismo primitivo? ¿Por qué fue perseguido? ¿Qué relación tiene con la libertad de culto? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la libertad de culto.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el origen y las persecuciones del cristianismo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre el cristianismo y sus persecuciones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El cristianismo y sus persecuciones','El cristianismo y sus persecuciones','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='La Alta Edad media (Siglos V-X)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos imágenes de castillos y monasterios (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Alta Edad Media (siglos V-X): caída de Roma, reinos germánicos, imperio carolingio y papel de la Iglesia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de los reinos germánicos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Alta Edad Media? ¿Qué cambió tras la caída de Roma? ¿Qué papel tuvo la Iglesia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica de la historia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe las características de la Alta Edad Media.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa reinos medievales en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La Alta Edad Media','La Alta Edad Media','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='La Baja Edad Media (siglos X-XIV)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos una aldea feudal con un burgo medieval (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Baja Edad Media (siglos X-XIV): renacimiento urbano, burguesía, cruzadas, universidades y peste negra (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de cambios entre Alta y Baja Edad Media (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Baja Edad Media? ¿Qué cambió con las ciudades? ¿Qué efectos tuvo la peste? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe las características de la Baja Edad Media.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara las etapas de la Baja Edad Media.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La Baja Edad Media','La Baja Edad Media','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='El feudalismo, concepto, estructura económica, social y política' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Representamos con tarjetas la pirámide feudal (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el feudalismo: concepto, vasallaje, feudo, siervos de la gleba y estructura económica, social y política (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema del sistema feudal y lo comparamos con la hacienda colonial (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del feudalismo? ¿Qué semejanzas tiene con la hacienda? ¿Qué es la servidumbre? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la servidumbre.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la estructura del feudalismo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara sistemas económicos y sociales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El feudalismo','El feudalismo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='El renacimiento, como proceso de ruptura con el medioevo obscurantista' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos una pintura medieval con una renacentista (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el Renacimiento como ruptura con el medioevo: antropocentrismo, razón, arte y ciencia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo medioevo-renacimiento (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del Renacimiento? ¿Qué cambió en la forma de pensar? ¿Qué obra me impresionó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el Renacimiento como ruptura con el medioevo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara expresiones culturales del Renacimiento.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El Renacimiento','El Renacimiento','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Renovación de las ciencias' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos el modelo geocéntrico y el heliocéntrico (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la renovación científica del Renacimiento: Copérnico, Galileo, Kepler, Vesalio y el método experimental (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos fichas biográficas de científicos y sus aportes (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la renovación científica? ¿Qué enfrentaron los científicos? ¿Qué es pensar con evidencias? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la ciencia y la evidencia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe los aportes científicos del Renacimiento.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas biográficas de científicos de la renovación de las ciencias.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La renovación de las ciencias','La renovación de las ciencias','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='El retorno a los valores de la cultura grecolatina' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos edificios con columnas clásicas en nuestra ciudad (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el retorno a los valores grecolatinos: arte, arquitectura, filosofía y literatura clásica (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un registro fotográfico de influencias clásicas en edificios locales (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del retorno a lo clásico? ¿Dónde lo veo hoy? ¿Por qué se volvió a Grecia y Roma? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el patrimonio cultural.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el retorno a los valores grecolatinos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Registra influencias clásicas en su entorno.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El retorno a lo grecolatino','El retorno a lo grecolatino','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='La difusión de las ideas del humanismo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos una frase de Erasmo o Pico della Mirandola sobre la dignidad humana (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la difusión del humanismo: imprenta, Erasmo, Tomás Moro y la dignidad humana (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un afiche sobre la dignidad humana hoy (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del humanismo? ¿Qué papel tuvo la imprenta? ¿Cómo defiendo la dignidad humana? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la dignidad humana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la difusión de las ideas del humanismo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce afiches sobre valores humanistas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El humanismo','El humanismo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Diderot y los enciclopedistas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Hojeamos una enciclopedia impresa o digital (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Diderot y los enciclopedistas: ordenar el saber, razón y crítica al absolutismo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una enciclopedia del curso con artículos breves (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Enciclopedia? ¿Por qué era peligrosa para el poder? ¿Qué es compartir el saber? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el acceso al conocimiento.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el aporte de Diderot y los enciclopedistas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce artículos enciclopédicos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Diderot y la Enciclopedia','Diderot y la Enciclopedia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='John Locke y el derecho a la rebelión contra el tirano' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Discutimos: ¿qué hacer si un gobierno abusa de su poder? (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a John Locke: derechos naturales (vida, libertad, propiedad) y el derecho a la rebelión contra el tirano (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa conceptual del pensamiento de Locke (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Locke? ¿Cuándo es legítima la resistencia? ¿Qué derechos son naturales? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los derechos humanos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el pensamiento político de John Locke.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales sobre Locke y el derecho a la rebelión.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Locke y el derecho a la rebelión','Locke y el derecho a la rebelión','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Jacobo Rousseau y el Contrato Social' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Elaboramos entre todos las normas de convivencia del curso (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Rousseau y el Contrato Social: voluntad general, soberanía popular y bien común (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Redactamos un contrato social del curso (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Rousseau? ¿Qué es la soberanía popular? ¿Cómo funcionó nuestro contrato? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Practica la participación democrática.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el Contrato Social de Rousseau.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Redacta acuerdos de convivencia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Rousseau y el Contrato Social','Rousseau y el Contrato Social','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Charles de Montesquieu y la separación de poderes' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos qué pasaría si una sola persona hiciera las leyes, gobernara y juzgara (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Montesquieu y la separación de poderes, y su aplicación en los órganos del Estado boliviano (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un organigrama de los órganos del Estado según la CPE (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Montesquieu? ¿Por qué separar poderes? ¿Cómo se aplica en Bolivia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la democracia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la separación de poderes.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa los órganos del Estado.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Montesquieu y la separación de poderes','Montesquieu y la separación de poderes','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Descartes y la duda metódica' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ponemos en duda una afirmación cotidiana y buscamos pruebas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Descartes, el racionalismo y la duda metódica: «pienso, luego existo» (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un ejercicio aplicando los pasos del método a una noticia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la duda metódica? ¿Cómo verifico una noticia? ¿Para qué sirve dudar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la duda metódica de Descartes.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Aplica la duda metódica a la información.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Descartes y la duda metódica','Descartes y la duda metódica','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='La Revolución científica de Issac Newton' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Experimentamos con caídas de objetos y un péndulo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la revolución científica de Isaac Newton: gravitación universal, leyes del movimiento y método científico (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una exposición con experimentos sencillos de las leyes de Newton (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Newton? ¿Qué cambió en la ciencia? ¿Qué experimento me ayudó a entender? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la ciencia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los aportes de Newton.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Demuestra leyes con experimentos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La revolución científica de Newton','La revolución científica de Newton','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Desarrollo de la geografía moderna: Alexander Von Humboldt' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos un fragmento de los viajes de Humboldt por América (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Alexander von Humboldt y el desarrollo de la geografía moderna: observación, pisos ecológicos y relación naturaleza-sociedad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un perfil de pisos ecológicos de Bolivia al estilo Humboldt (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Humboldt? ¿Cómo observaba la naturaleza? ¿Qué pisos ecológicos tiene mi región? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la naturaleza.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el aporte de Humboldt a la geografía.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora perfiles de pisos ecológicos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Humboldt y la geografía moderna','Humboldt y la geografía moderna','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Desarrollo de la cartografía y la náutica en Europa a partir de los avances de la cultura musulmana' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos un astrolabio y una brújula (o imágenes) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el desarrollo de la cartografía y la náutica europeas a partir de los avances musulmanes: astrolabio, brújula, carabela (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa portulano sencillo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la cartografía? ¿Qué aportaron los musulmanes? ¿Cómo se orientaban los navegantes? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los aportes interculturales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el desarrollo de la cartografía y la náutica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas históricos sobre cartografía y náutica.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cartografía y náutica','Cartografía y náutica','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Coordenadas geográficas (Meridiano de Greenwich, Línea del Ecuador)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Jugamos a encontrar ciudades en un mapa con latitud y longitud (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las coordenadas geográficas: meridiano de Greenwich, línea del Ecuador, paralelos, meridianos, latitud y longitud (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Ubicamos en un mapa nuestra unidad educativa y otras ciudades con sus coordenadas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las coordenadas? ¿Cómo las uso en el celular? ¿Qué dificultad tuve? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el trabajo preciso.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las coordenadas geográficas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Ubica lugares con coordenadas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Coordenadas geográficas','Coordenadas geográficas','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Motivación de las exploraciones: de Aventura, Científicas, comerciales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Discutimos qué nos motivaría a viajar a un lugar desconocido (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las motivaciones de las exploraciones: aventura, ciencia, comercio, religión y poder (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de exploradores y sus motivaciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las exploraciones? ¿Qué motivo predominó? ¿Qué consecuencias tuvieron para los pueblos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla una mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las motivaciones de las exploraciones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza información en cuadros.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Por qué explorar?','¿Por qué explorar?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=1 AND titulo='Exploraciones de los pueblos nórdicos en el norte del continente americano' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Trazamos en un mapa la ruta vikinga a Groenlandia y Vinland (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las exploraciones de los pueblos nórdicos en el norte de América: Erik el Rojo, Leif Erikson y L''Anse aux Meadows (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de las rutas nórdicas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los nórdicos? ¿Quién llegó antes a América? ¿Qué es un «descubrimiento»? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las exploraciones nórdicas en América.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa rutas en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los nórdicos en América','Los nórdicos en América','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='El vapor y el carbón en el proceso productivo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos cómo el vapor mueve la tapa de una olla (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el vapor y el carbón en el proceso productivo: máquina de Watt, minas de carbón y energía industrial (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema del funcionamiento de la máquina de vapor (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del vapor y el carbón? ¿Qué cambió en la producción? ¿Qué efectos ambientales tuvo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el cuidado ambiental.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el uso del vapor y el carbón en la producción.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa el funcionamiento de máquinas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Vapor y carbón','Vapor y carbón','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='La mecanización del proceso de producción' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos tejer a mano con un telar mecánico (videos o imágenes) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la mecanización de la producción: fábricas, telares mecánicos, producción en serie y división del trabajo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Simulamos en el aula una producción artesanal y otra en serie (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la mecanización? ¿Qué se gana y qué se pierde? ¿Cómo se sintió trabajar en serie? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el trabajo digno.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la mecanización de la producción.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Simula procesos productivos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La mecanización','La mecanización','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='La revolución en el transporte: Vías férreas, canales, carreteras' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos el tiempo de viaje entre dos ciudades a pie, en tren y en bus (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la revolución en el transporte: ferrocarriles, canales, carreteras y barcos a vapor (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo del transporte (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del transporte? ¿Cómo cambió el comercio? ¿Qué transporte falta en mi región? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integración de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la revolución en el transporte.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la revolución en el transporte.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Revolución en el transporte','Revolución en el transporte','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='Trasformación del rol social de campesino a obrero' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios de obreros del siglo XIX (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la transformación del campesino en obrero: migración, jornadas, trabajo infantil y condiciones de vida (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una historieta de una familia que migra a la ciudad fabril (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta transformación? ¿Cómo vivían los obreros? ¿Qué derechos se conquistaron? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los derechos laborales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la transformación del campesino en obrero.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Narra procesos sociales en historietas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'De campesino a obrero','De campesino a obrero','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='Detonantes de la Revolución: Las leyes del azúcar y del papel sellado para recaudar impuestos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Simulamos un impuesto injusto en el curso (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los detonantes de la revolución norteamericana: Ley del Azúcar, Ley del Timbre y «no taxation without representation» (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de causas de la independencia de EE.UU. (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estos impuestos? ¿Por qué causaron protesta? ¿Qué es la representación? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la participación ciudadana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los detonantes de la revolución norteamericana.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza causas en esquemas sobre las leyes del azúcar y del papel sellado.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las leyes del azúcar y del papel sellado','Las leyes del azúcar y del papel sellado','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='La denominada “fiesta del Te”' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Dramatizamos el motín del té de Boston (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el motín del té de Boston (1773): causas, protagonistas y consecuencias (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una noticia de periódico de la época (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del motín del té? ¿Fue legítima la protesta? ¿Qué consecuencias trajo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la protesta pacífica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el motín del té de Boston.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Redacta noticias históricas sobre la fiesta del té.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La fiesta del té','La fiesta del té','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='El congreso de Filadelfia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el inicio de la Declaración de Independencia de 1776 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el congreso de Filadelfia y la Declaración de Independencia: derechos inalienables y gobierno por consentimiento (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de las ideas de la Declaración y sus contradicciones (esclavitud) (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del congreso de Filadelfia? ¿Qué ideas ilustradas veo? ¿Quiénes quedaron excluidos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el congreso de Filadelfia y la Declaración.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza documentos históricos sobre el congreso de Filadelfia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El congreso de Filadelfia','El congreso de Filadelfia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='Batallas de Saratoga y de Yorktown' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa de las trece colonias las batallas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las batallas de Saratoga y Yorktown y su importancia en la independencia norteamericana (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la guerra con sus batallas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas batallas? ¿Por qué fueron decisivas? ¿Qué costo tuvo la guerra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las batallas decisivas de la independencia norteamericana.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa batallas en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Saratoga y Yorktown','Saratoga y Yorktown','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='La Intervención de Francia (Lafayette)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre el marqués de Lafayette (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la intervención de Francia en la independencia de EE.UU.: motivos, Lafayette y consecuencias para Francia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de Lafayette y de la alianza franco-americana (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la intervención francesa? ¿Por qué ayudó Francia? ¿Qué efectos tuvo en la propia Francia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la solidaridad entre pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la intervención francesa en la independencia norteamericana.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas históricas sobre la intervención francesa.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La intervención francesa','La intervención francesa','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='El Tratado de París' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa el territorio reconocido en 1783 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el Tratado de París (1783): reconocimiento de la independencia y fronteras (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa del nuevo país y sus límites (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del Tratado de París? ¿Qué se reconoció? ¿Qué pasó con los pueblos indígenas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el Tratado de París de 1783.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa cambios territoriales sobre el Tratado de París.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El Tratado de París','El Tratado de París','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='Irradiación del pensamiento a América y Europa' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Trazamos flechas de influencia de la independencia de EE.UU. hacia Francia y América Latina (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la irradiación del pensamiento independentista y republicano a América y Europa (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de influencias (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la irradiación de ideas? ¿Cómo llegaron a Charcas? ¿Qué ideas siguen vigentes? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la libertad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la influencia de la independencia de EE.UU.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa influencias en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La irradiación del pensamiento','La irradiación del pensamiento','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='La insubordinación del Estado Llano y la Asamblea Nacional' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Representamos los tres estados de Francia con tarjetas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la insubordinación del Tercer Estado, los Estados Generales, la Asamblea Nacional y la toma de la Bastilla (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de 1789 (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del Tercer Estado? ¿Por qué se rebeló? ¿Qué significa la toma de la Bastilla? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la igualdad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la insubordinación del Tercer Estado.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre el Estado llano y la Asamblea Nacional.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El Estado llano y la Asamblea Nacional','El Estado llano y la Asamblea Nacional','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='El Régimen del Terror y la abolición del feudalismo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos la Declaración de los Derechos del Hombre y del Ciudadano (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la abolición del feudalismo, la Declaración de derechos y el Régimen del Terror (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Organizamos un debate: ¿se justifica la violencia por una causa? (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del Terror? ¿Qué derechos se proclamaron? ¿Qué opino de la violencia política? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la violencia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la abolición del feudalismo y el Régimen del Terror.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta en debates sobre el Terror y el fin del feudalismo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El Terror y el fin del feudalismo','El Terror y el fin del feudalismo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='Robespierre, Danton y Murat' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos fragmentos de discursos de estos líderes (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Robespierre, Danton y Marat: ideas, papel en la revolución y destino (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos fichas comparativas de los tres (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estos líderes? ¿Qué los diferenciaba? ¿Qué me enseña su destino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe a los líderes de la Revolución francesa.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara a Robespierre, Danton y Marat.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Robespierre, Danton y Marat','Robespierre, Danton y Marat','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='Las agresiones de las monarquías europeas a la Francia Revolucionaria' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa las monarquías que atacaron a Francia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las agresiones de las monarquías europeas a la Francia revolucionaria y la defensa nacional (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de las coaliciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las agresiones? ¿Por qué temían las monarquías? ¿Cómo respondió Francia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las agresiones de las monarquías a Francia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa coaliciones en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las monarquías contra la Francia revolucionaria','Las monarquías contra la Francia revolucionaria','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='Las coaliciones de las monarquías contra Napoleón' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ordenamos las coaliciones en una línea del tiempo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el ascenso de Napoleón y las coaliciones de las monarquías en su contra (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de coaliciones y resultados (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Napoleón y las coaliciones? ¿Cómo llegó al poder? ¿Qué legado dejó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las coaliciones contra Napoleón.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza información en cuadros sobre las coaliciones contra Napoleón.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las coaliciones contra Napoleón','Las coaliciones contra Napoleón','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='Las campañas de Italia y Austria' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Seguimos en un mapa las campañas napoleónicas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las campañas de Italia y Austria: Austerlitz y la expansión del imperio (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa del imperio napoleónico (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las campañas? ¿Cómo se expandió el imperio? ¿Qué costo humano tuvo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las campañas napoleónicas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa expansiones en mapas sobre las campañas de Italia y Austria.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las campañas de Italia y Austria','Las campañas de Italia y Austria','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=2 AND titulo='La Batalla de Waterloo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el relato de la batalla de Waterloo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la caída de Napoleón: Rusia, Elba, los Cien Días y Waterloo, y el Congreso de Viena (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una historieta de la caída de Napoleón (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Waterloo? ¿Por qué cayó Napoleón? ¿Qué cambió en Europa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la caída de Napoleón.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Narra procesos en historietas sobre Waterloo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Waterloo','Waterloo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='La influencia Ideológica de la Ilustración y de la Revolución Francesa. Los efectos de las Guerras' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos cómo la invasión de España por Napoleón afectó a América (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la influencia de la Ilustración y de la Revolución francesa, el bloqueo a Inglaterra y la invasión francesa a España como antecedentes (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de causas externas de la independencia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las causas externas? ¿Cómo llegaron las ideas? ¿Cuál fue la más importante? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las causas externas de la independencia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza causas en esquemas sobre las ideas que llegaron a Charcas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las ideas que llegaron a Charcas','Las ideas que llegaron a Charcas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='Levantamiento Haitiano en contra del sistema colonial' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos Haití en el mapa del Caribe (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el levantamiento haitiano contra el sistema colonial y esclavista: Toussaint Louverture y la primera república negra (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de la revolución haitiana (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Haití? ¿Por qué es tan importante? ¿Por qué se la nombra poco? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la esclavitud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la revolución haitiana.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas históricas sobre la revolución haitiana.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La revolución haitiana','La revolución haitiana','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='La llegada del brigadier José Manuel de Goyeneche y las pretensiones portuguesas: Carlota Joaquina de Borbón' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos cartas de la época sobre las pretensiones portuguesas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la llegada de Goyeneche y las pretensiones de Carlota Joaquina de Borbón sobre el Río de La Plata y Charcas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de los intereses en juego (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta crisis? ¿Qué intereses chocaban? ¿Cómo reaccionó Chuquisaca? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la crisis de Goyeneche y Carlota Joaquina.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza intereses en cuadros.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Goyeneche y Carlota Joaquina','Goyeneche y Carlota Joaquina','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='Las contradicciones entre criollos y españoles y la emergencia del proyecto de revolución separatista criolla' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Debatimos en roles entre criollos y españoles (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las contradicciones entre criollos y españoles y el proyecto de revolución separatista criolla (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de demandas criollas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del proyecto criollo? ¿Qué buscaban? ¿Incluía a los indígenas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el proyecto separatista criollo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza demandas en cuadros.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Criollos contra españoles','Criollos contra españoles','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='La sobreexplotación y opresión a los indígenas y la emergencia del proyecto de Revolución Social de' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos el proyecto criollo y el indígena (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la sobreexplotación indígena y el proyecto de revolución social para aniquilar las estructuras coloniales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo de ambos proyectos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los dos proyectos? ¿Cuál triunfó? ¿Qué quedó pendiente? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la justicia social.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Compara los proyectos de independencia criollo e indígena.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos sobre el proyecto de revolución social.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El proyecto de revolución social','El proyecto de revolución social','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='Revolución del 25 de mayo de 1809 – Chuquisaca; Revolución del 16 de julio de 1809 – La Paz; Revolución de' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ordenamos en una línea del tiempo las revoluciones de Chuquisaca, La Paz, Buenos Aires y Cochabamba (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las revoluciones del 25 de mayo y 16 de julio de 1809, de mayo de 1810 y del 14 de septiembre de 1810 (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo con protagonistas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas revoluciones? ¿Qué las unía? ¿Qué pasó en mi departamento? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha por la libertad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las revoluciones de 1809 y 1810.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre las revoluciones de 1809 y 1810.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las revoluciones de 1809 y 1810','Las revoluciones de 1809 y 1810','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='Revoluciones en otras ciudades del continente: Santiago, Quito, Caracas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa Santiago, Quito y Caracas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las revoluciones de Santiago, Quito y Caracas y su relación con Charcas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa continental de juntas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las revoluciones continentales? ¿Qué tenían en común? ¿Fue un proceso conjunto? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integración latinoamericana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las revoluciones continentales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa en mapas las revoluciones en el continente.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Revoluciones en el continente','Revoluciones en el continente','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='La Republiqueta de Ayo Ayo; Juana Azurduy, Asencio Padilla y la Republiqueta de la Laguna' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Juana Azurduy y Manuel Asencio Padilla (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las republiquetas de Ayo Ayo y de La Laguna: guerra de guerrillas y protagonistas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de las republiquetas con sus líderes (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las republiquetas? ¿Cómo era la guerra de guerrillas? ¿Qué papel tuvo Juana? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el aporte de mujeres y pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las republiquetas de Ayo Ayo y La Laguna.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa republiquetas en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Ayo Ayo y la Laguna','Ayo Ayo y la Laguna','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='Ildefonso de las Muñecas y la Republiqueta de Larecaja; la Republiqueta de Lipez de V. Camargo; Juan Antonio' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Asignamos a cada grupo una republiqueta (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las republiquetas de Larecaja, Lípez, Vallegrande y Santa Cruz: Muñecas, Camargo, Arenales y Warnes (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa colectivo con fichas de cada una (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las republiquetas? ¿Qué republiqueta hubo en mi región? ¿Por qué resistieron tanto? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria histórica regional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe las republiquetas de distintas regiones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas colectivos sobre otras republiquetas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Otras republiquetas','Otras republiquetas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='El desvío de la guerra hacia Chile, el cruce de los Andes del Ejército de San Martín, liberación de Chile. La' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Trazamos en un mapa las rutas de San Martín y Bolívar (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el cruce de los Andes, la liberación de Chile y Perú, la guerra en el norte y la batalla de Ayacucho (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de las campañas libertadoras (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las campañas? ¿Cómo confluyeron? ¿Qué significó Ayacucho para Charcas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integración latinoamericana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las campañas libertadoras.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa campañas en mapas sobre San Martín, Bolívar y Ayacucho.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'San Martín, Bolívar y Ayacucho','San Martín, Bolívar y Ayacucho','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='Situación de la mujer en la colonia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos fragmentos sobre la vida de mujeres coloniales (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la situación de la mujer en la colonia según su casta: indígenas, criollas, mestizas, esclavizadas y monjas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo sobre la mujer en la colonia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la mujer en la colonia? ¿Qué desigualdades vivían? ¿Qué persiste hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la igualdad de género.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe la situación de la mujer en la colonia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara situaciones sociales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La mujer en la colonia','La mujer en la colonia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='Kurusa llawi, Tomasina Silvestre, Isidora Katari, Mikaela Bastidas, Bartolina Sisa, Gregoria Apaza' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos biografías breves de Bartolina Sisa y Mikaela Bastidas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Kurusa Llawi, Tomasina Silvestre, Isidora Katari, Mikaela Bastidas, Bartolina Sisa y Gregoria Apaza (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una galería de mujeres luchadoras (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas mujeres? ¿Por qué se las nombra poco? ¿Qué nos inspira de ellas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el aporte de las mujeres indígenas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe la lucha de mujeres indígenas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce galerías biográficas de mujeres indígenas en la lucha.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Mujeres indígenas en la lucha','Mujeres indígenas en la lucha','cultural',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='Vicenta Juariste Eguino, Manuela Gandarillas, Ana Barba. Juana Azurduy y su impacto político en Latinoamérica' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Vicenta Juaristi Eguino y las heroínas de la Coronilla (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos a Vicenta Juaristi Eguino, Manuela Gandarillas, Ana Barba y Juana Azurduy y su impacto en Latinoamérica (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos biografías ilustradas sobre Juana Azurduy y otras heroínas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las heroínas? ¿Qué impacto tuvo Juana? ¿Qué mujeres luchan hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la igualdad de género.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Describe el aporte de las heroínas de la independencia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora biografías ilustradas sobre Juana Azurduy y otras heroínas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Juana Azurduy y otras heroínas','Juana Azurduy y otras heroínas','cultural',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='LEY No. 348 – LEY INTEGRAL PARA GARANTIZAR A LAS' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos casos (ficticios) de violencia y buscamos a dónde acudir (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Ley 348 integral para garantizar a las mujeres una vida libre de violencia: objeto, alcance, definiciones y tipos de violencia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un afiche con rutas de denuncia de nuestro municipio (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Ley 348? ¿Qué tipos de violencia hay? ¿Cómo puedo ayudar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza toda forma de violencia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la Ley 348 y los tipos de violencia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Produce material informativo sobre la ley.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Ley 348','Ley 348','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
    AND trimestre=3 AND titulo='LEY No. 243 CONTRA EL ACOSO Y VIOLENCIA POLÍTICA' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos una noticia de acoso político a una autoridad mujer (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Ley 243 contra el acoso y la violencia política hacia las mujeres: definiciones y sanciones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de caso y propuestas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Ley 243? ¿Qué es el acoso político? ¿Por qué importa la participación de las mujeres? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la participación política de las mujeres.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la Ley 243.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza casos de acoso político.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Ley 243 contra el acoso político','Ley 243 contra el acoso político','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La incursión del ejército vencedor de Ayacucho en el Alto Perú y sus repercusiones en la paulatina' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa Ayacucho y Tumusla (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la incursión del ejército vencedor de Ayacucho en el Alto Perú, la desintegración realista y la batalla de Tumusla (1825) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo de Ayacucho a Tumusla (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Tumusla? ¿Por qué se desintegró el ejército realista? ¿Qué significó para Charcas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria histórica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el fin del ejército realista en Charcas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre Tumusla y el fin del ejército realista.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Tumusla y el fin del ejército realista','Tumusla y el fin del ejército realista','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='El decreto del 9 de febrero y la Convocatoria a la Asamblea de representantes' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos fragmentos del decreto de Sucre de 1825 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el decreto del 9 de febrero de 1825 y la convocatoria a la Asamblea de representantes (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis del decreto y sus efectos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del decreto? ¿Qué decidió? ¿Por qué fue clave para crear Bolivia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la historia de Bolivia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el decreto del 9 de febrero de 1825.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza documentos históricos sobre el decreto del 9 de febrero.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El decreto del 9 de febrero','El decreto del 9 de febrero','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La exclusión de indígenas en la convocatoria a la Asamblea' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Revisamos los requisitos para ser representante en 1825 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Analizamos la exclusión de los indígenas en la convocatoria a la Asamblea y sus consecuencias (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Organizamos un debate sobre la exclusión en la fundación de Bolivia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la exclusión indígena? ¿Por qué se los excluyó? ¿Cómo lo corrige la CPE de 2009? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la exclusión.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la exclusión indígena en la Asamblea de 1825.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta en debates sobre los excluidos de la Asamblea.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los excluidos de la Asamblea','Los excluidos de la Asamblea','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La desestructuración de las guerrillas y la estructuración política de la oligarquía criolla' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos a los guerrilleros con los asambleístas de 1825 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la desestructuración de las guerrillas y la estructuración política de la oligarquía criolla (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de quiénes lucharon y quiénes gobernaron (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de este proceso? ¿Quiénes se beneficiaron? ¿Qué pasó con los guerrilleros? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la estructuración del poder criollo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara a los actores del fin de las guerrillas y el poder criollo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Fin de las guerrillas y poder criollo','Fin de las guerrillas y poder criollo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='Instalación de la asamblea deliberante' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Dramatizamos una sesión de la asamblea de 1825 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la instalación de la asamblea deliberante, el debate y el Acta de Independencia del 6 de agosto (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una síntesis del Acta de Independencia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la asamblea? ¿Qué opciones se debatieron? ¿Qué decidió? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la asamblea deliberante de 1825.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Sintetiza documentos fundacionales sobre la asamblea deliberante.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La asamblea deliberante','La asamblea deliberante','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La composición criolla y oligárquica de la Asamblea de representantes de las cinco provincias de la Real' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos la lista de asambleístas por provincia y profesión (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la composición criolla y oligárquica de la asamblea de las cinco provincias de Charcas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un gráfico de la composición de la asamblea (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la composición? ¿A quiénes representaba? ¿Qué consecuencias tuvo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Analiza la composición de la asamblea de 1825.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora gráficos estadísticos sobre la composición de la asamblea oligárquica.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Una asamblea oligárquica','Una asamblea oligárquica','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La resistencia de las castas criollas a las reformas de los libertadores' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos decretos de Bolívar sobre el tributo y las tierras (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la resistencia de las castas criollas a las reformas de los libertadores (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de reformas y resistencias (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las reformas? ¿Por qué se resistieron? ¿Qué reformas fracasaron? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la justicia social.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la resistencia criolla a las reformas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza reformas y resistencias.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Resistencia a las reformas','Resistencia a las reformas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='Los intentos de Sucre de quebrar el poder económico de la Iglesia. La confabulación interna y externa contra' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre la confiscación de bienes eclesiásticos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los intentos de Sucre de quebrar el poder económico de la Iglesia y la confabulación contra su gobierno (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una historieta del gobierno de Sucre hasta el motín de 1828 (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del gobierno de Sucre? ¿Por qué se conspiró en su contra? ¿Qué legado dejó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el gobierno de Sucre y la oposición que enfrentó.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Narra procesos en historietas sobre Sucre y la Iglesia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Sucre y la Iglesia','Sucre y la Iglesia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La invasión del Perú a Bolivia y el tratado de Piquiza' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa la ruta de Gamarra (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la invasión peruana de 1828 y el tratado de Piquiza (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis del tratado (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la invasión? ¿Qué impuso Piquiza? ¿Cómo afectó la soberanía? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la invasión peruana y el tratado de Piquiza.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza tratados.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La invasión peruana y Piquiza','La invasión peruana y Piquiza','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='Las contradicciones de las fuerzas gamarristas con las crucistas en la pugna por tomar el poder en Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Representamos en roles a ambos bandos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las contradicciones entre gamarristas y crucistas en la pugna por el poder en Bolivia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo de ambos grupos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta pugna? ¿Qué intereses había? ¿Cómo terminó? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la pugna entre gamarristas y crucistas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara a gamarristas y crucistas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Gamarristas y crucistas','Gamarristas y crucistas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='Las políticas de Santa Cruz en el fortalecimiento de las instituciones coloniales que sobrevivieron a la' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos datos sobre el tributo indígena en las arcas del Estado (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las políticas de Santa Cruz que fortalecieron instituciones coloniales: servidumbre y tributo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de luces y sombras de su gobierno (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Santa Cruz? ¿Por qué se mantuvo el tributo? ¿Qué opino de su gobierno? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las políticas de Santa Cruz.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza gobiernos con argumentos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Santa Cruz, servidumbre y tributo','Santa Cruz, servidumbre y tributo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La moneda feble' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Simulamos un mercado con monedas de distinto valor real (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la moneda feble: baja ley de plata, causas y efectos en la economía (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una infografía de la moneda feble (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la moneda feble? ¿Quién ganaba y quién perdía? ¿Qué es la inflación? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la honestidad económica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la moneda feble y sus efectos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora infografías sobre la moneda feble.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La moneda feble','La moneda feble','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='Las batallas de Yanacocha y Socabaya' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa las batallas de la Confederación (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las batallas de Yanacocha y Socabaya y la formación de la Confederación Perú-Boliviana (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la Confederación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas batallas? ¿Qué permitieron? ¿Por qué se temía a la Confederación? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integración de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las batallas que dieron origen a la Confederación.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa la Confederación en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Yanacocha y Socabaya','Yanacocha y Socabaya','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La nueva invasión peruana a Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Seguimos en el mapa la invasión de 1841 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la nueva invasión peruana y la batalla de Ingavi (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de la batalla de Ingavi (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Ingavi? ¿Qué consolidó? ¿Cómo se defendió Bolivia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la invasión peruana y la batalla de Ingavi.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas históricas sobre la nueva invasión peruana.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La nueva invasión peruana','La nueva invasión peruana','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='Las pugnas entre librecambistas y proteccionistas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Debatimos si conviene importar tela barata o proteger la producción local (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las pugnas entre librecambistas y proteccionistas en la Bolivia del siglo XIX (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Organizamos un debate en roles entre librecambistas y proteccionistas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de esta pugna? ¿Qué postura me convence? ¿Qué pasa hoy con la producción nacional? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la producción nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la pugna entre librecambistas y proteccionistas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta las posturas de librecambistas y proteccionistas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Librecambistas y proteccionistas','Librecambistas y proteccionistas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='El monopolio de la Quina' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos la corteza de quina e investigamos su uso contra la malaria (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el monopolio estatal de la quina: producción, exportación y pérdida del mercado (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una infografía de la quina (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la quina? ¿Por qué se perdió el mercado? ¿Qué recursos tenemos hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los recursos naturales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el monopolio de la quina.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora infografías económicas sobre el monopolio de la quina.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El monopolio de la quina','El monopolio de la quina','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='El proyecto popular de Belzú' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos frases atribuidas a Belzú (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el proyecto popular de Manuel Isidoro Belzú: apoyo artesanal, proteccionismo y caudillismo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de medidas y apoyos sociales (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Belzú? ¿Por qué lo apoyaban los artesanos? ¿Qué opino del caudillismo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el proyecto popular de Belzú.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Organiza medidas de gobierno sobre el proyecto popular de Belzú.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El proyecto popular de Belzú','El proyecto popular de Belzú','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La acumulación originaria a través de la hacienda latifundista (G. Rodríguez)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos un análisis de Gustavo Rodríguez (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la acumulación originaria a través de la hacienda latifundista (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de la acumulación de tierras (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la acumulación originaria? ¿Cómo se formaron los latifundios? ¿Quiénes perdieron? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el derecho a la tierra.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la acumulación originaria a través de la hacienda.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa procesos económicos sobre la hacienda latifundista.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La hacienda latifundista','La hacienda latifundista','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='Gobierno civil dictatorial José María Linares' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre la dictadura civil de Linares (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el gobierno civil dictatorial de José María Linares: reformas, represión y caída (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de su gobierno (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Linares? ¿Puede un civil ser dictador? ¿Qué valoro de la democracia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la democracia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el gobierno de José María Linares.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas de gobiernos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El gobierno de Linares','El gobierno de Linares','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='Las leyes de Exvinculación' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos un fragmento de la ley de Exvinculación de 1874 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las leyes de Exvinculación: desconocimiento de la propiedad comunal, revisitas y expansión de la hacienda (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de causas y efectos sobre el ayllu (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Exvinculación? ¿Cómo afectó a las comunidades? ¿Cómo resistieron? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la propiedad comunitaria.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las leyes de Exvinculación y sus efectos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza causas y efectos sobre las leyes de Exvinculación.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las leyes de Exvinculación','Las leyes de Exvinculación','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=1 AND titulo='La Revolución igualitaria de Andrés Ibáñez' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Andrés Ibáñez en Santa Cruz (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la revolución igualitaria de Andrés Ibáñez: demandas sociales y represión (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha biográfica y del movimiento (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de Ibáñez? ¿Qué reclamaban los igualitarios? ¿Por qué fueron reprimidos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la justicia social.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la revolución igualitaria de Andrés Ibáñez.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas biográficas sobre la revolución igualitaria de Ibáñez.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La revolución igualitaria de Ibáñez','La revolución igualitaria de Ibáñez','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='Antecedentes y causas: el descubrimiento del Guano y el desarrollo de la industria salitrera. La crisis de la' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa el litoral boliviano y las zonas de guano y salitre (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el descubrimiento del guano, la industria salitrera, la crisis chilena y su avance hacia Atacama (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de recursos e intereses (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las causas de la guerra? ¿Qué intereses había? ¿Qué capitales extranjeros participaban? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía sobre los recursos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los antecedentes de la Guerra del Pacífico.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa recursos en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Guano, salitre y Atacama','Guano, salitre y Atacama','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='Los tratados de medianería y de 1874' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos los textos de ambos tratados (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el tratado de medianería y el tratado de 1874 con Chile (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo sobre los tratados de 1866 y 1874 (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los tratados? ¿Qué cedía Bolivia? ¿Qué se incumplió? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el cumplimiento de acuerdos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los tratados de 1866 y 1874.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Compara tratados.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los tratados de 1866 y 1874','Los tratados de 1866 y 1874','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='El tratado de Alianza defensiva con el Perú' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos el tratado secreto de 1873 (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el tratado de alianza defensiva entre Bolivia y Perú (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de la alianza (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la alianza? ¿Por qué era secreta? ¿Cómo influyó en la guerra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la cooperación entre pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la alianza defensiva con el Perú.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza tratados.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La alianza con el Perú','La alianza con el Perú','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='La nacionalización del Guano por el Perú' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Analizamos qué significa nacionalizar un recurso (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la nacionalización del guano y salitre por el Perú y su efecto en los capitales chilenos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de intereses (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la nacionalización? ¿A quién afectó? ¿Qué relación tiene con la guerra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la soberanía sobre los recursos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la nacionalización del guano por el Perú.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa los intereses económicos en la nacionalización del guano.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La nacionalización del guano','La nacionalización del guano','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='La campaña del Tarapacá: el desembarco en Pisagua. La retirada de camarones. Las batallas de San Francisco y' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Seguimos en el mapa la campaña del Tarapacá (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos Pisagua, la retirada de Camarones, San Francisco, Tarapacá y los golpes de Estado en Bolivia y Perú (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la campaña (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la campaña? ¿Por qué se perdió? ¿Qué papel tuvo la retirada de Camarones? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria histórica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la campaña del Tarapacá.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa campañas en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La campaña del Tarapacá','La campaña del Tarapacá','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='La campaña de Tacna. La batalla del Alto de la Alianza. La toma de Arica. La retirada del ejército boliviano' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios de la batalla del Alto de la Alianza (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la campaña de Tacna, la batalla del Alto de la Alianza, la toma de Arica y la retirada boliviana (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo sobre Tacna y Arica (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la campaña de Tacna? ¿Qué significó para Bolivia? ¿Cómo honramos a los combatientes? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la memoria histórica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la campaña de Tacna.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre Tacna y Arica.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Tacna y Arica','Tacna y Arica','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='La campaña de Lima. Las batallas de Chorrillos y Miraflores. La toma chilena de la capital peruana' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Seguimos en el mapa la ocupación de Lima (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las batallas de Chorrillos y Miraflores y la toma chilena de Lima (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una ficha de la campaña (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la campaña de Lima? ¿Qué sufrió la población? ¿Qué costo tuvo la guerra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la campaña de Lima.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora fichas históricas sobre la campaña de Lima.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La campaña de Lima','La campaña de Lima','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='La campaña de la Breña. La resistencia peruana al ejército chileno en la sierra' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Andrés Avelino Cáceres (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la campaña de la Breña: resistencia peruana en la sierra (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una historieta de la resistencia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Breña? ¿Quiénes resistieron? ¿Qué nos enseña? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la resistencia de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la campaña de la Breña.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Narra en historietas la resistencia de la Breña.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La resistencia de la Breña','La resistencia de la Breña','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='El surgimiento del capitalismo en Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos fotos de minas e ingenios del siglo XIX (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el surgimiento del capitalismo en Bolivia: minería de la plata, capitales y trabajo asalariado (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de los cambios económicos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del capitalismo en Bolivia? ¿Quiénes se enriquecieron? ¿Cómo vivían los mineros? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora el trabajo digno.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el surgimiento del capitalismo en Bolivia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa los cambios económicos con la llegada del capitalismo a Bolivia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El capitalismo llega a Bolivia','El capitalismo llega a Bolivia','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='La instrumentalización del Estado boliviano por los patriarcas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Aniceto Arce y Gregorio Pacheco (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la instrumentalización del Estado boliviano por los patriarcas de la plata (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro de intereses y políticas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los patriarcas? ¿Cómo usaron el Estado? ¿Qué es el conflicto de intereses? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza el uso privado del Estado.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la influencia de los patriarcas de la plata.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza los intereses políticos de los patriarcas de la plata.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los patriarcas de la plata','Los patriarcas de la plata','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='El monopolio estatal en el rescate de las pastas de plata' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Simulamos la compra estatal obligatoria de plata (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el monopolio estatal en el rescate de las pastas de plata y su abolición (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un análisis de quién ganó con su abolición (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del rescate? ¿Por qué se abolió? ¿Qué efectos tuvo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla la mirada crítica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el monopolio del rescate de pastas de plata.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Analiza la política económica del rescate de las pastas de plata.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El rescate de las pastas de plata','El rescate de las pastas de plata','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='Los primeros ferrocarriles para servir a la minería' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Trazamos en el mapa las primeras líneas férreas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos los primeros ferrocarriles al servicio de la minería: Antofagasta-Oruro y sus efectos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa ferroviario (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los ferrocarriles? ¿A quién servían? ¿Qué efectos tuvieron en la producción nacional? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integración nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica los primeros ferrocarriles y su función.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora mapas ferroviarios.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los primeros ferrocarriles','Los primeros ferrocarriles','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='La primera generación de partidos políticos: Conservador y liberal' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos idearios con tarjetas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la primera generación de partidos políticos: Conservador y Liberal (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo sobre conservadores y liberales (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de los partidos? ¿Qué intereses representaban? ¿Qué cambió con ellos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la participación política.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Compara los partidos Conservador y Liberal.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos sobre conservadores y liberales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Conservadores y liberales','Conservadores y liberales','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='Las contradicciones entre el Norte y el Sur; entre la emergente minería del estaño y la decadente de la Plata' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos en el mapa las regiones del estaño y la plata (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las contradicciones entre Norte y Sur: estaño y plata, federales y unitarios, liberales y conservadores (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de contradicciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas contradicciones? ¿Qué estaba en juego? ¿Cómo se resolvieron? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la unidad en la diversidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica las contradicciones regionales y económicas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa conflictos en mapas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Norte contra Sur','Norte contra Sur','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='La disputa por la capitalía y la ley de radicatoria' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Debatimos dónde debería estar la sede de gobierno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la disputa por la capitalía y la ley de radicatoria (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Organizamos un debate en roles sobre la ley de radicatoria (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la capitalía? ¿Por qué hubo conflicto? ¿Qué dice hoy la CPE? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la unidad nacional.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la disputa por la capitalía.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Argumenta posturas sobre la ley de radicatoria.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La ley de radicatoria','La ley de radicatoria','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='El gobierno liberal provisional en La Paz. La campaña de las tropas del ejército constitucional. La' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos sobre Pablo Zárate Willka (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la Guerra Federal: el gobierno liberal en La Paz, la sublevación indígena de Zárate Willka, Cosmini y Ayo Ayo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos una línea del tiempo sobre la Guerra Federal y Zárate Willka (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Guerra Federal? ¿Qué buscaba Willka? ¿Por qué fue traicionado? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la lucha indígena.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica la Guerra Federal y la sublevación de Zárate Willka.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora líneas del tiempo sobre la Guerra Federal y Zárate Willka.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La Guerra Federal y Zárate Willka','La Guerra Federal y Zárate Willka','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='El auge de la goma en relación a la industria del automóvil en Europa' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Observamos objetos de caucho y su origen (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el auge de la goma por la industria del automóvil en Europa (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un esquema de la cadena de la goma (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del auge de la goma? ¿Quién ganaba? ¿Qué pasó en la Amazonía? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora los recursos amazónicos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el auge de la goma.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa la cadena productiva del auge de la goma.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El auge de la goma','El auge de la goma','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='Las estradas gomeras y la esclavización de la población indígena, mediante el enganche. La creación de Puerto' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Leemos testimonios sobre el enganche (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos las estradas gomeras, la esclavización indígena mediante el enganche y la creación de Puerto Alonso (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un informe sobre el enganche (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del enganche? ¿Cómo se esclavizó a los indígenas? ¿Qué es la trata hoy? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Rechaza la explotación.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el sistema de enganche en las gomeras.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora informes históricos sobre las estradas gomeras y el enganche.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Estradas gomeras y enganche','Estradas gomeras y enganche','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=2 AND titulo='El primer intento secesionista de los gomeros' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Ubicamos el Acre en el mapa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos el primer intento secesionista de los gomeros y la Guerra del Acre (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un mapa de la pérdida del Acre (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí del Acre? ¿Por qué se perdió? ¿Qué nos enseña? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Valora la integridad territorial.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Explica el intento secesionista gomero.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Representa en mapas las pérdidas territoriales del secesionismo gomero.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El secesionismo gomero','El secesionismo gomero','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
    AND trimestre=3 AND titulo='Visión neoliberal. Visión Humanista' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Práctica',c,'Comparamos dos textos sobre el desarrollo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Teoría',c,'Estudiamos la visión neoliberal y la visión humanista sobre el desarrollo y el ser humano (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Producción',c,'Elaboramos un cuadro comparativo sobre dos visiones del desarrollo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Ciencias Sociales','Valoración',c,'Reflexionamos: ¿Qué aprendí de ambas visiones? ¿Qué priorizan? ¿Con cuál me identifico? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SER','Desarrolla el pensamiento crítico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','SABER','Compara la visión neoliberal y la humanista.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos sobre dos visiones del desarrollo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Dos visiones del desarrollo','Dos visiones del desarrollo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

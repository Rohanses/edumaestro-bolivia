DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°'
    AND trimestre=3 AND titulo='La amistad: relaciones interpersonales en la familia, escuela y comunidad' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Primaria','Valores, Espiritualidades y Religiones','Práctica',c,'Contamos qué hace un buen amigo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Primaria','Valores, Espiritualidades y Religiones','Teoría',c,'Conocemos la amistad y las relaciones con la familia, la escuela y la comunidad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Primaria','Valores, Espiritualidades y Religiones','Producción',c,'Elaboramos una tarjeta para un amigo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Primaria','Valores, Espiritualidades y Religiones','Valoración',c,'Reflexionamos: ¿Qué es la amistad? ¿Cómo soy buen amigo? ¿A quién di mi tarjeta? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Primaria','Valores, Espiritualidades y Religiones','SER','Practica la amistad y el respeto.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Primaria','Valores, Espiritualidades y Religiones','SABER','Reconoce el valor de la amistad.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Primaria','Valores, Espiritualidades y Religiones','HACER','Expresa su afecto a los amigos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La amistad','La amistad','cultural',3,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

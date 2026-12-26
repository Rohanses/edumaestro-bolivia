DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='1°'
    AND trimestre=1 AND titulo='La línea (clasificación, tipos de trazado y su relación con el entorno)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Recorremos la unidad educativa y fotografiamos o dibujamos líneas rectas, curvas, quebradas y mixtas en fachadas, tejidos y paisajes del entorno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Clasificamos la línea por su forma, dirección y grosor, y analizamos los tipos de trazado (a mano alzada, con regla, continuo y discontinuo) y la sensación que transmite cada uno (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Elaboramos una composición en hoja tamaño carta que combina los tipos de línea inspirada en un paisaje o un aguayo de nuestra región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la línea? ¿Cómo la descubrí en mi entorno? ¿Qué expresa cada trazado en mi composición? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora las expresiones gráficas de su entorno y respeta el trabajo de sus compañeros.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Clasifica la línea según su forma, dirección y tipo de trazado.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora composiciones gráficas aplicando distintos tipos de línea.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las líneas que nos rodean','Las líneas que nos rodean','creativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='2°'
    AND trimestre=1 AND titulo='Nociones básicas de las normas ISO- International Organizatión for Standarizatión y normas DIN – Deutsche' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Comparamos dos planos o etiquetas, uno con normas y otro sin ellas, y discutimos cuál se entiende mejor y por qué (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Estudiamos las normas ISO y DIN aplicadas al dibujo: formatos de papel (A4, A3), márgenes, rotulado, tipos de línea normalizados y cuadro de rotulación (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Preparamos una lámina normalizada con margen, cuadro de rotulación y muestras de líneas y letras según la norma (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí de las normas ISO y DIN? ¿Cómo las apliqué en mi lámina? ¿Para qué sirven en los oficios de mi comunidad? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Asume orden, precisión y responsabilidad en la presentación de sus trabajos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Explica las normas ISO y DIN de formatos, líneas y rotulado en el dibujo técnico.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora láminas normalizadas con formato, margen y cuadro de rotulación.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Dibujamos con normas que entiende todo el mundo','Dibujamos con normas que entiende todo el mundo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='3°'
    AND trimestre=2 AND titulo='Aplicaciones artísticas: animales, plantas, follaje y paisaje (rural y urbano)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Observamos y bocetamos al natural plantas, animales y follaje del patio o del barrio, y comparamos un paisaje rural y uno urbano de nuestra región (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Analizamos cómo representar formas naturales: estructura básica, encaje, textura del follaje, planos de profundidad y perspectiva en el paisaje (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Pintamos un paisaje rural o urbano de nuestra región con animales y vegetación propios, usando la técnica elegida (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí al dibujar del natural? ¿Cómo logré la profundidad en el paisaje? ¿Qué cuidado merece la naturaleza que retraté? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la flora, la fauna y los paisajes de su región como fuente de expresión artística.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Describe los elementos de composición para representar formas naturales y paisajes.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Representa artísticamente animales, plantas y paisajes de su contexto.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Plantas, animales y paisajes de nuestra tierra','Plantas, animales y paisajes de nuestra tierra','creativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='3°'
    AND trimestre=2 AND titulo='La composición abstracta para las expresiones artísticas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Observamos obras abstractas (Kandinsky, María Luisa Pacheco) y expresamos con manchas y trazos libres una emoción o una música (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Estudiamos la composición abstracta: punto, línea, plano, color, ritmo, equilibrio y contraste como lenguaje sin figura reconocible (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Creamos una composición abstracta propia que transmita una idea o emoción y la explicamos ante el curso (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la composición abstracta? ¿Cómo elegí formas y colores? ¿Qué sintieron mis compañeros al ver mi obra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Respeta la diversidad de interpretaciones de las obras de arte.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Explica los elementos y principios de la composición abstracta.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Crea composiciones abstractas con intención expresiva.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Formas, colores y emociones sin figuras','Formas, colores y emociones sin figuras','creativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=1 AND titulo='Escalas gráficas y sistemas de acotación' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Medimos el aula y un mueble con flexómetro y discutimos cómo dibujarlos en una hoja manteniendo las proporciones (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Estudiamos las escalas gráficas y numéricas (de reducción y ampliación) y los sistemas de acotación: líneas de cota, flechas, cifras y normas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Dibujamos el plano del aula a escala con su acotado completo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre escalas y acotación? ¿Cómo comprobé que mis medidas eran correctas? ¿Dónde se usan estos planos en mi comunidad? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja con precisión, orden y responsabilidad en el dibujo técnico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Explica los tipos de escala y las normas de acotación.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Dibuja planos a escala con acotación normalizada.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Medimos y acotamos como arquitectos','Medimos y acotamos como arquitectos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=1 AND titulo='Diseño de una vivienda (planta, cubierta, corte, elevación, vista en perspectiva) y maquetismo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Visitamos o fotografiamos viviendas del barrio y registramos sus ambientes, techos y materiales según el clima de la región (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Analizamos las vistas de un proyecto arquitectónico: planta, cubierta, corte, elevación y perspectiva, y los criterios de distribución de ambientes (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Diseñamos una vivienda familiar con sus vistas a escala y construimos su maqueta con cartón y materiales reciclados (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí al diseñar una vivienda? ¿Cómo resolví las dificultades de la maqueta? ¿Qué necesidades de mi familia tomé en cuenta? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la vivienda digna y el trabajo colaborativo en el diseño.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Describe las vistas y elementos de un proyecto arquitectónico de vivienda.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña una vivienda en planos y la representa en maqueta.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Diseñamos la casa que soñamos','Diseñamos la casa que soñamos','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=1 AND titulo='Las TIC en la elaboración de diseños arquitectónicos (autocad)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Comparamos un plano a mano y uno hecho en AutoCAD u otro programa libre y conversamos sobre ventajas de cada uno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Conocemos la interfaz y comandos básicos de AutoCAD (línea, rectángulo, círculo, cota, capas) o de un programa gratuito equivalente en computadora o celular (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Dibujamos en el programa la planta de una habitación con sus cotas y la exportamos o imprimimos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí del dibujo asistido por computadora? ¿Qué comandos me costaron y cómo los dominé? ¿Para qué me servirá en el futuro? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Usa la tecnología con responsabilidad y ayuda a sus compañeros.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Identifica los comandos básicos del dibujo asistido por computadora.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora planos sencillos con herramientas digitales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Planos en la computadora','Planos en la computadora','creativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=2 AND titulo='Diseño arquitectónico en base a herramientas tecnológicas del alcance al contexto' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Identificamos un espacio de la comunidad que necesita mejorarse (plaza, tienda, aula) y registramos sus problemas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Analizamos el proceso de diseño arquitectónico: necesidad, programa, boceto, planos y presentación digital, considerando clima y materiales de la región (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Diseñamos con una herramienta digital una propuesta para ese espacio y la presentamos con planos e imágenes (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí del diseño arquitectónico? ¿Cómo usé la tecnología? ¿Cómo ayudaría mi propuesta a la comunidad? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Asume compromiso con las necesidades de su comunidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Explica las etapas del diseño arquitectónico adaptado al contexto.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña propuestas arquitectónicas usando herramientas tecnológicas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Arquitectura para nuestro contexto','Arquitectura para nuestro contexto','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=2 AND titulo='Serigrafía (aplicación de recursos caseros de la región)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Observamos poleras, bolsas y afiches estampados y deducimos cómo se repite la misma imagen muchas veces (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Conocemos la serigrafía: bastidor, malla, emulsión o plantilla, raspador y tintas, y alternativas caseras con materiales de la región (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Estampamos en grupo un diseño propio sobre tela o papel usando un bastidor casero (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la serigrafía? ¿Qué pasos fueron más difíciles? ¿Cómo podría convertirse en un emprendimiento familiar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Trabaja en equipo con cuidado de los materiales y el espacio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Describe el proceso y los materiales de la serigrafía.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Estampa diseños propios mediante serigrafía con recursos caseros.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Serigrafía casera','Serigrafía casera','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=2 AND titulo='Diseño de personajes (comic – anime)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Analizamos personajes de cómic y anime que conocemos y comentamos qué los hace reconocibles (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Estudiamos el diseño de personajes: proporciones, siluetas, expresiones, vestuario y hoja de modelo (vista frontal, perfil y espalda) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Diseñamos un personaje original inspirado en nuestra cultura con su hoja de modelo y expresiones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí al diseñar un personaje? ¿Cómo reflejé nuestra identidad? ¿Qué mejoraría en mi dibujo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la creatividad propia y la de sus compañeros.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Explica los elementos del diseño de personajes en el cómic y el anime.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña personajes originales con hoja de modelo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Creamos nuestros personajes','Creamos nuestros personajes','creativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=2 AND titulo='Producción de historietas de las democracias interculturales para erradicar el racismo y discriminación' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Leemos casos o noticias de racismo y discriminación y dialogamos sobre cómo afectan a las personas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Analizamos la historieta: viñetas, globos, onomatopeyas, guion y secuencia, y la Ley 045 contra el racismo y toda forma de discriminación (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Producimos una historieta en grupos con un mensaje por la democracia intercultural y la exponemos en el periódico mural (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí al crear la historieta? ¿Cómo trabajamos en grupo? ¿Qué puedo hacer yo contra la discriminación? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Rechaza toda forma de racismo y discriminación en su entorno.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Describe la estructura y los elementos de la historieta.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Produce historietas con mensajes de convivencia intercultural.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Historietas contra la discriminación','Historietas contra la discriminación','creativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=3 AND titulo='La arquitectura en Bolivia hasta la actualidad' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Observamos fotos de Tiwanaku, iglesias coloniales, edificios republicanos y construcciones actuales de nuestra ciudad (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Estudiamos la arquitectura boliviana: prehispánica, colonial (barroco mestizo), republicana, moderna y contemporánea (como la arquitectura neoandina) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Elaboramos una línea de tiempo ilustrada o un recorrido fotográfico de la arquitectura de nuestra ciudad o región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la arquitectura boliviana? ¿Cómo la investigué? ¿Por qué debemos cuidar nuestro patrimonio? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora el patrimonio arquitectónico de Bolivia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Describe los periodos y características de la arquitectura boliviana.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora presentaciones gráficas sobre la arquitectura de su región.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La arquitectura de Bolivia en el tiempo','La arquitectura de Bolivia en el tiempo','cultural',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=3 AND titulo='Escultura con aplicación de patinas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Observamos esculturas y objetos con pátina (bronce, madera envejecida) y tocamos texturas de distintos materiales (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Conocemos el modelado o tallado de una escultura y las pátinas: tipos, materiales caseros (betún, pintura, cera) y su aplicación (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Modelamos una escultura pequeña y le aplicamos una pátina que imite metal o madera (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí de la escultura y la pátina? ¿Qué dificultades tuve? ¿Qué efecto logré en mi obra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Cuida los materiales y el espacio de trabajo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Explica las técnicas de escultura y aplicación de pátinas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora esculturas con acabado de pátina.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Esculturas con acabado de pátina','Esculturas con acabado de pátina','creativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°'
    AND trimestre=3 AND titulo='Elaboración de macetas ecológicas para el cuidado de la naturaleza' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica',c,'Recolectamos botellas, llantas, latas y cartones del entorno y conversamos sobre los residuos de nuestra comunidad (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría',c,'Analizamos el reciclaje creativo y las técnicas de diseño, corte, decoración e impermeabilizado de macetas con material reutilizado (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Producción',c,'Elaboramos macetas ecológicas decoradas y plantamos en ellas especies de la región para el aula o el hogar (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración',c,'Reflexionamos: ¿Qué aprendí al reutilizar materiales? ¿Cómo cuidaré mi planta? ¿Qué impacto tiene reciclar en la Madre Tierra? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Asume responsabilidad en el cuidado de la Madre Tierra.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Describe técnicas de reutilización de materiales en objetos artísticos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora macetas ecológicas con materiales reciclados.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Macetas ecológicas','Macetas ecológicas','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Técnicas de observación: uso del telescopio' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos el cielo nocturno desde casa y registramos la Luna, estrellas y planetas visibles a simple vista (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las técnicas de observación astronómica: tipos de telescopio (refractor y reflector), partes, aumento y uso correcto, y los cuidados al observar (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos un telescopio sencillo con tubos y lupas, y elaboramos una bitácora de observación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre el telescopio? ¿Cómo mejoró mi observación? ¿Qué saberes de nuestros abuelos sobre el cielo conozco? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra curiosidad y respeto por los saberes astronómicos de los pueblos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el funcionamiento y las partes del telescopio.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Registra observaciones del cielo en una bitácora.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Miramos el cielo con el telescopio','Miramos el cielo con el telescopio','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Las unidades de medida del universo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos distancias cotidianas (casa-colegio, La Paz-Santa Cruz) con la distancia a la Luna y al Sol (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las unidades astronómicas: unidad astronómica (UA), año luz y pársec, y sus equivalencias en kilómetros (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos problemas de conversión de unidades astronómicas y elaboramos una tabla de distancias del sistema solar (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las unidades del universo? ¿Cómo hice las conversiones? ¿Qué me sorprendió del tamaño del cosmos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el conocimiento científico como herramienta para comprender el cosmos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las unidades de medida astronómicas y sus equivalencias.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Resuelve conversiones entre unidades astronómicas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Cómo se mide el universo?','¿Cómo se mide el universo?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Distancias y escalas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Salimos al patio y ubicamos con pasos y cuerdas las distancias entre planetas usando una escala dada (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las escalas de tamaño y distancia en astronomía y cómo reducirlas para representarlas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos un modelo a escala del sistema solar en el patio o en una cinta de papel (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre distancias y escalas? ¿Cómo calculé las medidas del modelo? ¿Qué descubrí al ver el sistema solar a escala? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja en equipo con responsabilidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el uso de escalas para representar distancias del universo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Construye modelos a escala del sistema solar.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El sistema solar a escala','El sistema solar a escala','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Teorías del origen de la vida' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Preguntamos en la familia qué relatos conocen sobre el origen de la vida y los compartimos en clase (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Analizamos las teorías del origen de la vida: creacionista, generación espontánea (Redi, Pasteur), panspermia y teoría quimiosintética (Oparin y Haldane, experimento de Miller) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro comparativo de las teorías y representamos el experimento de Miller en un esquema (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre el origen de la vida? ¿Cómo comparé las teorías? ¿Qué preguntas me quedan? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta las diversas explicaciones culturales y científicas sobre el origen de la vida.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las principales teorías sobre el origen de la vida.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora cuadros comparativos sobre las teorías del origen de la vida.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Cómo comenzó la vida?','¿Cómo comenzó la vida?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Ramas de la Biología' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Identificamos en una lista de oficios y situaciones (médico, agricultor, veterinario) qué estudian de los seres vivos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las ramas de la Biología: botánica, zoología, anatomía, fisiología, genética, ecología, microbiología, citología y otras (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un organizador gráfico de las ramas de la Biología con ejemplos de nuestra región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las ramas de la Biología? ¿Cuál me interesa más y por qué? ¿Cómo ayudan a mi comunidad? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la Biología como ciencia al servicio de la vida.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe las ramas de la Biología y su campo de estudio.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Organiza en esquemas las ramas de la Biología con ejemplos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La biología en todas partes','La biología en todas partes','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Sistemática y Taxonomía' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Clasificamos en grupos hojas, semillas e insectos recolectados, con criterios que inventamos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la sistemática y la taxonomía: categorías taxonómicas (dominio, reino, filo, clase, orden, familia, género, especie) y aportes de Linneo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos la clasificación taxonómica de un animal y una planta de nuestra región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la taxonomía? ¿Cómo apliqué las categorías? ¿Para qué sirve clasificar la biodiversidad? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta y valora la biodiversidad de su región.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las categorías taxonómicas y la función de la sistemática.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Clasifica seres vivos de su entorno según las categorías taxonómicas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Ordenamos a los seres vivos','Ordenamos a los seres vivos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Dominios y Reinos de la naturaleza' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos moho, levadura, hojas, insectos e imágenes de bacterias y los agrupamos según sus características (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los tres dominios (Bacteria, Archaea, Eukarya) y los reinos de la naturaleza con sus características: tipo de célula, nutrición y organización (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mapa conceptual de dominios y reinos con ejemplos bolivianos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los dominios y reinos? ¿Cómo diferencié unos de otros? ¿Qué ejemplos de mi entorno encontré? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la diversidad de los seres vivos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe las características de los dominios y reinos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Clasifica organismos en dominios y reinos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Dominios y reinos de la vida','Dominios y reinos de la vida','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Sistema de clasificación binomial' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos nombres comunes de un animal en distintas regiones (por ejemplo, el jucumari u oso andino) y vemos la confusión que causan (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la nomenclatura binomial de Linneo: género y especie, reglas de escritura (cursiva, mayúscula inicial) y ejemplos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos fichas de especies bolivianas con su nombre común y científico correctamente escritos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del sistema binomial? ¿Cómo apliqué sus reglas? ¿Por qué es útil un nombre universal? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la biodiversidad boliviana y su conocimiento científico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las reglas del sistema de nomenclatura binomial.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Escribe correctamente nombres científicos de especies de su región.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El nombre científico','El nombre científico','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='Materiales y equipos de laboratorio' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recorremos el laboratorio o revisamos materiales disponibles e intentamos adivinar para qué sirve cada uno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los materiales y equipos de laboratorio según su uso (medición, calentamiento, sostén, mezcla) y las normas de seguridad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un catálogo ilustrado de materiales con su nombre, uso y cuidado (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los materiales del laboratorio? ¿Cómo los identifiqué? ¿Por qué es importante usarlos con seguridad? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple las normas de seguridad y cuida los materiales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Identifica los materiales y equipos de laboratorio y su uso.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Manipula correctamente materiales básicos de laboratorio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Conocemos nuestro laboratorio','Conocemos nuestro laboratorio','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=1 AND titulo='El microscopio simple y compuesto: observación y descripción de organismos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos con lupa hojas, insectos y tela y comentamos qué detalles aparecen (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el microscopio simple y compuesto: partes mecánicas y ópticas, cálculo del aumento, preparación de muestras y enfoque (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Observamos al microscopio muestras (catáfila de cebolla, agua de charco) y dibujamos y describimos los organismos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí al usar el microscopio? ¿Qué dificultades tuve al enfocar? ¿Qué me sorprendió del mundo microscópico? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra cuidado y responsabilidad en el uso del microscopio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe las partes y el funcionamiento del microscopio.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Observa y registra organismos al microscopio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Un mundo invisible','Un mundo invisible','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Características de la célula: forma, tamaño y movimiento' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos imágenes y muestras de células (cebolla, mucosa bucal, sangre) y comparamos sus formas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las características de la célula: formas, tamaños (micrómetros) y tipos de movimiento (cilios, flagelos, pseudópodos) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos modelos de células con materiales reciclables mostrando su forma y estructuras de movimiento (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la forma y el tamaño de las células? ¿Cómo representé su movimiento? ¿Qué relación tiene con mi cuerpo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la célula como base de la vida.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe la forma, el tamaño y el movimiento de las células.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora modelos celulares con materiales del entorno.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Células de muchas formas','Células de muchas formas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Cambios físicos del hombre y de la mujer en la pubertad y adolescencia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Expresamos de forma anónima en un buzón dudas sobre los cambios del cuerpo en la adolescencia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los cambios físicos de la pubertad en mujeres y hombres, su origen hormonal y la diversidad de ritmos de desarrollo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos en grupos un folleto informativo y respetuoso sobre los cambios de la pubertad (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los cambios de mi cuerpo? ¿Cómo me sentí al hablar del tema? ¿Cómo puedo cuidar mi salud? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta su cuerpo y el de los demás sin burlas ni prejuicios.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los cambios físicos de la pubertad y la adolescencia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora materiales informativos sobre salud en la adolescencia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Mi cuerpo cambia','Mi cuerpo cambia','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Ciclo del útero' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Leemos testimonios y dudas frecuentes sobre la menstruación y desmontamos mitos en grupos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el ciclo uterino o menstrual: fases menstrual, proliferativa, ovulatoria y secretora, y el papel de las hormonas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema del ciclo y un calendario de ejemplo con recomendaciones de higiene y salud (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre el ciclo del útero? ¿Qué mito descubrí que era falso? ¿Cómo podemos acompañarnos con respeto? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta la salud menstrual y rechaza burlas y estigmas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las fases del ciclo uterino y su regulación hormonal.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa el ciclo menstrual en esquemas y calendarios.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El ciclo menstrual','El ciclo menstrual','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Identidad de género' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos juguetes, publicidad y frases cotidianas que asignan roles a hombres y mujeres (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los conceptos de sexo, género, roles y estereotipos de género, y el derecho a la igualdad y la no discriminación según la normativa boliviana (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos afiches que promuevan la igualdad de oportunidades y el respeto entre todos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la identidad y los roles de género? ¿Qué estereotipo identifiqué en mi entorno? ¿Cómo practicaré el respeto? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica el respeto y la igualdad de oportunidades entre todas las personas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los conceptos de género, roles y estereotipos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Produce mensajes que promueven la igualdad y la no discriminación.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Igualdad y respeto','Igualdad y respeto','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='El cuerpo como fuente integral de las sensaciones agradables y desagradables' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Identificamos en un juego de tarjetas situaciones que producen sensaciones agradables y desagradables (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el sistema nervioso y los sentidos como fuente de sensaciones, el derecho a la integridad corporal y cómo identificar el tacto inapropiado y pedir ayuda (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos en grupos un decálogo de autocuidado y una lista de personas e instituciones de confianza (DNA, SLIM) (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre las sensaciones de mi cuerpo? ¿Cómo puedo decir «no» y pedir ayuda? ¿A quién acudiría? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta la integridad física y emocional propia y de los demás.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica cómo el cuerpo percibe sensaciones y el derecho a la integridad corporal.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora estrategias de autocuidado y protección.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Escucho a mi cuerpo','Escucho a mi cuerpo','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Amistades saludables y bienestar emocional' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Dialogamos en círculo sobre qué esperamos de un amigo y situaciones de presión de grupo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las relaciones saludables y tóxicas, la asertividad, el manejo de emociones y el bienestar emocional en la adolescencia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos en grupos dramatizaciones cortas que muestren cómo responder asertivamente a la presión de grupo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre las amistades saludables? ¿Cómo manejo mis emociones? ¿Qué cambiaré en mis relaciones? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica el respeto, la empatía y la comunicación asertiva.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Distingue relaciones saludables de relaciones dañinas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Aplica estrategias asertivas en situaciones de convivencia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Amistades que nos hacen bien','Amistades que nos hacen bien','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='División de la Química' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos productos de casa (detergente, alimentos, medicamentos) y preguntamos qué parte de la química estudia cada uno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la división de la Química: general, inorgánica, orgánica, analítica, bioquímica, fisicoquímica y otras ramas aplicadas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un organizador gráfico de las divisiones de la Química con ejemplos de la vida diaria (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la división de la Química? ¿Qué ejemplo de mi casa me ayudó a entender? ¿Qué rama me interesa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la química como ciencia presente en la vida cotidiana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe las ramas de la Química y su objeto de estudio.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Relaciona las ramas de la Química con productos de su entorno.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las ramas de la química','Las ramas de la química','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Estados de agregación de la materia en la naturaleza' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Buscamos en casa y en la naturaleza ejemplos de sólidos, líquidos y gases, como el hielo del nevado o el vapor de la olla (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los estados de agregación de la materia: sólido, líquido, gaseoso y plasma, según la teoría cinético-molecular (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos modelos que representen la disposición de las partículas en cada estado (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los estados de la materia? ¿Cómo lo comprobé con ejemplos? ¿Dónde los veo en la naturaleza? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra curiosidad científica por los fenómenos de su entorno.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los estados de agregación según la teoría cinético-molecular.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa con modelos la organización de las partículas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Sólido, líquido y gaseoso a nuestro alrededor','Sólido, líquido y gaseoso a nuestro alrededor','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Cambios de estado de la materia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Calentamos hielo hasta evaporarlo y observamos la condensación en una tapa fría, registrando lo que sucede (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los cambios de estado: fusión, solidificación, vaporización, condensación, sublimación y sublimación inversa, y su relación con la temperatura (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema del ciclo de cambios de estado con ejemplos de la vida diaria y del ciclo del agua (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los cambios de estado? ¿Qué observé en la experiencia? ¿Cómo se relaciona con el clima de mi región? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple las normas de seguridad al experimentar.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los cambios de estado de la materia y su relación con el calor.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa los cambios de estado en esquemas con ejemplos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La materia cambia de estado','La materia cambia de estado','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Propiedades de la materia: generales y particulares' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Medimos masa y volumen de piedras, agua y madera y comparamos qué tienen en común y en qué se diferencian (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las propiedades generales (masa, volumen, peso, impenetrabilidad, inercia) y particulares o específicas (densidad, dureza, maleabilidad, punto de ebullición) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una tabla de propiedades de materiales de casa y calculamos la densidad de algunos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las propiedades de la materia? ¿Cómo las medí? ¿Para qué sirve conocerlas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja con orden y responsabilidad en el laboratorio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Distingue propiedades generales y particulares de la materia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Mide y registra propiedades de materiales de su entorno.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Cómo es la materia?','¿Cómo es la materia?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Fenómenos de la materia: físicos, químicos y alotrópicos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Realizamos experiencias sencillas: romper papel, quemarlo, disolver azúcar, oxidar un clavo, y las clasificamos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los fenómenos físicos, químicos y alotrópicos de la materia, con ejemplos como las formas del carbono (grafito y diamante) y del oxígeno (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro comparativo de fenómenos con ejemplos observados y del entorno (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los fenómenos de la materia? ¿Cómo diferencié un cambio físico de uno químico? ¿Qué ejemplos veo en mi casa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra curiosidad y rigor al observar fenómenos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Diferencia fenómenos físicos, químicos y alotrópicos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Clasifica fenómenos de su entorno según su tipo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cambios físicos y químicos','Cambios físicos y químicos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Sustancias puras y mezclas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos agua, sal, ensalada, aire, refresco y tierra y decidimos cuáles son sustancias puras y cuáles mezclas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las sustancias puras (elementos y compuestos) y las mezclas (homogéneas y heterogéneas), con ejemplos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mapa conceptual de la clasificación de la materia con ejemplos de la cocina (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de sustancias puras y mezclas? ¿Cómo las diferencié? ¿Dónde encuentro mezclas en mi vida diaria? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el conocimiento científico en la vida cotidiana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Clasifica la materia en sustancias puras y mezclas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Organiza ejemplos de su entorno según la clasificación de la materia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Sustancias puras y mezclas','Sustancias puras y mezclas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=2 AND titulo='Experiencia práctica de laboratorio: Experimentando los cambios de estado con sustancias de la vida cotidiana' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Planificamos en grupos una experiencia con hielo, agua, vela o naftalina para provocar cambios de estado (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Repasamos los cambios de estado y aprendemos a registrar temperatura y tiempo en una tabla y a elaborar una gráfica (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Realizamos la experiencia de laboratorio, graficamos los resultados y presentamos un informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí en la práctica de laboratorio? ¿Cómo registré los datos? ¿Qué haría distinto la próxima vez? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple normas de seguridad y trabaja en equipo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los cambios de estado observados en la experiencia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora informes de laboratorio con datos y gráficas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Experimentamos con los cambios de estado','Experimentamos con los cambios de estado','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='La Física como Ciencia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos fenómenos simples (caída de un objeto, sombra, sonido) y nos preguntamos por qué ocurren (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la Física como ciencia: objeto de estudio, método científico, relación con otras ciencias y aportes de físicos destacados (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mural con fenómenos físicos de la vida diaria y la pregunta científica que generan (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la Física como ciencia? ¿Cómo apliqué el método científico? ¿Dónde está la Física en mi vida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra curiosidad científica por los fenómenos naturales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el objeto de estudio y el método de la Física.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Formula preguntas científicas sobre fenómenos de su entorno.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La Física, ciencia de la naturaleza','La Física, ciencia de la naturaleza','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='División de la Física' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Clasificamos imágenes de fenómenos (rayo, arcoíris, motor, eco, imán) según lo que tienen en común (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la división de la Física: clásica (mecánica, termodinámica, óptica, acústica, electromagnetismo) y moderna (relatividad, cuántica, nuclear) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un organizador gráfico de las ramas de la Física con ejemplos del entorno (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las ramas de la Física? ¿Cómo clasifiqué los fenómenos? ¿Qué rama me gustaría estudiar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora los aportes de la Física al desarrollo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe las ramas de la Física clásica y moderna.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Clasifica fenómenos de su entorno según las ramas de la Física.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las ramas de la Física','Las ramas de la Física','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='Fenómenos físicos de la Madre Tierra y el' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Registramos fenómenos del lugar donde vivimos: viento, granizo, heladas, rayos, sismos o crecidas de ríos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos fenómenos físicos naturales (meteorológicos, sísmicos, ópticos y eléctricos) y su explicación desde la Física (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una infografía de los fenómenos físicos de nuestra región con recomendaciones de prevención (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los fenómenos físicos de la Madre Tierra? ¿Cómo los expliqué? ¿Cómo nos protegemos de ellos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume actitudes de prevención y cuidado ante fenómenos naturales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica fenómenos físicos naturales de su región.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora infografías sobre fenómenos físicos y su prevención.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Fenómenos físicos de la Madre Tierra','Fenómenos físicos de la Madre Tierra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='Matemática aplicada a la Ciencias Naturales: significativas, redondeo de valores y prefijos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Medimos objetos con distintos instrumentos y comparamos cuántos decimales tiene sentido escribir (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las cifras significativas, las reglas de redondeo y los prefijos del Sistema Internacional (kilo, mili, micro, mega) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos ejercicios de medición expresando resultados con cifras significativas y prefijos adecuados (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de cifras significativas y prefijos? ¿Cómo apliqué el redondeo? ¿Para qué sirve en las ciencias? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja con precisión y honestidad en el registro de datos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las cifras significativas, el redondeo y los prefijos del SI.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Expresa mediciones con cifras significativas y prefijos correctos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Matemática para las ciencias','Matemática para las ciencias','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='Experiencia práctica de laboratorio: El medición en las actividades de nuestro diario' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Medimos en casa y en el colegio tiempos, distancias, masas y volúmenes de actividades cotidianas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Repasamos instrumentos de medición, errores de medición y unidades del Sistema Internacional (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Realizamos la práctica de laboratorio de medición, registramos los datos en tablas y presentamos un informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí al medir? ¿Qué errores cometí y cómo los corregí? ¿Para qué me sirve medir en mi vida diaria? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Actúa con precisión y responsabilidad en la experimentación.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los instrumentos y errores de medición.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Realiza mediciones y las registra en informes de laboratorio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Medimos lo que hacemos cada día','Medimos lo que hacemos cada día','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='La corteza terrestre: Litósfera' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recolectamos rocas y muestras de suelo del entorno y las describimos por color, textura y dureza (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la corteza terrestre o litósfera: capas de la Tierra, corteza continental y oceánica, placas tectónicas y tipos de rocas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una maqueta de las capas de la Tierra y una colección rotulada de rocas de la región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la litósfera? ¿Cómo clasifiqué las rocas? ¿Qué relación tiene con los sismos y montañas de Bolivia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la riqueza geológica de su territorio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe la estructura de la corteza terrestre y sus componentes.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora maquetas y colecciones sobre la litósfera.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La litósfera bajo nuestros pies','La litósfera bajo nuestros pies','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='División de los suelos en la Madre Tierra' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Tomamos muestras de suelo de tres lugares y comparamos color, textura y retención de agua en botellas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los horizontes del suelo, su formación, tipos (arenoso, arcilloso, limoso, humífero) y los suelos de las regiones de Bolivia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un perfil de suelo en una botella transparente y una ficha de sus características (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los suelos? ¿Cómo los comparé? ¿Por qué el suelo es vida para la agricultura de mi región? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el suelo como recurso vital.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los horizontes y tipos de suelo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Analiza y representa muestras de suelo de su entorno.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los suelos de la Madre Tierra','Los suelos de la Madre Tierra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='Afectación de los suelos: desertificación, erosión, compactación y degradación de vegetal' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos fotos o recorremos zonas con erosión, chaqueo o suelos compactados y registramos lo que vemos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la desertificación, la erosión, la compactación y la degradación de la vegetación: causas humanas y naturales y consecuencias en Bolivia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un plan de acción o campaña para proteger los suelos (reforestación, terrazas, abonos naturales) (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la afectación de los suelos? ¿Qué causas identifiqué en mi región? ¿Qué puedo hacer para protegerlos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume compromiso con la protección de los suelos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica causas y consecuencias de la degradación de los suelos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Propone acciones para la conservación de los suelos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Suelos en peligro','Suelos en peligro','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='Sistemas de vida en la Madre Tierra' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Identificamos en el entorno cómo se relacionan personas, plantas, animales, agua y suelo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los sistemas de vida según la Ley 300 de la Madre Tierra: componentes, funciones ambientales y equilibrio entre la sociedad y la naturaleza (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema del sistema de vida de nuestra comunidad con sus relaciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los sistemas de vida? ¿Cómo participo en el de mi comunidad? ¿Qué debemos cuidar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica el vivir bien en armonía con la Madre Tierra.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los sistemas de vida y sus componentes según la Ley 300.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa el sistema de vida de su comunidad.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los sistemas de vida','Los sistemas de vida','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='El ambiente y su interdependencia entre de vida' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos un rincón natural (jardín, huerto, río) y registramos qué seres viven ahí y cómo dependen unos de otros (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la interdependencia en el ambiente: factores bióticos y abióticos, relaciones entre especies y cadenas alimenticias (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una red alimenticia de un ecosistema de nuestra región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la interdependencia? ¿Qué pasaría si desaparece una especie? ¿Cómo cuido el equilibrio? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la interdependencia entre los seres vivos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las relaciones de interdependencia en el ambiente.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora redes alimenticias de ecosistemas de su región.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Todo está conectado','Todo está conectado','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='Salud comunitaria en la Madre Tierra' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos y registramos cómo se maneja el agua, la basura y las aguas servidas en nuestro barrio (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el saneamiento básico (agua potable, alcantarillado, disposición de excretas, residuos, drenaje pluvial), los hábitos de higiene y la huella de carbono (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una campaña comunitaria de higiene y manejo de residuos con afiches y mensajes (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre salud comunitaria? ¿Qué problema de mi barrio identifiqué? ¿Cómo puedo contribuir a resolverlo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume hábitos de higiene y responsabilidad con su comunidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los componentes del saneamiento básico y su relación con la salud.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Promueve acciones de higiene y saneamiento en su comunidad.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Salud comunitaria y saneamiento','Salud comunitaria y saneamiento','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
    AND trimestre=3 AND titulo='Experiencia práctica productiva: construcción prototipo casero de tratamiento de aguas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos agua turbia de un charco o río y conversamos sobre si se puede consumir (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los procesos de tratamiento de agua: sedimentación, filtración (arena, grava, carbón) y desinfección (hervido, cloro, SODIS) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos en grupos un prototipo casero de filtro de agua, lo probamos y comparamos resultados (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del tratamiento del agua? ¿Funcionó nuestro prototipo? ¿Cómo cuidamos el agua en casa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el agua como derecho y recurso vital.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los procesos de tratamiento del agua.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Construye prototipos caseros de tratamiento de agua.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Tratamos el agua con un filtro casero','Tratamos el agua con un filtro casero','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=1 AND titulo='Factores biológicos que hacen a la diversidad en la apariencia corporal' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos fotos de personas de distintas regiones y edades y comentamos la diversidad de apariencias (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los factores biológicos de la apariencia corporal: herencia genética, hormonas, nutrición y ambiente (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mural sobre la diversidad corporal con mensajes contra la burla y la discriminación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la diversidad corporal? ¿Cómo influyen los genes y el ambiente? ¿Cómo trato a los demás? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta la diversidad corporal y rechaza la burla.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los factores biológicos que influyen en la apariencia corporal.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Produce mensajes que promueven el respeto a la diversidad corporal.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cuerpos diversos','Cuerpos diversos','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=1 AND titulo='Órganos sexuales, sistema cromosómico, hormonal y gonadal' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Revisamos láminas del cuerpo humano e identificamos órganos que conocemos y dudas que tenemos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los órganos sexuales femeninos y masculinos, el sistema cromosómico (XX, XY), el sistema hormonal y las gónadas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos esquemas rotulados y un cuadro de hormonas sexuales y sus funciones (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los órganos sexuales y las hormonas? ¿Cómo me sentí al tratar el tema? ¿Por qué es importante conocer mi cuerpo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra respeto y madurez al tratar temas de sexualidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los órganos sexuales, el sistema cromosómico y hormonal.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora esquemas del sistema reproductor y hormonal.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Órganos, cromosomas y hormonas','Órganos, cromosomas y hormonas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=1 AND titulo='La sexualidad en los adolescentes: actividad sexual precoz' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos casos y estadísticas de inicio sexual temprano en adolescentes de Bolivia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la sexualidad integral, los riesgos de la actividad sexual precoz (embarazo, ITS, efectos emocionales) y el proyecto de vida (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos en grupos un mensaje o video corto sobre decisiones responsables y proyecto de vida (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la actividad sexual precoz? ¿Qué factores influyen en las decisiones? ¿Cómo cuido mi proyecto de vida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume decisiones responsables sobre su sexualidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los riesgos de la actividad sexual precoz.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora mensajes de prevención y proyecto de vida.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Decidir a tiempo','Decidir a tiempo','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=1 AND titulo='Factores de riesgo (sociales, psicológicos, legales, económicos, físicos) que inciden en el embarazo no' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos datos del embarazo adolescente en Bolivia y en nuestro departamento (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los factores de riesgo sociales, psicológicos, legales, económicos y físicos del embarazo no planificado y las redes de apoyo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un árbol de problemas y una campaña de prevención para la unidad educativa (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre el embarazo no planificado? ¿Qué factores identifiqué? ¿Qué decisiones tomaré para mi proyecto de vida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume responsabilidad sobre su salud y proyecto de vida.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los factores de riesgo del embarazo no planificado.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Diseña acciones de prevención en su comunidad educativa.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Prevenir el embarazo adolescente','Prevenir el embarazo adolescente','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=1 AND titulo='Desórdenes de la conducta alimentaria: anorexia y bulimia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos imágenes de publicidad y redes sociales sobre el «cuerpo ideal» y su efecto en los adolescentes (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la anorexia y la bulimia: causas, señales de alerta, consecuencias para la salud y dónde pedir ayuda (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un menú saludable con alimentos de la región y mensajes de autoestima (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los trastornos alimentarios? ¿Cómo influye la publicidad en mí? ¿Cómo cuido mi alimentación y mi autoestima? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora su cuerpo y practica una alimentación saludable.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las causas y consecuencias de la anorexia y la bulimia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora propuestas de alimentación saludable.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Alimentarnos sin miedo','Alimentarnos sin miedo','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=1 AND titulo='Experiencia práctica productiva: estudio del sentido de la vista como medio de relación del hombre con el' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Hacemos pruebas de visión (punto ciego, ilusiones ópticas) y observamos el cielo nocturno comentando cómo lo vemos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el sentido de la vista (estructura del ojo y visión) y las células epiteliales de la mucosa bucal (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Observamos al microscopio células de la mucosa bucal teñidas y dibujamos el ojo y las células con sus partes (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la vista y las células epiteliales? ¿Cómo realicé la observación? ¿Cómo cuido mis ojos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica hábitos de cuidado de la vista y respeta las normas de laboratorio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la estructura del ojo y las características de las células epiteliales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Observa y registra células epiteliales al microscopio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La vista y las células de la boca','La vista y las células de la boca','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Mezclas homogéneas y heterogéneas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Preparamos en grupos refresco, ensalada, agua con aceite y agua con sal y las comparamos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las mezclas homogéneas (soluciones) y heterogéneas (suspensiones, coloides) y sus componentes (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro de mezclas de la cocina clasificadas con fotos o dibujos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de mezclas homogéneas y heterogéneas? ¿Cómo las diferencié? ¿Dónde las encuentro a diario? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra curiosidad científica en situaciones cotidianas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Diferencia mezclas homogéneas y heterogéneas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Clasifica mezclas de su entorno.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Mezclas que se ven y que no se ven','Mezclas que se ven y que no se ven','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Separación de mezclas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Mezclamos arena, sal, limaduras de hierro y agua y buscamos formas de separarlas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los procedimientos mecánicos (tamizado, decantación, filtración, imantación) y físicos (evaporación, destilación, cristalización) de separación (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Diseñamos un esquema de separación de una mezcla compleja y lo explicamos al curso (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre separación de mezclas? ¿Qué método fue más eficaz? ¿Dónde se usan en mi comunidad (minería, cocina)? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja en equipo con orden y responsabilidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los métodos mecánicos y físicos de separación de mezclas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Aplica métodos de separación de mezclas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Separamos lo que está mezclado','Separamos lo que está mezclado','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Combinación de sustancias químicas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos reacciones sencillas: bicarbonato con vinagre, oxidación de una manzana, combustión de una vela (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la combinación de sustancias: reactivos, productos, evidencias de una reacción química y la ley de conservación de la masa (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Registramos en una tabla las combinaciones observadas con sus evidencias y una ecuación en palabras (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la combinación de sustancias? ¿Qué evidencias observé? ¿Qué reacciones ocurren en mi casa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple normas de seguridad en la experimentación.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la combinación de sustancias y sus evidencias.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Registra combinaciones químicas sencillas en tablas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cuando las sustancias se combinan','Cuando las sustancias se combinan','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Experiencia práctica de laboratorio: Separación de mezclas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Planificamos en grupos qué mezcla separaremos y con qué materiales caseros o de laboratorio (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Repasamos los métodos de separación y aprendemos a redactar un informe: objetivo, materiales, procedimiento, resultados y conclusiones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Realizamos la práctica de separación de mezclas y presentamos el informe de laboratorio (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí en la práctica? ¿Qué dificultades tuvimos? ¿Cómo mejoraríamos el procedimiento? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple normas de seguridad y trabaja en equipo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los métodos de separación aplicados en la práctica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora informes de laboratorio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Laboratorio de separación de mezclas','Laboratorio de separación de mezclas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Clasificación de los elementos químicos (estructura del átomo)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos objetos de cobre, hierro, aluminio y carbón y conversamos de qué están hechos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la estructura del átomo (protones, neutrones, electrones), número atómico y másico, y la clasificación de los elementos en metales, no metales y gases nobles (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos modelos atómicos con materiales reciclables y una ficha de elementos presentes en Bolivia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la estructura del átomo? ¿Cómo clasifiqué los elementos? ¿Qué elementos produce Bolivia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora los recursos minerales de Bolivia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la estructura del átomo y la clasificación de los elementos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa modelos atómicos de elementos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El átomo y los elementos','El átomo y los elementos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Símbolo y número de oxidación o valencia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Jugamos a reconocer símbolos de elementos en tarjetas y productos (Fe, Na, Cl, Ca) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los símbolos químicos y el número de oxidación o valencia de los elementos más comunes (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una tabla de valencias y juegos de memoria para practicarla (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de símbolos y valencias? ¿Qué estrategia usé para memorizarlos? ¿Para qué me sirven? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Persevera en el estudio de los conceptos químicos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Identifica símbolos y números de oxidación de los elementos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Utiliza la tabla de valencias en ejercicios.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Símbolos y valencias','Símbolos y valencias','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Notación y nomenclatura química' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Leemos etiquetas de productos (sal, cal, antiácido) y buscamos sus fórmulas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la notación y la nomenclatura química: fórmulas, subíndices y los sistemas de nomenclatura tradicional, Stock y sistemática (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos ejercicios de formulación y nombramos compuestos de uso cotidiano (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de notación y nomenclatura? ¿Qué sistema me resultó más fácil? ¿Dónde veo fórmulas en mi vida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Persevera y trabaja con orden en la formulación química.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las reglas de notación y nomenclatura química.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Formula y nombra compuestos químicos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El idioma de la química','El idioma de la química','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Aplicación de números de oxidación de la tabla periódica en compuestos binarios' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Usamos tarjetas con iones y valencias para armar fórmulas como piezas de rompecabezas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos cómo aplicar los números de oxidación de la tabla periódica para formar compuestos binarios: óxidos, hidruros y sales binarias (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos una ficha de ejercicios de formulación de compuestos binarios y la corregimos en pares (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí al formar compuestos binarios? ¿Qué errores cometí y cómo los corregí? ¿Qué compuestos conozco de casa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja con perseverancia y ayuda a sus compañeros.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la formación de compuestos binarios con números de oxidación.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Formula compuestos binarios correctamente.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Formamos compuestos binarios','Formamos compuestos binarios','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Uso y aplicaciones de los óxidos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos un clavo oxidado, cal y cenizas y conversamos sobre su origen (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los óxidos básicos y ácidos: formación, nomenclatura y usos en la industria, la construcción, la minería y la agricultura (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un catálogo de óxidos de uso cotidiano con su fórmula, nombre y aplicación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los óxidos? ¿Cómo los relacioné con mi entorno? ¿Qué cuidados requieren? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el uso responsable de los productos químicos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la formación, nomenclatura y usos de los óxidos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora catálogos de óxidos de uso cotidiano.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los óxidos en la vida diaria','Los óxidos en la vida diaria','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Matemática aplicada a la Física: Notación científica y uso de la calculadora' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos la distancia a la Luna y el tamaño de una bacteria y discutimos cómo escribir esas cifras (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la notación científica, sus operaciones y el uso de la calculadora científica (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos problemas de física y astronomía con notación científica y calculadora (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la notación científica? ¿Cómo usé la calculadora? ¿Dónde se usan estos números? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja con precisión y perseverancia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la notación científica y sus operaciones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Resuelve problemas con notación científica y calculadora.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Números muy grandes y muy pequeños','Números muy grandes y muy pequeños','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Magnitudes y unidades fundamentales y derivadas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Medimos longitud, masa y tiempo en el aula y anotamos las unidades usadas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las magnitudes fundamentales y derivadas del Sistema Internacional y sus unidades (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una tabla de magnitudes con unidades, símbolos e instrumentos de medida (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de magnitudes y unidades? ¿Cómo distinguí las fundamentales de las derivadas? ¿Para qué sirven? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja con precisión en la medición.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Distingue magnitudes fundamentales y derivadas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Mide magnitudes y expresa resultados con sus unidades.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Magnitudes y unidades','Magnitudes y unidades','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Equivalencias y conversión de unidades' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos medidas tradicionales (arroba, quintal, vara) con las del Sistema Internacional usadas en el mercado (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las equivalencias y la conversión de unidades por factores de conversión (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos problemas de conversión con situaciones reales del mercado y la casa (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la conversión de unidades? ¿Qué método usé? ¿Dónde lo aplico en mi vida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora las medidas tradicionales y la precisión.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las equivalencias entre unidades.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Convierte unidades mediante factores de conversión.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Convertimos unidades','Convertimos unidades','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Análisis dimensional' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos fórmulas sencillas (velocidad, área) y verificamos si sus unidades tienen sentido (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el análisis dimensional: dimensiones de las magnitudes fundamentales y homogeneidad de las ecuaciones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos ejercicios de análisis dimensional para comprobar fórmulas físicas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del análisis dimensional? ¿Cómo comprobé las fórmulas? ¿Para qué sirve en las ciencias? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja con rigor y perseverancia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el análisis dimensional y la homogeneidad de las ecuaciones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Verifica fórmulas físicas mediante análisis dimensional.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las dimensiones de las fórmulas','Las dimensiones de las fórmulas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Experiencia práctica de laboratorio: El proceso de medición y el cambio de unidades en las actividades de' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Registramos medidas de actividades del día (tiempo de viaje, agua consumida, peso de compras) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Repasamos instrumentos de medición y la conversión de unidades, y aprendemos a organizar datos en tablas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Realizamos la práctica de medición y cambio de unidades y presentamos un informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí en la práctica? ¿Qué conversiones hice? ¿Cómo me sirve medir bien en mi vida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Actúa con honestidad en el registro de datos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el proceso de medición y conversión de unidades.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora informes con mediciones y conversiones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Medimos y convertimos en la vida diaria','Medimos y convertimos en la vida diaria','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Calor y temperatura' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Tocamos agua fría, tibia y caliente y comparamos sensaciones y mediciones con termómetro (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la diferencia entre calor y temperatura, la energía térmica y las formas de transmisión del calor (conducción, convección, radiación) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Diseñamos un esquema con ejemplos de transmisión del calor en casa y en la naturaleza (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre calor y temperatura? ¿Cómo los diferencié? ¿Dónde observo la transmisión del calor? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra curiosidad por los fenómenos térmicos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Diferencia calor y temperatura y explica su transmisión.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa las formas de transmisión del calor.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Calor y temperatura no son lo mismo','Calor y temperatura no son lo mismo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Tipos de termómetros' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos termómetros de casa (clínico, digital, ambiental) y comparamos cómo funcionan (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los tipos de termómetros (de mercurio, alcohol, digital, infrarrojo, bimetálico) y su principio de funcionamiento (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos un termómetro casero con botella, agua coloreada y sorbete y lo calibramos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los termómetros? ¿Funcionó nuestro termómetro casero? ¿Para qué sirve cada tipo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Usa con cuidado los instrumentos de medición.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los tipos de termómetros y su funcionamiento.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Construye un termómetro casero.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los termómetros','Los termómetros','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Escalas termométricas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos temperaturas de ciudades de Bolivia y del mundo expresadas en distintas escalas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las escalas termométricas Celsius, Fahrenheit y Kelvin y sus fórmulas de conversión (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos ejercicios de conversión entre escalas con temperaturas reales (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las escalas termométricas? ¿Cómo hice las conversiones? ¿Dónde se usa cada escala? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja con precisión.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las escalas termométricas y su relación.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Convierte temperaturas entre escalas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Celsius, Fahrenheit y Kelvin','Celsius, Fahrenheit y Kelvin','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Problemas de aplicación' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Planteamos preguntas sobre situaciones de calor y temperatura en la cocina y el clima (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos estrategias para resolver problemas de calor y temperatura: datos, fórmulas, unidades y verificación (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Resolvemos y redactamos problemas de aplicación con situaciones de nuestro contexto (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí al resolver problemas? ¿Qué estrategia me funcionó? ¿Cómo explicaría la solución a un compañero? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Persevera en la resolución de problemas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los procedimientos para resolver problemas térmicos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Resuelve problemas de aplicación sobre calor y temperatura.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Resolvemos problemas de calor','Resolvemos problemas de calor','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Efectos del calor en la salud' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Registramos cómo nos afecta el calor o el frío intenso de nuestra región (insolación, deshidratación) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los efectos del calor en la salud: golpe de calor, insolación, deshidratación, quemaduras, y medidas de prevención (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una campaña de prevención ante el calor y la radiación solar (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los efectos del calor en la salud? ¿Cómo me protejo? ¿Qué recomendaría a mi familia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume hábitos de cuidado de la salud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los efectos del calor en la salud y su prevención.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Promueve medidas de prevención ante el calor.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El calor y nuestra salud','El calor y nuestra salud','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=2 AND titulo='Experiencia práctica productiva: identificación de fuentes alternativas de energía en la comunidad' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Identificamos en la comunidad fuentes de energía usadas (leña, gas, electricidad, paneles solares) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las fuentes alternativas de energía: solar, eólica, hidráulica, biomasa y geotérmica, y su potencial en Bolivia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mapa de fuentes de energía de la comunidad y una propuesta de uso de energía alternativa (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las energías alternativas? ¿Cuál es viable en mi comunidad? ¿Cómo ahorro energía en casa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el uso de energías limpias.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las fuentes alternativas de energía y su potencial.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Propone el uso de energías alternativas en su comunidad.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Energías alternativas en mi comunidad','Energías alternativas en mi comunidad','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='El sol: Estructura, composición, rotación solar, relación Tierra-sol' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos con protección la sombra de un palo a lo largo del día y registramos cómo cambia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la estructura, composición y rotación del Sol y la relación Tierra-Sol (distancia, radiación, estaciones) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una maqueta de la estructura del Sol y un registro del movimiento aparente de las sombras (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del Sol? ¿Qué observé en las sombras? ¿Qué importancia tiene el Sol en nuestras culturas (Inti)? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora al Sol como fuente de vida y los saberes ancestrales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la estructura del Sol y su relación con la Tierra.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa la estructura del Sol en modelos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El Sol, nuestra estrella','El Sol, nuestra estrella','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='La Luna: fases' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos la Luna durante varias noches y dibujamos su forma en un calendario (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el movimiento de la Luna y sus fases (nueva, creciente, llena, menguante) y su influencia en saberes agrícolas andinos y amazónicos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Representamos las fases con una pelota y una linterna y elaboramos un calendario lunar (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las fases de la Luna? ¿Coincidieron mis observaciones? ¿Qué saberes de la comunidad conocí? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora los saberes ancestrales sobre la Luna.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las fases de la Luna y su origen.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora calendarios lunares a partir de observaciones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las fases de la Luna','Las fases de la Luna','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='Eclipses' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Simulamos un eclipse con una linterna, una pelota y una canica en un aula oscura (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los eclipses solares y lunares: tipos (total, parcial, anular), cómo se producen y cómo observarlos con seguridad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema o maqueta que explique cada tipo de eclipse (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los eclipses? ¿Qué mostró la simulación? ¿Qué creencias sobre los eclipses conozco? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta las creencias y valora la explicación científica.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica cómo se producen los eclipses.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa los eclipses en modelos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Eclipses de Sol y de Luna','Eclipses de Sol y de Luna','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='Impacto de los Fenómenos: Mareas, estaciones, eclipses, auroras, lluvias de meteoros, halo lunar y solar en' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Conversamos sobre mareas, estaciones, halos y lluvias de estrellas que hemos visto o escuchado (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el impacto de los fenómenos astronómicos (mareas, estaciones, eclipses, auroras, meteoros, halos) en los sistemas de vida (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una infografía de los fenómenos y su influencia en la agricultura y la vida en nuestra región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de estos fenómenos? ¿Cómo influyen en la vida? ¿Qué observé yo en el cielo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra curiosidad y respeto por la naturaleza.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el impacto de los fenómenos astronómicos en los sistemas de vida.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora infografías sobre fenómenos astronómicos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los fenómenos del cielo y la vida','Los fenómenos del cielo y la vida','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='La energía en los procesos biológicos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Medimos nuestro pulso antes y después de correr y conversamos de dónde sale la energía (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la energía en los procesos biológicos: fotosíntesis, respiración celular y el ATP (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema comparativo entre fotosíntesis y respiración celular (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la energía en los seres vivos? ¿Cómo relacioné la fotosíntesis con la respiración? ¿Qué alimentos me dan energía? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la alimentación saludable y la vida vegetal.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la fotosíntesis y la respiración celular como procesos energéticos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa los procesos energéticos de los seres vivos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La energía que mueve la vida','La energía que mueve la vida','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='El ciclo de la energía en los sistemas naturales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos un huerto o jardín e identificamos productores, consumidores y descomponedores (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el flujo de energía en los ecosistemas: niveles tróficos, pirámide de energía y la regla del 10 % (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una pirámide de energía de un ecosistema de Bolivia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del ciclo de la energía? ¿Por qué se pierde energía en cada nivel? ¿Cómo cuido los ecosistemas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el equilibrio de los ecosistemas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el flujo de energía en los sistemas naturales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora pirámides de energía de ecosistemas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El ciclo de la energía en la naturaleza','El ciclo de la energía en la naturaleza','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='Uso racional y eficiente de la energía en el contexto' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Revisamos las facturas de luz de casa y contamos los focos y aparatos que usamos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el uso racional y eficiente de la energía: consumo de aparatos, focos LED, hábitos de ahorro y su impacto ambiental (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un plan de ahorro energético familiar o escolar y medimos su efecto (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del uso eficiente de la energía? ¿Qué hábitos cambié? ¿Cuánto podemos ahorrar en casa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume hábitos de ahorro de energía.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el uso racional y eficiente de la energía.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Aplica un plan de ahorro energético.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Ahorramos energía en casa y en el colegio','Ahorramos energía en casa y en el colegio','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='Hábitat y nicho ecológico' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos animales del entorno (aves, insectos, peces) y registramos dónde viven y qué comen (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el hábitat y el nicho ecológico, sus diferencias y ejemplos de especies de Bolivia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos fichas de especies bolivianas con su hábitat y nicho ecológico (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del hábitat y el nicho? ¿Cómo los diferencié? ¿Qué pasa cuando destruimos un hábitat? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la protección de los hábitats.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Diferencia hábitat y nicho ecológico.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora fichas de especies con su hábitat y nicho.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Dónde vive y qué hace cada especie','Dónde vive y qué hace cada especie','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
    AND trimestre=3 AND titulo='Experiencia práctica productiva: elaboración de infografías de ecosistemas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos videos o fotos de ecosistemas de Bolivia (altiplano, valles, yungas, Chaco, Amazonía) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los componentes de un ecosistema y las características de una buena infografía (título, datos, imágenes, fuentes) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos en grupos infografías de ecosistemas bolivianos y las exponemos en una feria (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los ecosistemas? ¿Cómo organicé la información? ¿Qué ecosistema necesita más cuidado? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora los ecosistemas de Bolivia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los componentes de los ecosistemas de Bolivia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora infografías de ecosistemas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Infografías de ecosistemas','Infografías de ecosistemas','creativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
    AND trimestre=2 AND titulo='La digestión en animales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos qué comen y cómo comen distintos animales de la comunidad (vaca, gallina, perro, llama) y anotamos diferencias (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la digestión en animales: digestión intracelular y extracelular, aparatos digestivos de invertebrados y vertebrados, y el estómago de los rumiantes como la vaca y la llama (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro comparativo ilustrado de aparatos digestivos de animales de nuestra región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la digestión en animales? ¿Cómo comparé los aparatos digestivos? ¿Qué relación tiene con la crianza de animales en mi comunidad? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la diversidad animal y su cuidado.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los tipos de digestión y aparatos digestivos en animales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Compara aparatos digestivos de distintos animales en cuadros ilustrados.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Cómo digieren los animales?','¿Cómo digieren los animales?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
    AND trimestre=2 AND titulo='Anatomía del aparato digestivo humano' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recordamos el recorrido de un alimento que comimos hoy y lo dibujamos en una silueta del cuerpo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la anatomía del aparato digestivo humano: tubo digestivo (boca, faringe, esófago, estómago, intestinos) y glándulas anexas (salivales, hígado, páncreas) con sus funciones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos una maqueta del aparato digestivo con material reciclado y rotulamos sus partes (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre el aparato digestivo? ¿Cómo representé sus partes? ¿Qué hábitos cuidan mi digestión? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica hábitos de alimentación e higiene saludables.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los órganos del tubo digestivo y las glándulas anexas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa el aparato digestivo en maquetas rotuladas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El viaje de los alimentos','El viaje de los alimentos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Tipos de esqueletos en las especies animales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos un caracol, un cangrejo, un pez y una gallina y nos preguntamos cómo se sostiene su cuerpo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los tipos de esqueletos: hidrostático, exoesqueleto y endoesqueleto, con ejemplos de especies animales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro con imágenes de animales de Bolivia clasificados por su tipo de esqueleto (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los tipos de esqueleto? ¿Cómo los diferencié? ¿Qué ventajas tiene cada uno? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la diversidad de los seres vivos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los tipos de esqueleto en los animales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Clasifica animales según su tipo de esqueleto.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Esqueletos de todo tipo','Esqueletos de todo tipo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Conformación general del esqueleto: número de huesos y peso del esqueleto humano' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Palpamos huesos de nuestro cuerpo (cráneo, costillas, columna, rótula) y estimamos cuántos tenemos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la conformación general del esqueleto humano: número de huesos (206 en el adulto), su peso aproximado, funciones y clasificación por su forma (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema del esqueleto con sus regiones y una tabla de huesos por región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre el esqueleto humano? ¿Qué dato me sorprendió? ¿Cómo cuido mis huesos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica hábitos de cuidado de su sistema óseo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe la conformación general y las funciones del esqueleto humano.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa el esqueleto humano con sus regiones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Nuestro esqueleto en números','Nuestro esqueleto en números','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Terminología de planos y posiciones anatómicas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Jugamos a dar instrucciones de posición («mano izquierda adelante, gira la cabeza») y vemos que se necesitan términos precisos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la posición anatómica, los planos (sagital, frontal, transversal) y los términos de dirección (anterior, posterior, superior, inferior, medial, lateral, proximal, distal) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Señalamos en una silueta o en un compañero los planos y posiciones, y resolvemos una ficha de ubicación de órganos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la terminología anatómica? ¿Cómo la usé? ¿Para qué sirve en la medicina? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta el cuerpo de los compañeros durante las actividades.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los planos y términos de posición anatómica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Ubica estructuras del cuerpo usando la terminología anatómica.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Hablamos como anatomistas','Hablamos como anatomistas','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Estructura microscópica y macroscópica de los huesos del esqueleto humano' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos un hueso de res o pollo cortado y describimos sus partes (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la estructura macroscópica (epífisis, diáfisis, médula, periostio) y microscópica (osteonas, osteocitos, tejido compacto y esponjoso) del hueso (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema rotulado del hueso largo y de un osteón (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la estructura del hueso? ¿Qué observé en la muestra? ¿Por qué el calcio es importante? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple las normas de higiene y seguridad al manipular muestras.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe la estructura macroscópica y microscópica del hueso.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa la estructura del hueso en esquemas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Por dentro del hueso','Por dentro del hueso','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Esqueleto axial: cabeza, columna vertebral y caja torácica' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Palpamos la columna y las costillas de nuestro cuerpo y contamos vértebras visibles (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el esqueleto axial: huesos del cráneo y la cara, columna vertebral (regiones y curvaturas) y caja torácica (costillas y esternón) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Armamos con material reciclado un modelo del esqueleto axial y rotulamos sus huesos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del esqueleto axial? ¿Cómo protege a órganos vitales? ¿Qué posturas cuidan mi columna? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica posturas correctas para cuidar su columna.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los huesos del esqueleto axial.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Construye modelos del esqueleto axial.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cabeza, columna y tórax','Cabeza, columna y tórax','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Esqueleto apendicular: extremidades superiores e inferiores' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Realizamos movimientos de brazos y piernas e identificamos los huesos que participan (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el esqueleto apendicular: cintura escapular, extremidades superiores, cintura pélvica y extremidades inferiores (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un rompecabezas del esqueleto apendicular y lo armamos en grupos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del esqueleto apendicular? ¿Cómo lo relacioné con mis movimientos? ¿Cómo prevengo fracturas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cuida su cuerpo en la actividad física.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los huesos del esqueleto apendicular.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Identifica los huesos de las extremidades en modelos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Brazos y piernas','Brazos y piernas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Artrología' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Movemos codo, rodilla, cadera y cráneo e identificamos qué tanto se mueve cada unión (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la artrología: clasificación de las articulaciones (sinartrosis, anfiartrosis, diartrosis), sus partes y movimientos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos modelos de articulaciones con material reciclado (bisagra, esfera) y los explicamos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las articulaciones? ¿Qué modelo construí? ¿Cómo cuido mis articulaciones en el deporte? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cuida su cuerpo en la actividad física.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Clasifica las articulaciones según su estructura y movimiento.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa tipos de articulaciones en modelos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las articulaciones','Las articulaciones','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Experiencia práctica de laboratorio: Disección sistemática de una pata de pollo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos una pata de pollo cruda y movemos sus dedos tirando de los tendones (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las normas de disección, y la relación entre huesos, articulaciones, tendones y músculos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Realizamos la disección guiada, dibujamos lo observado y presentamos el informe de laboratorio (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí en la disección? ¿Cómo se relacionan músculos y tendones? ¿Qué normas de higiene seguí? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple normas de bioseguridad y respeto en el laboratorio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la relación entre huesos, tendones y músculos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Realiza disecciones e informes de laboratorio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Disecamos una pata de pollo','Disecamos una pata de pollo','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Miología' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Hacemos ejercicios y sentimos qué músculos se tensan y relajan (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la miología: tipos de músculo (esquelético, liso, cardíaco), propiedades (contractilidad, elasticidad) y funciones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro comparativo de los tipos de músculos con ejemplos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los músculos? ¿Cómo los diferencié? ¿Qué ejercicios los fortalecen? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica hábitos de actividad física saludable.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los tipos de músculo y sus propiedades.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Compara los tipos de músculos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los músculos y el movimiento','Los músculos y el movimiento','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Estructura microscópica y macroscópica de los músculos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos carne de res cruda y cocida e identificamos fibras y envolturas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la estructura macroscópica (fascículos, tendones, fascias) y microscópica (fibra muscular, miofibrillas, sarcómero) del músculo y la contracción (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema de los niveles de organización del músculo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la estructura del músculo? ¿Cómo se contrae? ¿Qué alimentos ayudan al músculo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica una alimentación equilibrada.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe la estructura del músculo y el mecanismo de contracción.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa la organización del músculo en esquemas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El músculo por dentro','El músculo por dentro','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=1 AND titulo='Músculos de la cabeza, tronco y extremidades' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Hacemos gestos y movimientos para localizar músculos (masetero, bíceps, cuádriceps, abdominales) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los principales músculos de la cabeza, el tronco y las extremidades y su función (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una silueta rotulada con los principales músculos y su acción (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los músculos del cuerpo? ¿Cómo los localicé? ¿Cómo evito lesiones musculares? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cuida su cuerpo al realizar actividad física.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Identifica los principales músculos y su función.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa los músculos del cuerpo en siluetas rotuladas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Músculos de cabeza, tronco y extremidades','Músculos de cabeza, tronco y extremidades','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Composición química de la materia viva' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Evaporamos agua de distintas fuentes y observamos los residuos de sales (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la composición química de la materia viva: bioelementos, biomoléculas inorgánicas, sales minerales y el agua en los procesos biológicos, y el aprovechamiento de aguas residuales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mapa conceptual de las biomoléculas inorgánicas y una propuesta de reutilización de aguas grises (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la composición de la materia viva? ¿Por qué el agua es vital? ¿Cómo reutilizo el agua? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el agua y su uso responsable.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la función de las biomoléculas inorgánicas en los seres vivos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora mapas conceptuales y propuestas de reutilización del agua.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El agua y las sales de la vida','El agua y las sales de la vida','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Anatomía y fisiología de las glándulas del sistema exocrino: salivales, sudoríparas, lacrimales, mamarias y' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos situaciones cotidianas: sudar al correr, lagrimear, salivar al oler comida (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la anatomía y fisiología de las glándulas exocrinas: salivales, sudoríparas, lacrimales, mamarias y digestivas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro con la ubicación, secreción y función de cada glándula (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las glándulas exocrinas? ¿Cómo las relacioné con mi cuerpo? ¿Cómo las cuido? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica hábitos de higiene personal.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe la estructura y función de las glándulas exocrinas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Organiza en cuadros las glándulas y sus secreciones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las glándulas exocrinas','Las glándulas exocrinas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Inmunidad inespecífica' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recordamos cómo reacciona el cuerpo ante una herida o un resfrío (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la inmunidad inespecífica o innata: barreras físicas y químicas, inflamación, fiebre y células fagocíticas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema de las barreras de defensa del cuerpo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la inmunidad inespecífica? ¿Cómo se defiende mi cuerpo? ¿Qué hábitos la fortalecen? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica hábitos de higiene y prevención.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los mecanismos de la inmunidad inespecífica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa las barreras de defensa del organismo.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las primeras defensas','Las primeras defensas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Inmunidad en vertebrados' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos cómo enferman y se recuperan personas y animales domésticos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el sistema inmunitario de los vertebrados: órganos linfoides, glóbulos blancos y tipos de inmunidad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mapa conceptual del sistema inmunitario (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la inmunidad en vertebrados? ¿Qué órganos participan? ¿Cómo cuido la salud de mis animales? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el cuidado de la salud humana y animal.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los órganos y células del sistema inmunitario.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Organiza en mapas conceptuales el sistema inmunitario.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La inmunidad en los vertebrados','La inmunidad en los vertebrados','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

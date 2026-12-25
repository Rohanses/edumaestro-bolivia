-- Secuencias para los enunciados oficiales (18-08-2026) que no tenían secuencia ni tema hermano.
-- Generado por scripts/secuencias-oficiales/generar.py: NO editar a mano.
-- 168 de 1081 temas. Idempotente: sólo inserta donde el tema existe y no tiene secuencia.
-- Revertir: borrar de cat_secuencias_didacticas, cat_momentos_formativos y cat_criterios_evaluacion WHERE notas = 'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia'.

-- S0001 · Artes Plásticas y Visuales 1° T1 · La línea (clasificación, tipos de trazado y su relación con el entorno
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

-- S0002 · Artes Plásticas y Visuales 2° T1 · Nociones básicas de las normas ISO- International Organizatión for Sta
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

-- S0003 · Artes Plásticas y Visuales 3° T2 · Aplicaciones artísticas: animales, plantas, follaje y paisaje (rural y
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

-- S0004 · Artes Plásticas y Visuales 3° T2 · La composición abstracta para las expresiones artísticas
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

-- S0005 · Artes Plásticas y Visuales 6° T1 · Escalas gráficas y sistemas de acotación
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

-- S0006 · Artes Plásticas y Visuales 6° T1 · Diseño de una vivienda (planta, cubierta, corte, elevación, vista en p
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

-- S0007 · Artes Plásticas y Visuales 6° T1 · Las TIC en la elaboración de diseños arquitectónicos (autocad)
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

-- S0008 · Artes Plásticas y Visuales 6° T2 · Diseño arquitectónico en base a herramientas tecnológicas del alcance 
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

-- S0009 · Artes Plásticas y Visuales 6° T2 · Serigrafía (aplicación de recursos caseros de la región)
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

-- S0010 · Artes Plásticas y Visuales 6° T2 · Diseño de personajes (comic – anime)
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

-- S0011 · Artes Plásticas y Visuales 6° T2 · Producción de historietas de las democracias interculturales para erra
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

-- S0012 · Artes Plásticas y Visuales 6° T3 · La arquitectura en Bolivia hasta la actualidad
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

-- S0013 · Artes Plásticas y Visuales 6° T3 · Escultura con aplicación de patinas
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

-- S0014 · Artes Plásticas y Visuales 6° T3 · Elaboración de macetas ecológicas para el cuidado de la naturaleza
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

-- S0015 · Biología-Geografía 1° T1 · Técnicas de observación: uso del telescopio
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

-- S0016 · Biología-Geografía 1° T1 · Las unidades de medida del universo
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

-- S0017 · Biología-Geografía 1° T1 · Distancias y escalas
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

-- S0018 · Biología-Geografía 1° T1 · Teorías del origen de la vida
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

-- S0019 · Biología-Geografía 1° T1 · Ramas de la Biología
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

-- S0020 · Biología-Geografía 1° T1 · Sistemática y Taxonomía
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

-- S0021 · Biología-Geografía 1° T1 · Dominios y Reinos de la naturaleza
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

-- S0022 · Biología-Geografía 1° T1 · Sistema de clasificación binomial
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

-- S0023 · Biología-Geografía 1° T1 · Materiales y equipos de laboratorio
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

-- S0024 · Biología-Geografía 1° T1 · El microscopio simple y compuesto: observación y descripción de organi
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

-- S0025 · Biología-Geografía 1° T2 · Características de la célula: forma, tamaño y movimiento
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

-- S0026 · Biología-Geografía 1° T2 · Cambios físicos del hombre y de la mujer en la pubertad y adolescencia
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

-- S0027 · Biología-Geografía 1° T2 · Ciclo del útero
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

-- S0028 · Biología-Geografía 1° T2 · Identidad de género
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

-- S0029 · Biología-Geografía 1° T2 · El cuerpo como fuente integral de las sensaciones agradables y desagra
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

-- S0030 · Biología-Geografía 1° T2 · Amistades saludables y bienestar emocional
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

-- S0031 · Biología-Geografía 1° T2 · División de la Química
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

-- S0032 · Biología-Geografía 1° T2 · Estados de agregación de la materia en la naturaleza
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

-- S0033 · Biología-Geografía 1° T2 · Cambios de estado de la materia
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

-- S0034 · Biología-Geografía 1° T2 · Propiedades de la materia: generales y particulares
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

-- S0035 · Biología-Geografía 1° T2 · Fenómenos de la materia: físicos, químicos y alotrópicos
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

-- S0036 · Biología-Geografía 1° T2 · Sustancias puras y mezclas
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

-- S0037 · Biología-Geografía 1° T2 · Experiencia práctica de laboratorio: Experimentando los cambios de est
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

-- S0038 · Biología-Geografía 1° T3 · La Física como Ciencia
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

-- S0039 · Biología-Geografía 1° T3 · División de la Física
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

-- S0040 · Biología-Geografía 1° T3 · Fenómenos físicos de la Madre Tierra y el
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

-- S0041 · Biología-Geografía 1° T3 · Matemática aplicada a la Ciencias Naturales: significativas, redondeo 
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

-- S0042 · Biología-Geografía 1° T3 · Experiencia práctica de laboratorio: El medición en las actividades de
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

-- S0043 · Biología-Geografía 1° T3 · La corteza terrestre: Litósfera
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

-- S0044 · Biología-Geografía 1° T3 · División de los suelos en la Madre Tierra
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

-- S0045 · Biología-Geografía 1° T3 · Afectación de los suelos: desertificación, erosión, compactación y deg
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

-- S0046 · Biología-Geografía 1° T3 · Sistemas de vida en la Madre Tierra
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

-- S0047 · Biología-Geografía 1° T3 · El ambiente y su interdependencia entre de vida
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

-- S0048 · Biología-Geografía 1° T3 · Salud comunitaria en la Madre Tierra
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

-- S0049 · Biología-Geografía 1° T3 · Experiencia práctica productiva: construcción prototipo casero de trat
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

-- S0050 · Biología-Geografía 2° T1 · Factores biológicos que hacen a la diversidad en la apariencia corpora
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

-- S0051 · Biología-Geografía 2° T1 · Órganos sexuales, sistema cromosómico, hormonal y gonadal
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

-- S0052 · Biología-Geografía 2° T1 · La sexualidad en los adolescentes: actividad sexual precoz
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

-- S0053 · Biología-Geografía 2° T1 · Factores de riesgo (sociales, psicológicos, legales, económicos, físic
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

-- S0054 · Biología-Geografía 2° T1 · Desórdenes de la conducta alimentaria: anorexia y bulimia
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

-- S0055 · Biología-Geografía 2° T1 · Experiencia práctica productiva: estudio del sentido de la vista como 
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

-- S0056 · Biología-Geografía 2° T2 · Mezclas homogéneas y heterogéneas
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

-- S0057 · Biología-Geografía 2° T2 · Separación de mezclas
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

-- S0058 · Biología-Geografía 2° T2 · Combinación de sustancias químicas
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

-- S0059 · Biología-Geografía 2° T2 · Experiencia práctica de laboratorio: Separación de mezclas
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

-- S0060 · Biología-Geografía 2° T2 · Clasificación de los elementos químicos (estructura del átomo)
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

-- S0061 · Biología-Geografía 2° T2 · Símbolo y número de oxidación o valencia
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

-- S0062 · Biología-Geografía 2° T2 · Notación y nomenclatura química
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

-- S0063 · Biología-Geografía 2° T2 · Aplicación de números de oxidación de la tabla periódica en compuestos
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

-- S0064 · Biología-Geografía 2° T2 · Uso y aplicaciones de los óxidos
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

-- S0065 · Biología-Geografía 2° T2 · Matemática aplicada a la Física: Notación científica y uso de la calcu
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

-- S0066 · Biología-Geografía 2° T2 · Magnitudes y unidades fundamentales y derivadas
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

-- S0067 · Biología-Geografía 2° T2 · Equivalencias y conversión de unidades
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

-- S0068 · Biología-Geografía 2° T2 · Análisis dimensional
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

-- S0069 · Biología-Geografía 2° T2 · Experiencia práctica de laboratorio: El proceso de medición y el cambi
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

-- S0070 · Biología-Geografía 2° T2 · Calor y temperatura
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

-- S0071 · Biología-Geografía 2° T2 · Tipos de termómetros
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

-- S0072 · Biología-Geografía 2° T2 · Escalas termométricas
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

-- S0073 · Biología-Geografía 2° T2 · Problemas de aplicación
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

-- S0074 · Biología-Geografía 2° T2 · Efectos del calor en la salud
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

-- S0075 · Biología-Geografía 2° T2 · Experiencia práctica productiva: identificación de fuentes alternativa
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

-- S0076 · Biología-Geografía 2° T3 · El sol: Estructura, composición, rotación solar, relación Tierra-sol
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

-- S0077 · Biología-Geografía 2° T3 · La Luna: fases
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

-- S0078 · Biología-Geografía 2° T3 · Eclipses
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

-- S0079 · Biología-Geografía 2° T3 · Impacto de los Fenómenos: Mareas, estaciones, eclipses, auroras, lluvi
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

-- S0080 · Biología-Geografía 2° T3 · La energía en los procesos biológicos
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

-- S0081 · Biología-Geografía 2° T3 · El ciclo de la energía en los sistemas naturales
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

-- S0082 · Biología-Geografía 2° T3 · Uso racional y eficiente de la energía en el contexto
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

-- S0083 · Biología-Geografía 2° T3 · Hábitat y nicho ecológico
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

-- S0084 · Biología-Geografía 2° T3 · Experiencia práctica productiva: elaboración de infografías de ecosist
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

-- S0085 · Biología-Geografía 3° T2 · La digestión en animales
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

-- S0086 · Biología-Geografía 3° T2 · Anatomía del aparato digestivo humano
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

-- S0087 · Biología-Geografía 4° T1 · Tipos de esqueletos en las especies animales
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

-- S0088 · Biología-Geografía 4° T1 · Conformación general del esqueleto: número de huesos y peso del esquel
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

-- S0089 · Biología-Geografía 4° T1 · Terminología de planos y posiciones anatómicas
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

-- S0090 · Biología-Geografía 4° T1 · Estructura microscópica y macroscópica de los huesos del esqueleto hum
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

-- S0091 · Biología-Geografía 4° T1 · Esqueleto axial: cabeza, columna vertebral y caja torácica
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

-- S0092 · Biología-Geografía 4° T1 · Esqueleto apendicular: extremidades superiores e inferiores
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

-- S0093 · Biología-Geografía 4° T1 · Artrología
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

-- S0094 · Biología-Geografía 4° T1 · Experiencia práctica de laboratorio: Disección sistemática de una pata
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

-- S0095 · Biología-Geografía 4° T1 · Miología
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

-- S0096 · Biología-Geografía 4° T1 · Estructura microscópica y macroscópica de los músculos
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

-- S0097 · Biología-Geografía 4° T1 · Músculos de la cabeza, tronco y extremidades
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

-- S0098 · Biología-Geografía 4° T2 · Composición química de la materia viva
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

-- S0099 · Biología-Geografía 4° T2 · Anatomía y fisiología de las glándulas del sistema exocrino: salivales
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

-- S0100 · Biología-Geografía 4° T2 · Inmunidad inespecífica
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

-- S0101 · Biología-Geografía 4° T2 · Inmunidad en vertebrados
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

-- S0102 · Biología-Geografía 4° T2 · Respuesta inespecífica
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Respuesta inespecífica' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos qué pasa en una herida infectada: enrojecimiento, calor, hinchazón y dolor (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la respuesta inespecífica: inflamación, fagocitosis, complemento, interferón y fiebre (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Representamos en una historieta la respuesta inflamatoria ante una herida (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la respuesta inespecífica? ¿Cómo la representé? ¿Cómo atiendo una herida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica medidas de higiene y primeros cuidados.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los mecanismos de la respuesta inespecífica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa la respuesta inflamatoria en historietas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La respuesta inespecífica','La respuesta inespecífica','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0103 · Biología-Geografía 4° T2 · Respuesta adquirida
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Respuesta adquirida' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Revisamos el carnet de vacunas y preguntamos por qué no volvemos a enfermar de varicela (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la respuesta inmune adquirida: antígenos, linfocitos B y T, memoria inmunológica y vacunas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una línea del tiempo de la respuesta adquirida y una campaña sobre vacunación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la respuesta adquirida? ¿Cómo funcionan las vacunas? ¿Por qué vacunarnos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la vacunación como cuidado de la salud colectiva.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la respuesta inmune adquirida y la memoria inmunológica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora materiales sobre la vacunación.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El cuerpo aprende a defenderse','El cuerpo aprende a defenderse','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0104 · Biología-Geografía 4° T2 · Respuesta humoral
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Respuesta humoral' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos la defensa del cuerpo con un ejército que fabrica armas específicas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la respuesta humoral: linfocitos B, células plasmáticas, anticuerpos y su acción sobre los antígenos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema secuencial de la respuesta humoral (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la respuesta humoral? ¿Qué analogía me ayudó? ¿Qué dudas me quedan? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra interés por el cuidado de la salud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las etapas de la respuesta humoral.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa la respuesta humoral en esquemas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La respuesta humoral','La respuesta humoral','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0105 · Biología-Geografía 4° T2 · Estructura y fisiología de los anticuerpos
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Estructura y fisiología de los anticuerpos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Armamos con piezas de cartón llaves y cerraduras para simular antígeno y anticuerpo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la estructura de los anticuerpos (cadenas, región variable), los tipos de inmunoglobulinas y sus funciones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos un modelo de anticuerpo y explicamos su unión con el antígeno (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los anticuerpos? ¿Cómo funciona la especificidad? ¿Qué relación tiene con las vacunas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el conocimiento científico para la salud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe la estructura y función de los anticuerpos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Construye modelos de anticuerpos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los anticuerpos','Los anticuerpos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0106 · Biología-Geografía 4° T2 · Hipersensibilidad
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Hipersensibilidad' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Conversamos sobre alergias de la familia (polen, alimentos, picaduras) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la hipersensibilidad: alergias, anafilaxia, tipos y prevención (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una guía de prevención y actuación ante alergias (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la hipersensibilidad? ¿Conozco a alguien con alergias? ¿Cómo actuaría ante una reacción grave? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra empatía con personas con alergias.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los tipos de hipersensibilidad y su prevención.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora guías de prevención ante alergias.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cuando el cuerpo exagera','Cuando el cuerpo exagera','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0107 · Biología-Geografía 4° T2 · Conductas sexuales de riesgo y sus efectos en la salud mental: pornogr
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Conductas sexuales de riesgo y sus efectos en la salud mental: pornografía, cyber sexo y acoso sexual' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos casos reales anónimos de acoso en redes sociales y engaños por internet (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las conductas sexuales de riesgo en línea (pornografía, cibersexo, grooming, acoso sexual), sus efectos en la salud mental y las leyes de protección (Ley 548, Ley 348) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un decálogo de seguridad digital y una lista de dónde denunciar (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los riesgos en línea? ¿Qué señales de alerta identifico? ¿Cómo me protejo y protejo a otros? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume conductas de autocuidado y respeto en el entorno digital.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las conductas de riesgo en línea y sus efectos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora estrategias de seguridad digital y denuncia.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cuidarnos en internet','Cuidarnos en internet','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0108 · Biología-Geografía 4° T2 · Violencia sexual comercial y prostitución
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=2 AND titulo='Violencia sexual comercial y prostitución' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos noticias sobre trata y explotación sexual de adolescentes en Bolivia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la violencia sexual comercial, la trata y tráfico de personas, sus formas de captación y la Ley 263 contra la trata (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una campaña de prevención con mensajes para redes y la unidad educativa (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre la violencia sexual comercial? ¿Cómo captan a las víctimas? ¿Qué puedo hacer para prevenirla? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Rechaza toda forma de violencia y explotación.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las formas de violencia sexual comercial y trata.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora campañas de prevención de la trata.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'No a la explotación sexual','No a la explotación sexual','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0109 · Biología-Geografía 4° T3 · Experiencia práctica de laboratorio: Beneficios Lactobacillus en la sa
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=3 AND titulo='Experiencia práctica de laboratorio: Beneficios Lactobacillus en la salud' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Preparamos yogur casero con leche y un poco de yogur natural y observamos el cambio (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los lactobacilos: bacterias benéficas, fermentación láctica y sus beneficios para la digestión y la inmunidad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Realizamos la práctica, observamos una muestra al microscopio si es posible y presentamos el informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los lactobacilos? ¿Qué observé? ¿Qué alimentos fermentados consumimos en casa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple normas de higiene en la manipulación de alimentos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la fermentación láctica y los beneficios de los lactobacilos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora alimentos fermentados e informes de laboratorio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los lactobacilos y nuestra salud','Los lactobacilos y nuestra salud','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0110 · Biología-Geografía 4° T3 · Especies nativas y exóticas en Bolivia
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=3 AND titulo='Especies nativas y exóticas en Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Listamos plantas y animales de la comunidad y averiguamos cuáles son originarios de Bolivia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las especies nativas, endémicas y exóticas en Bolivia, las especies invasoras y su impacto en los ecosistemas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un catálogo de especies nativas y exóticas de la región con su impacto (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las especies nativas y exóticas? ¿Qué especie invasora identifiqué? ¿Cómo protegemos las nativas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la biodiversidad nativa de Bolivia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Diferencia especies nativas, endémicas, exóticas e invasoras.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora catálogos de especies de su región.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Especies nativas y exóticas','Especies nativas y exóticas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0111 · Biología-Geografía 4° T3 · Control y prevención en la tenencia responsable mascotas en el hogar y
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
    AND trimestre=3 AND titulo='Control y prevención en la tenencia responsable mascotas en el hogar y comunidad' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Contamos las mascotas de nuestras familias y conversamos sobre su cuidado y los perros en la calle (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la tenencia responsable de mascotas: vacunación, desparasitación, esterilización, zoonosis (rabia) y la Ley 700 de defensa de los animales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una campaña de tenencia responsable para la comunidad (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la tenencia responsable? ¿Cómo cuido a mi mascota? ¿Qué puedo hacer por los animales abandonados? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume responsabilidad en el cuidado de los animales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las medidas de tenencia responsable y prevención de zoonosis.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Promueve la tenencia responsable de mascotas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Mascotas responsables','Mascotas responsables','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0112 · Biología-Geografía 5° T1 · Clasificación de las células: Por su evolución y origen
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=1 AND titulo='Clasificación de las células: Por su evolución y origen' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos imágenes de una bacteria, una célula vegetal y una animal (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la clasificación celular por su origen y evolución: procariotas y eucariotas, y la teoría endosimbiótica (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro comparativo de células procariotas y eucariotas con modelos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la clasificación celular? ¿Cómo explica la endosimbiosis el origen de las células? ¿Qué preguntas tengo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el conocimiento científico sobre la vida.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Clasifica las células según su origen y evolución.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Compara células procariotas y eucariotas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El origen de las células','El origen de las células','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0113 · Biología-Geografía 5° T1 · Membrana celular: Estructura, funciones y mecanismos de transporte
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=1 AND titulo='Membrana celular: Estructura, funciones y mecanismos de transporte' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Colocamos una papa en agua con sal y otra en agua dulce y comparamos después de un día (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la membrana celular: modelo de mosaico fluido, funciones y mecanismos de transporte (difusión, ósmosis, transporte activo, endocitosis) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Realizamos la experiencia de ósmosis y explicamos los resultados con esquemas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la membrana celular? ¿Qué demostró la experiencia? ¿Dónde ocurre la ósmosis en la vida diaria? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra rigor en la experimentación.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la estructura de la membrana y los mecanismos de transporte.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Demuestra la ósmosis mediante experiencias.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La membrana que decide qué entra','La membrana que decide qué entra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0114 · Biología-Geografía 5° T1 · El citoplasma, citoesqueleto y sus organelos
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=1 AND titulo='El citoplasma, citoesqueleto y sus organelos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos la célula con una fábrica o un mercado y asignamos funciones (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el citoplasma, el citoesqueleto y los organelos (mitocondrias, ribosomas, retículo, aparato de Golgi, lisosomas, cloroplastos) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Construimos un modelo tridimensional de la célula con material reciclado (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los organelos? ¿Qué analogía me ayudó? ¿Cómo trabajamos en equipo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Trabaja en equipo con responsabilidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe la función del citoplasma, el citoesqueleto y los organelos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Construye modelos de la célula.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La fábrica celular','La fábrica celular','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0115 · Biología-Geografía 5° T1 · Experiencia práctica de laboratorio: Observación y descripción de las 
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=1 AND titulo='Experiencia práctica de laboratorio: Observación y descripción de las características morfológicas de la' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Preparamos muestras de cebolla, tomate y mucosa bucal (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Repasamos el uso del microscopio y la tinción, y las características morfológicas de las células vegetales y animales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Observamos, dibujamos y describimos las células y presentamos el informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí al observar células? ¿Qué diferencias encontré? ¿Cómo mejoré mi técnica? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cuida los materiales del laboratorio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe características morfológicas de células vegetales y animales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Observa y registra células al microscopio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Observamos células','Observamos células','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0116 · Biología-Geografía 5° T1 · Características de la reproducción celular
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=1 AND titulo='Características de la reproducción celular' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos levadura en gemación o imágenes de división celular (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la reproducción celular asexual (bipartición, esporulación, gemación), la mitosis y la meiosis con sus fases (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Representamos con plastilina o lana las fases de la mitosis y la meiosis (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la reproducción celular? ¿Cómo diferencié mitosis y meiosis? ¿Por qué es importante la meiosis? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el trabajo colaborativo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los tipos de reproducción celular, la mitosis y la meiosis.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa las fases de la división celular.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las células se reproducen','Las células se reproducen','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0117 · Biología-Geografía 5° T1 · Obtención de energía a partir de la degradación de los carbohidratos: 
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=1 AND titulo='Obtención de energía a partir de la degradación de los carbohidratos: (glucólisis, ciclo de Krebs y' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos la energía antes y después de comer pan o fruta (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la degradación de carbohidratos: glucólisis, ciclo de Krebs y fosforilación oxidativa, y el balance de ATP (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema integrado de la respiración celular (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del metabolismo de los carbohidratos? ¿Cómo organicé las etapas? ¿Qué relación tiene con mi alimentación? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica una alimentación equilibrada.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las etapas de la respiración celular aeróbica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa las rutas metabólicas en esquemas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'De la glucosa a la energía','De la glucosa a la energía','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0118 · Biología-Geografía 5° T1 · Experiencia práctica de laboratorio: Fermentación de la levadura
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=1 AND titulo='Experiencia práctica de laboratorio: Fermentación de la levadura' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Mezclamos levadura, azúcar y agua tibia en una botella con un globo (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la fermentación alcohólica: proceso, productos (CO2 y etanol) y usos en la elaboración de pan, chicha y otros productos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Medimos el inflado del globo con distintas temperaturas y presentamos el informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la fermentación? ¿Cómo influyó la temperatura? ¿Qué productos de mi región usan fermentación? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora los saberes productivos de su comunidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la fermentación alcohólica y sus aplicaciones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Realiza experiencias de fermentación e informes.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La levadura en acción','La levadura en acción','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0119 · Biología-Geografía 5° T2 · El parto en los seres humanos
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=2 AND titulo='El parto en los seres humanos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Conversamos con la familia sobre cómo nacimos y las prácticas de parto en nuestra cultura (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el parto en los seres humanos: etapas (dilatación, expulsión, alumbramiento), tipos de parto, cuidados y el parto intercultural (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una infografía de las etapas del parto y los cuidados de la madre y el recién nacido (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre el parto? ¿Qué saberes familiares conocí? ¿Cómo apoyamos a las madres? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la maternidad y los saberes interculturales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe las etapas y tipos de parto.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora infografías sobre el parto y sus cuidados.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El nacimiento','El nacimiento','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0120 · Biología-Geografía 5° T2 · Métodos anticonceptivos
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=2 AND titulo='Métodos anticonceptivos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos mitos frecuentes sobre los anticonceptivos en adolescentes (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los métodos anticonceptivos (barrera, hormonales, naturales, permanentes), su eficacia y la prevención de ITS (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro comparativo y un mensaje informativo sobre salud sexual responsable (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los métodos anticonceptivos? ¿Qué mito desmonté? ¿Cómo decido de manera responsable? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume decisiones responsables sobre su salud sexual.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los métodos anticonceptivos y su eficacia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora materiales informativos sobre salud sexual.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Decidir con información','Decidir con información','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0121 · Biología-Geografía 5° T2 · El aborto: aspectos biológicos, psicológicos, sociales, culturales, ét
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=2 AND titulo='El aborto: aspectos biológicos, psicológicos, sociales, culturales, éticos y legales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Leemos noticias y datos de salud pública sobre el aborto en Bolivia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Analizamos el aborto desde sus aspectos biológicos, psicológicos, sociales, culturales, éticos y legales, incluido el marco legal boliviano vigente (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos en grupos un cuadro de análisis por dimensiones y un debate respetuoso con argumentos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre el aborto desde distintas dimensiones? ¿Cómo argumenté con respeto? ¿Qué importancia tiene la prevención? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta las opiniones diversas en el diálogo.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los aspectos biológicos, psicológicos, sociales, éticos y legales del aborto.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Argumenta con información en debates respetuosos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'El aborto: una mirada integral','El aborto: una mirada integral','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0122 · Biología-Geografía 5° T2 · Paternidades activas, Maternidades decididas
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=2 AND titulo='Paternidades activas, Maternidades decididas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Entrevistamos a padres y madres de la familia sobre cómo comparten la crianza (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la paternidad activa, la maternidad decidida, la corresponsabilidad en la crianza y el proyecto de vida (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mural o video con testimonios y mensajes de corresponsabilidad (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre paternidad y maternidad responsables? ¿Qué cambiaría en mi familia? ¿Cómo lo relaciono con mi proyecto de vida? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la corresponsabilidad en la familia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la paternidad activa y la maternidad decidida.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Produce mensajes sobre crianza corresponsable.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Paternidades y maternidades responsables','Paternidades y maternidades responsables','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0123 · Biología-Geografía 5° T2 · Despatriarcalizando el amor
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=2 AND titulo='Despatriarcalizando el amor' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos letras de canciones y frases sobre el amor romántico («los celos son amor») (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los mitos del amor romántico, el patriarcado en las relaciones de pareja y las señales de violencia (violentómetro) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un violentómetro y una campaña sobre relaciones de pareja igualitarias (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los mitos del amor? ¿Qué señales de violencia reconozco? ¿Cómo construyo relaciones sanas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Rechaza la violencia en las relaciones de pareja.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los mitos del amor romántico y las señales de violencia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora materiales de prevención de la violencia en la pareja.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Amor sin violencia','Amor sin violencia','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0124 · Biología-Geografía 5° T2 · Gestión de emociones y toma de decisiones libres e informadas
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=2 AND titulo='Gestión de emociones y toma de decisiones libres e informadas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Identificamos en un diario de emociones lo que sentimos ante situaciones de presión (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la gestión emocional, la toma de decisiones informadas y el pensamiento crítico ante la presión de grupo (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un plan personal de toma de decisiones ante situaciones de riesgo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre mis emociones? ¿Cómo tomo decisiones? ¿Qué estrategia usaré cuando tenga presión? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica la autorregulación emocional y el respeto.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica estrategias de gestión emocional y toma de decisiones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Aplica estrategias de toma de decisiones en casos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Mis emociones y mis decisiones','Mis emociones y mis decisiones','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0125 · Biología-Geografía 5° T2 · Meristemos vegetales
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=2 AND titulo='Meristemos vegetales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos la punta de raíces y tallos y un tronco cortado mostrando sus anillos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los meristemos vegetales: apicales (crecimiento en longitud) y laterales (cámbium vascular y felógeno, crecimiento en grosor) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos esquemas de la ubicación de los meristemos en una planta (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los meristemos? ¿Qué revelan los anillos del árbol? ¿Cómo cuidamos los árboles? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora las plantas como fuente de vida.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los tipos de meristemos y su función.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa la ubicación de los meristemos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Donde crecen las plantas','Donde crecen las plantas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0126 · Biología-Geografía 5° T2 · Experiencia práctica de laboratorio: Observación de tejidos vegetales
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=2 AND titulo='Experiencia práctica de laboratorio: Observación de tejidos vegetales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recolectamos hojas, tallos y raíces del entorno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los tejidos vegetales (meristemáticos, protectores, conductores, de sostén y parenquimáticos) y la técnica de cortes finos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Observamos cortes al microscopio, los dibujamos y presentamos el informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los tejidos vegetales? ¿Qué tejidos identifiqué? ¿Qué mejoraría en mi técnica? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cuida los materiales del laboratorio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Identifica los tejidos vegetales y su función.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Observa y registra tejidos vegetales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Tejidos vegetales al microscopio','Tejidos vegetales al microscopio','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0127 · Biología-Geografía 5° T3 · Clasificación vegetal (briófitas y cormofitas)
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=3 AND titulo='Clasificación vegetal (briófitas y cormofitas)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recolectamos musgos, helechos y plantas con flor del entorno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la clasificación vegetal: briófitas (musgos y hepáticas) y cormofitas (pteridofitas y espermatofitas), sus características y reproducción (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un herbario con muestras clasificadas de la región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la clasificación vegetal? ¿Cómo diferencié los grupos? ¿Qué plantas de mi región debo proteger? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la flora boliviana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Clasifica los vegetales en briófitas y cormofitas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora herbarios con plantas de su región.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Musgos, helechos y plantas con semilla','Musgos, helechos y plantas con semilla','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0128 · Biología-Geografía 5° T3 · Los vegetales como medio de preservación de la vida
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=3 AND titulo='Los vegetales como medio de preservación de la vida' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Listamos lo que obtenemos de las plantas en un día: alimento, medicina, oxígeno, sombra (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el papel de los vegetales en la preservación de la vida: producción de oxígeno, regulación del clima, ciclo del agua, alimentación y medicina (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un proyecto de reforestación o huerto escolar (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre las plantas y la vida? ¿Qué depende de ellas? ¿Qué haré para protegerlas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume compromiso con la protección de la flora.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la importancia de los vegetales para la vida.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Participa en proyectos de reforestación o huertos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las plantas sostienen la vida','Las plantas sostienen la vida','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0129 · Biología-Geografía 5° T3 · Protección de fuentes de agua (superficiales y subterráneas)
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=3 AND titulo='Protección de fuentes de agua (superficiales y subterráneas)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Identificamos las fuentes de agua de la comunidad (ríos, vertientes, pozos) y su estado (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las aguas superficiales y subterráneas, las amenazas (contaminación, deforestación, minería) y las medidas de protección (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mapa de fuentes de agua de la comunidad y una propuesta de protección (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre las fuentes de agua? ¿Qué amenaza identifiqué? ¿Qué acción puedo realizar? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el agua como derecho humano.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los tipos de fuentes de agua y su protección.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Propone acciones de protección de fuentes de agua.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Protegemos nuestras fuentes de agua','Protegemos nuestras fuentes de agua','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0130 · Biología-Geografía 5° T3 · Uso eficiente del agua
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=3 AND titulo='Uso eficiente del agua' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Medimos el agua que se pierde por una pila que gotea en un día (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el uso eficiente del agua en el hogar, la agricultura y la industria, y técnicas de ahorro y reutilización (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un plan de ahorro de agua familiar y registramos el consumo (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del uso eficiente del agua? ¿Cuánto ahorramos? ¿Qué hábitos cambié? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume hábitos de ahorro de agua.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica técnicas de uso eficiente del agua.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Aplica un plan de ahorro de agua.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cada gota cuenta','Cada gota cuenta','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0131 · Biología-Geografía 5° T3 · Tecnologías convencionales y no convencionales de saneamiento básico
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=3 AND titulo='Tecnologías convencionales y no convencionales de saneamiento básico' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos qué sistema de saneamiento usan las familias (alcantarillado, pozo ciego, baño seco) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las tecnologías convencionales y no convencionales de saneamiento básico: alcantarillado, plantas de tratamiento, baños ecológicos, biodigestores (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una maqueta o esquema de una tecnología de saneamiento adecuada para la comunidad (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre las tecnologías de saneamiento? ¿Cuál conviene a mi comunidad? ¿Cómo mejora la salud? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el saneamiento como derecho y cuidado de la salud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Compara tecnologías de saneamiento básico.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Diseña propuestas de saneamiento para su comunidad.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Soluciones de saneamiento','Soluciones de saneamiento','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0132 · Biología-Geografía 5° T3 · Mapa de riesgos y vulnerabilidades de Bolivia
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=3 AND titulo='Mapa de riesgos y vulnerabilidades de Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recordamos desastres naturales recientes en Bolivia (inundaciones, sequías, incendios, deslizamientos) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los conceptos de amenaza, vulnerabilidad y riesgo, y el mapa de riesgos de Bolivia por regiones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos el mapa de riesgos de la unidad educativa o del barrio con rutas de evacuación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre riesgos y vulnerabilidades? ¿Qué riesgos tiene mi comunidad? ¿Cómo nos preparamos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume actitudes de prevención y solidaridad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los conceptos de amenaza, vulnerabilidad y riesgo.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora mapas de riesgo de su entorno.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Mapa de riesgos','Mapa de riesgos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0133 · Biología-Geografía 5° T3 · Experiencia práctica productiva: Determinación de pH: parámetros de co
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
    AND trimestre=3 AND titulo='Experiencia práctica productiva: Determinación de pH: parámetros de control en estaciones de tratamiento de' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recolectamos agua de grifo, río, lluvia y agua jabonosa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el pH, la escala de acidez y su importancia como parámetro de control en plantas de tratamiento de agua potable y residual (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Medimos el pH con papel indicador o indicador de repollo morado y presentamos el informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del pH? ¿Qué resultados obtuve? ¿Es segura el agua que consumimos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple normas de seguridad en el laboratorio.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el pH y su importancia en el tratamiento del agua.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Mide el pH de muestras de agua.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Medimos el pH del agua','Medimos el pH del agua','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0134 · Biología-Geografía 6° T1 · Alteraciones genéticas humanas
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Alteraciones genéticas humanas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Investigamos en grupos casos de síndromes genéticos conocidos con respeto (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las alteraciones genéticas humanas: origen, herencia, ejemplos (hemofilia, daltonismo, fibrosis quística) y diagnóstico (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos fichas informativas de alteraciones genéticas con mensajes de inclusión (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las alteraciones genéticas? ¿Cómo se heredan? ¿Cómo practico la inclusión? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta y promueve la inclusión de las personas con discapacidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el origen y la herencia de las alteraciones genéticas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora fichas informativas sobre alteraciones genéticas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Alteraciones genéticas','Alteraciones genéticas','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0135 · Biología-Geografía 6° T1 · Errores en el número de cromosomas
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Errores en el número de cromosomas' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Contamos los cromosomas en un cariotipo impreso (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los errores en el número de cromosomas (aneuploidías): síndrome de Down, Turner, Klinefelter, y la no disyunción (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Analizamos cariotipos e identificamos la alteración (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre los errores cromosómicos? ¿Cómo los identifiqué en el cariotipo? ¿Cómo trato a las personas con síndromes? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Promueve la inclusión y el respeto.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las aneuploidías y su origen.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Analiza cariotipos humanos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cromosomas de más o de menos','Cromosomas de más o de menos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0136 · Biología-Geografía 6° T1 · Mutaciones en los humanos
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Mutaciones en los humanos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos una frase con letras cambiadas o faltantes y cómo cambia su sentido (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las mutaciones génicas, cromosómicas y genómicas, sus causas (agentes mutágenos) y efectos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mapa conceptual de los tipos de mutaciones y sus causas (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí sobre las mutaciones? ¿Qué agentes mutágenos puedo evitar? ¿Qué preguntas tengo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume hábitos para evitar agentes mutágenos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los tipos y causas de las mutaciones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Organiza en mapas conceptuales los tipos de mutaciones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las mutaciones','Las mutaciones','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0137 · Biología-Geografía 6° T1 · Experiencia práctica de laboratorio: Observación de diferencias morfol
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Experiencia práctica de laboratorio: Observación de diferencias morfológicas en organismos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comparamos hojas de una misma planta, semillas o insectos de una especie (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la variabilidad morfológica y sus causas genéticas y ambientales (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Observamos, medimos y registramos diferencias en una tabla y un gráfico, y presentamos el informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la variabilidad? ¿Cómo registré los datos? ¿Qué factores influyen? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra rigor en la observación.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la variabilidad morfológica y sus causas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Registra y grafica diferencias morfológicas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Diferencias entre organismos','Diferencias entre organismos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0138 · Biología-Geografía 6° T1 · Recombinación del ADN en la reproducción sexual y asexual
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Recombinación del ADN en la reproducción sexual y asexual' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Mezclamos cartas de dos «padres» para formar combinaciones nuevas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la recombinación genética en la reproducción sexual (entrecruzamiento) y asexual (transformación, conjugación bacteriana) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Representamos con modelos el entrecruzamiento cromosómico (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la recombinación? ¿Por qué somos únicos? ¿Cómo la representé? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la diversidad genética.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la recombinación del ADN en la reproducción.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa la recombinación genética con modelos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Recombinación del ADN','Recombinación del ADN','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0139 · Biología-Geografía 6° T1 · Recombinación artificial del ADN
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Recombinación artificial del ADN' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos noticias sobre insulina producida por bacterias y vacunas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la recombinación artificial del ADN: enzimas de restricción, plásmidos, clonación y aplicaciones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una infografía del proceso de ADN recombinante (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la ingeniería genética? ¿Qué beneficios y riesgos tiene? ¿Qué opino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Reflexiona con ética sobre la biotecnología.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el proceso de recombinación artificial del ADN.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora infografías sobre ingeniería genética.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Ingeniería genética','Ingeniería genética','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0140 · Biología-Geografía 6° T1 · Transgénicos, biodiversidad y salud humana
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Transgénicos, biodiversidad y salud humana' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Revisamos etiquetas de productos y averiguamos si contienen transgénicos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los organismos transgénicos, su impacto en la biodiversidad y la salud, y la normativa boliviana (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Organizamos un debate con argumentos a favor y en contra (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los transgénicos? ¿Cómo argumenté? ¿Qué decisión tomo como consumidor? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta las opiniones en el debate.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los efectos de los transgénicos en la biodiversidad y la salud.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Argumenta con información en debates.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Transgénicos: ¿sí o no?','Transgénicos: ¿sí o no?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0141 · Biología-Geografía 6° T1 · Medicina nuclear
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Medicina nuclear' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Conversamos sobre radiografías y tomografías que conocemos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la medicina nuclear: radioisótopos, diagnóstico, tratamiento del cáncer y protección radiológica, y el Centro de Medicina Nuclear en Bolivia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una infografía de aplicaciones de la medicina nuclear (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la medicina nuclear? ¿Qué beneficios tiene? ¿Qué cuidados requiere? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la ciencia al servicio de la salud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las aplicaciones de la medicina nuclear.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora infografías sobre medicina nuclear.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La medicina nuclear','La medicina nuclear','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0142 · Biología-Geografía 6° T1 · Edad de la tierra
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Edad de la tierra' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos capas de un corte de camino o una foto de estratos y deducimos qué capa es más antigua (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la edad de la Tierra, la datación radiométrica, los fósiles y la escala del tiempo geológico (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una línea de tiempo geológica a escala (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la edad de la Tierra? ¿Cómo se calcula? ¿Qué me sorprendió? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el conocimiento científico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los métodos para determinar la edad de la Tierra.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora líneas de tiempo geológicas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Cuántos años tiene la Tierra?','¿Cuántos años tiene la Tierra?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0143 · Biología-Geografía 6° T1 · Teoría Creacionista
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Teoría Creacionista' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Recogemos relatos de creación de distintas culturas y religiones (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Analizamos la teoría creacionista, sus fundamentos y diferencias con las explicaciones científicas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro comparativo de relatos de creación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del creacionismo? ¿Cómo respeto las distintas creencias? ¿Qué diferencia hay con la ciencia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta las creencias diversas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los fundamentos de la teoría creacionista.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Compara relatos de creación.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La teoría creacionista','La teoría creacionista','cultural',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0144 · Biología-Geografía 6° T1 · Generación espontánea
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Generación espontánea' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos pan húmedo y carne tapada y destapada durante varios días (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la teoría de la generación espontánea y los experimentos de Redi, Spallanzani y Pasteur que la refutaron (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Replicamos el experimento de Redi y presentamos el informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la generación espontánea? ¿Qué demostró el experimento? ¿Cómo funciona el método científico? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra rigor científico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la generación espontánea y su refutación.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Replica experimentos históricos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Nace la vida de la nada?','¿Nace la vida de la nada?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0145 · Biología-Geografía 6° T1 · Panspermia
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Panspermia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Leemos sobre meteoritos que traen moléculas orgánicas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la teoría de la panspermia, sus variantes y evidencias (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un póster con argumentos a favor y en contra (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la panspermia? ¿Qué evidencias existen? ¿Qué opino? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra apertura al pensamiento científico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la teoría de la panspermia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Argumenta sobre teorías del origen de la vida.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿La vida vino del espacio?','¿La vida vino del espacio?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0146 · Biología-Geografía 6° T1 · Teoría de los coacervados (Oparin)
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=1 AND titulo='Teoría de los coacervados (Oparin)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Mezclamos aceite y agua con jabón y observamos las gotas que se forman (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la teoría quimiosintética de Oparin y Haldane, los coacervados y el experimento de Miller y Urey (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema del proceso de evolución química (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los coacervados? ¿Qué mostró la simulación? ¿Qué preguntas quedan abiertas? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el conocimiento científico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la teoría de Oparin y los coacervados.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa la evolución química en esquemas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los coacervados de Oparin','Los coacervados de Oparin','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0147 · Biología-Geografía 6° T2 · Enfermedades producidas por bacterias y hongos
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Enfermedades producidas por bacterias y hongos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Conversamos sobre enfermedades comunes de la región (tuberculosis, diarrea, micosis) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las enfermedades producidas por bacterias y hongos: transmisión, síntomas, prevención y tratamiento (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro de enfermedades y una campaña de prevención (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de estas enfermedades? ¿Cómo se previenen? ¿Qué hábitos cambiaré? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica hábitos de higiene y prevención.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las enfermedades bacterianas y fúngicas y su prevención.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora campañas de prevención.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Bacterias y hongos que enferman','Bacterias y hongos que enferman','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0148 · Biología-Geografía 6° T2 · Inocuidad en la manipulación de alimentos
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Inocuidad en la manipulación de alimentos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos cómo se venden alimentos en el mercado o la tienda escolar (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la inocuidad alimentaria: contaminación, enfermedades transmitidas por alimentos y buenas prácticas de manipulación (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una guía de manipulación de alimentos para la tienda escolar o el hogar (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la inocuidad? ¿Qué prácticas de riesgo vi? ¿Qué cambiaré en casa? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica la higiene en la manipulación de alimentos.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las buenas prácticas de manipulación de alimentos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora guías de manipulación de alimentos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Alimentos inocuos','Alimentos inocuos','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0149 · Biología-Geografía 6° T2 · Factores de riesgo
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Factores de riesgo' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Revisamos hábitos de la familia: alimentación, sedentarismo, tabaco, alcohol (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los factores de riesgo comportamentales modificables y los metabólicos (hipertensión, glucosa, colesterol, obesidad) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un autodiagnóstico de hábitos y un plan de vida saludable (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los factores de riesgo? ¿Qué hábitos puedo cambiar? ¿Cómo ayudo a mi familia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume hábitos de vida saludable.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los factores de riesgo comportamentales y metabólicos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora planes de vida saludable.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Factores de riesgo para la salud','Factores de riesgo para la salud','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0150 · Biología-Geografía 6° T2 · Botiquín de primeros auxilios
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Botiquín de primeros auxilios' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Revisamos el botiquín de casa o del colegio y anotamos qué tiene (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el botiquín de primeros auxilios: contenido básico, uso, conservación y vencimiento (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Armamos un botiquín para el aula con su inventario y uso (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del botiquín? ¿Qué faltaba? ¿Cómo lo usaré responsablemente? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume responsabilidad en el cuidado de la salud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe el contenido y uso del botiquín.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Organiza un botiquín de primeros auxilios.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Nuestro botiquín','Nuestro botiquín','productiva',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0151 · Biología-Geografía 6° T2 · Primeros auxilios: actuación general ante una situación de emergencia 
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Primeros auxilios: actuación general ante una situación de emergencia (PAS)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Simulamos una emergencia en el patio y observamos qué hacemos (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la conducta PAS (proteger, avisar, socorrer), la evaluación de la víctima y los números de emergencia (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Realizamos simulacros por grupos aplicando la conducta PAS (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la conducta PAS? ¿Cómo actué en el simulacro? ¿Qué haría ante una emergencia real? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Actúa con serenidad y solidaridad ante emergencias.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la conducta PAS ante una emergencia.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Aplica la conducta PAS en simulacros.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Proteger, avisar, socorrer','Proteger, avisar, socorrer','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0152 · Biología-Geografía 6° T2 · Tratamiento inicial de heridas, quemaduras, lipotimias, asfixias por o
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Tratamiento inicial de heridas, quemaduras, lipotimias, asfixias por obstrucción y traumatismos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comentamos accidentes comunes en casa y el colegio (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos el tratamiento inicial de heridas, quemaduras, desmayos (lipotimia), asfixia por obstrucción (maniobra de Heimlich) y traumatismos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Practicamos por parejas vendajes, posición lateral de seguridad y la maniobra de Heimlich con muñeco (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de primeros auxilios? ¿Qué técnica me costó? ¿Cómo ayudaría en una emergencia? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Actúa con solidaridad y responsabilidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los procedimientos de primeros auxilios básicos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Aplica técnicas de primeros auxilios.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Primeros auxilios básicos','Primeros auxilios básicos','ludica',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0153 · Biología-Geografía 6° T2 · Medicina tradicional, natural y curaciones caseras
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Medicina tradicional, natural y curaciones caseras' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Entrevistamos a abuelos o médicos tradicionales sobre plantas medicinales (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la medicina tradicional y natural en Bolivia (kallawayas, plantas medicinales), la Ley 459 y el uso seguro de remedios caseros (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un recetario o herbario de plantas medicinales de la región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la medicina tradicional? ¿Qué saberes de mi familia conocí? ¿Cuándo acudir al médico? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora los saberes ancestrales de salud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe prácticas de medicina tradicional y su uso seguro.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora recetarios de plantas medicinales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Medicina tradicional','Medicina tradicional','cultural',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0154 · Biología-Geografía 6° T2 · Medicina convencional: métodos de diagnóstico de las enfermedades
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Medicina convencional: métodos de diagnóstico de las enfermedades' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Comentamos visitas al centro de salud y los exámenes que nos pidieron (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los métodos de diagnóstico de la medicina convencional: historia clínica, examen físico, laboratorio e imágenes (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro de métodos de diagnóstico y su uso (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí del diagnóstico médico? ¿Por qué es importante el control médico? ¿Cómo complemento con la medicina tradicional? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el cuidado de la salud.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los métodos de diagnóstico médico.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Organiza información sobre métodos de diagnóstico.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'¿Cómo se diagnostica una enfermedad?','¿Cómo se diagnostica una enfermedad?','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0155 · Biología-Geografía 6° T2 · Consecuencias de la violencia en la salud integral
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Consecuencias de la violencia en la salud integral' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos casos anónimos de violencia y sus efectos en las personas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las consecuencias de la violencia en la salud física, mental y social, y las rutas de atención (Ley 348, SLIM, DNA) (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una campaña de prevención y una ruta de denuncia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la violencia y la salud? ¿Cómo reconozco la violencia? ¿Cómo ayudo a una víctima? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Rechaza toda forma de violencia.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las consecuencias de la violencia en la salud integral.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora rutas de atención y prevención.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La violencia daña la salud','La violencia daña la salud','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0156 · Biología-Geografía 6° T2 · Experiencia práctica de laboratorio: cultivo de microorganismos
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=2 AND titulo='Experiencia práctica de laboratorio: cultivo de microorganismos' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Pasamos un hisopo por manos, celular y mesa (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los microorganismos, los medios de cultivo caseros (gelatina) y las normas de bioseguridad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Cultivamos muestras, comparamos colonias y presentamos el informe (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los microorganismos? ¿Qué superficie tenía más? ¿Cómo mejoro mi higiene? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Cumple normas de bioseguridad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el cultivo de microorganismos.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Realiza cultivos e informes de laboratorio.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cultivamos microorganismos','Cultivamos microorganismos','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0157 · Biología-Geografía 6° T3 · Principales filos animales
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Principales filos animales' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Clasificamos imágenes de animales en invertebrados y vertebrados (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los principales filos animales: poríferos, cnidarios, gusanos, moluscos, artrópodos, equinodermos y cordados (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un árbol filogenético ilustrado con animales de Bolivia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los filos? ¿Cómo los clasifiqué? ¿Qué animales protejo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la fauna boliviana.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Describe los principales filos animales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Clasifica animales en filos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los filos animales','Los filos animales','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0158 · Biología-Geografía 6° T3 · Enfermedades en animales domésticos y de
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Enfermedades en animales domésticos y de' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Conversamos sobre enfermedades de animales de la comunidad (rabia, fiebre aftosa, sarna) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las enfermedades de animales domésticos y silvestres, las zoonosis y su prevención (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una guía de prevención de enfermedades en animales (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las enfermedades animales? ¿Cómo afectan a las personas? ¿Qué prevención aplico? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume el cuidado responsable de los animales.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica enfermedades de animales y zoonosis.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora guías de prevención.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Enfermedades de los animales','Enfermedades de los animales','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0159 · Biología-Geografía 6° T3 · Los animales como sujetos de protección
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Los animales como sujetos de protección' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Analizamos casos de maltrato animal en noticias (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos a los animales como sujetos de protección: Ley 700, bienestar animal y tráfico de fauna silvestre (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una campaña contra el maltrato y el tráfico de animales (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la protección animal? ¿Qué acción realizaré? ¿Qué dice la ley? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Rechaza el maltrato animal.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la normativa de protección animal.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Promueve la protección de los animales.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los animales tienen derechos','Los animales tienen derechos','integrada',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0160 · Biología-Geografía 6° T3 · Niveles de organización ecológica
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Niveles de organización ecológica' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Ordenamos tarjetas con niveles de organización (individuo, población, comunidad, ecosistema) (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los niveles de organización ecológica: individuo, población, comunidad, ecosistema, bioma y biosfera (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un esquema con ejemplos de nuestra región (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de los niveles ecológicos? ¿Cómo los ejemplifiqué? ¿En qué nivel actúo yo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la naturaleza.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los niveles de organización ecológica.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Representa los niveles ecológicos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'De la célula a la biosfera','De la célula a la biosfera','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0161 · Biología-Geografía 6° T3 · Dinámica de los ecosistemas: flujo de energía ecosistema
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Dinámica de los ecosistemas: flujo de energía ecosistema' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos qué comen los animales del entorno (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la dinámica de los ecosistemas: flujo de energía, ciclos biogeoquímicos, cadenas y redes tróficas (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una red trófica y un esquema del ciclo del carbono (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la dinámica del ecosistema? ¿Qué pasa si se rompe una cadena? ¿Cómo la cuidamos? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora el equilibrio ecológico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica el flujo de energía y los ciclos en el ecosistema.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora redes tróficas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La energía fluye en el ecosistema','La energía fluye en el ecosistema','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0162 · Biología-Geografía 6° T3 · Ecología de poblaciones
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Ecología de poblaciones' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Contamos plantas o insectos en un metro cuadrado del patio (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la ecología de poblaciones: densidad, natalidad, mortalidad, crecimiento y capacidad de carga (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Calculamos la densidad y graficamos datos de crecimiento (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las poblaciones? ¿Cómo calculé la densidad? ¿Qué limita su crecimiento? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Muestra rigor científico.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las características de las poblaciones.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Calcula y grafica datos de poblaciones.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las poblaciones','Las poblaciones','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0163 · Biología-Geografía 6° T3 · Ecología de comunidades
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Ecología de comunidades' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Observamos un ecosistema y registramos especies y relaciones (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos la ecología de comunidades: relaciones interespecíficas (depredación, competencia, mutualismo, parasitismo) y sucesión ecológica (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro de relaciones con ejemplos bolivianos (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las comunidades? ¿Qué relación me sorprendió? ¿Cómo afecta el ser humano? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Valora la biodiversidad.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica las relaciones interespecíficas.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Clasifica relaciones ecológicas con ejemplos.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Las comunidades','Las comunidades','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0164 · Biología-Geografía 6° T3 · Ley del Medio Ambiente (1333)
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Ley del Medio Ambiente (1333)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Leemos noticias de contaminación en Bolivia (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Analizamos la Ley 1333 del Medio Ambiente: objetivos, gestión ambiental, evaluación de impacto y sanciones (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un cuadro de artículos clave y casos de aplicación (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Ley 1333? ¿Se cumple en mi región? ¿Qué puedo hacer? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume compromiso ambiental.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los contenidos principales de la Ley 1333.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Analiza casos ambientales con la Ley 1333.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'La Ley del Medio Ambiente','La Ley del Medio Ambiente','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0165 · Biología-Geografía 6° T3 · Ley de la Madre Tierra (071)
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Ley de la Madre Tierra (071)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Dialogamos sobre la Madre Tierra en nuestra cultura (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Analizamos la Ley 071 de Derechos de la Madre Tierra: derechos, obligaciones del Estado y de la sociedad (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos afiches sobre los derechos de la Madre Tierra (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Ley 071? ¿Qué derecho se vulnera en mi entorno? ¿Cómo lo defiendo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica el respeto a la Madre Tierra.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los derechos de la Madre Tierra según la Ley 071.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Promueve los derechos de la Madre Tierra.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Los derechos de la Madre Tierra','Los derechos de la Madre Tierra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0166 · Biología-Geografía 6° T3 · Ley Marco de la Madre Tierra y Desarrollo Vivir Bien (300)
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Ley Marco de la Madre Tierra y Desarrollo Vivir Bien (300)' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Identificamos actividades productivas de la comunidad y su impacto (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Analizamos la Ley 300 Marco de la Madre Tierra y Desarrollo Integral para Vivir Bien: principios, sistemas de vida y desarrollo integral (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una propuesta de desarrollo sostenible para la comunidad (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de la Ley 300? ¿Qué significa Vivir Bien? ¿Cómo lo aplico? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Practica el Vivir Bien.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los principios de la Ley 300.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Propone acciones de desarrollo integral.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Vivir Bien con la Madre Tierra','Vivir Bien con la Madre Tierra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0167 · Biología-Geografía 6° T3 · Acuerdos y cumbres de la Tierra
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Acuerdos y cumbres de la Tierra' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Leemos noticias sobre el cambio climático y las cumbres mundiales (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos los acuerdos y cumbres de la Tierra: Río 1992, Kioto, Tiquipaya, Acuerdo de París y sus compromisos (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos una línea del tiempo de las cumbres (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las cumbres? ¿Se cumplen los acuerdos? ¿Qué compromiso asumo? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Asume compromiso ante el cambio climático.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica los principales acuerdos ambientales internacionales.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora líneas del tiempo de cumbres.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Cumbres por la Tierra','Cumbres por la Tierra','investigativa',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;

-- S0168 · Biología-Geografía 6° T3 · Cuidado y protección de las tierras comunitarias origen en Bolivia
DO $do$
DECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
    AND trimestre=3 AND titulo='Cuidado y protección de las tierras comunitarias origen en Bolivia' ORDER BY created_at LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Práctica',c,'Ubicamos en el mapa las Tierras Comunitarias de Origen y áreas protegidas (Práctica)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mp;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Teoría',c,'Estudiamos las TCO, los derechos territoriales de los pueblos indígenas (CPE) y las amenazas a sus tierras (Teoría)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mt;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Producción',c,'Elaboramos un mapa y fichas de TCO de Bolivia (Producción)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mr;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)
      VALUES ('Secundaria','Biología-Geografía','Valoración',c,'Reflexionamos: ¿Qué aprendí de las TCO? ¿Por qué protegerlas? ¿Qué amenazas enfrentan? (Valoración)','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO mv;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SER','Respeta los derechos de los pueblos indígenas.','actitudinal',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cs;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','SABER','Explica la importancia de las TCO.','conceptual',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO cb;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)
      VALUES ('Secundaria','Biología-Geografía','HACER','Elabora mapas de territorios indígenas.','procedimental',c,'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia') RETURNING id INTO ch;
    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)
      VALUES (c,'Territorios indígenas protegidos','Territorios indígenas protegidos','cultural',6,
      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial','Ampliación 2026-12: secuencia para enunciado oficial sin secuencia');
  END IF;
END $do$;


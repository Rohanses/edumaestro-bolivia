DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'La música en mi comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Bailamos al ritmo de la música de la comunidad imitando a niñas y niños de una lámina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre la música y los instrumentos que se tocan en nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un instrumento sencillo y tocamos en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué música escuchamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora la música de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la música y los instrumentos de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Baila y toca un instrumento al ritmo de la música.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Mover el cuerpo es importante'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a movernos con cuidado: caminar en puntillas, agacharnos y mantenernos en un pie.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre por qué mover el cuerpo es importante y qué hacer para tener equilibrio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Seguimos una secuencia de movimientos con imágenes y la repetimos en parejas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos después de movernos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cuida su cuerpo al realizar movimientos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la importancia de mover el cuerpo con cuidado.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza una secuencia de movimientos con equilibrio.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Aprendemos la vocal “I - i”'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a buscar objetos que empiezan con «i»: iglesia, isla, iguana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos con la historia de Ismael sobre la vocal «i».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Trazamos la vocal «I - i» con lana pegada y en papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabras con «i» encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por conocer las letras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la vocal «i» en palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Traza la vocal «i» con distintos materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Memoria auditiva verbal'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «El mensaje secreto»: repetimos al oído una frase corta sin cambiarla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué debemos hacer cuando otra persona nos habla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Escuchamos una lista de objetos y coloreamos los que recordamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cuántas cosas recordamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención a quien le habla.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Recuerda palabras y consignas escuchadas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Repite y recuerda secuencias de palabras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Mujeres y hombres destacados de nuestra historia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos la historia de Juancito Pinto y de otras niñas y niños valientes de nuestra historia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre mujeres y hombres destacados de nuestra historia y lo que hicieron.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos al personaje que más nos gustó y contamos su historia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué aprendimos de su valentía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora a mujeres y hombres de la historia de Bolivia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce personajes destacados de la historia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa a un personaje histórico en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Uso eficiente del agua'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a la adivinanza del agua y llevamos agua en vasitos para regar sin desperdiciar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué haríamos sin agua y cómo usarla con cuidado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una gota de agua con un consejo para usarla bien.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo usaremos mejor el agua en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Usa el agua con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de usar el agua con eficiencia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un mensaje para el buen uso del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'El agua es vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos el agua que usamos en la escuela y jugamos a cerrar bien los grifos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre el mensaje «El agua es vida» y quién es responsable de cuidarla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cartel con dibujos para cuidar el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué haremos para cuidar el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Asume responsabilidad en el cuidado del agua.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que el agua es necesaria para la vida.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un cartel sobre el cuidado del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Descripción oral de objetos, animales, lugares e imágenes en orden secuencial'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «La caja misteriosa»: sacamos un objeto y lo describimos por su color, forma y uso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo describir objetos, animales y lugares en orden.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Describimos en orden una lámina: primero, después y al final.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos a la familia qué describimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con respeto las descripciones de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce características de objetos, animales y lugares.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Describe oralmente objetos e imágenes en orden.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Expresión oral de emociones y sentimientos de forma adecuada en diversas situaciones'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a representar situaciones y decir cómo nos sentimos en cada una.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo expresar emociones con palabras adecuadas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dramatizamos en parejas cómo decir que algo nos molesta sin gritar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Expresa sus emociones de manera adecuada.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas adecuadas de expresar emociones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa oralmente sus emociones en distintas situaciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Lenguaje oral y escrito no convencional, como expresión de la comunicación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos al correo: escribimos a nuestra manera un mensaje y lo entregamos a un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre que hablando y escribiendo comunicamos lo que queremos decir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Escribimos a nuestra manera una carta para la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Leemos nuestra carta al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra seguridad al comunicarse oralmente y por escrito.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el lenguaje oral y escrito como formas de comunicación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce mensajes orales y escritos no convencionales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Narración oral de experiencias cotidianas y de diversos textos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos un cuento y lo contamos con títeres identificando a los personajes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las experiencias del día y los personajes del cuento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Narramos en orden una experiencia nuestra usando tres imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué personaje nos gustó y por qué.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención las narraciones de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Identifica personajes en una narración.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Narra una experiencia o un cuento en orden.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Normas y signos de seguridad en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a encontrar en la escuela las señales de salida, peligro y zona segura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre normas y signos de seguridad en la familia, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos señales de seguridad para el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué señal veremos camino a casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las normas de seguridad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce signos de seguridad de su entorno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora señales de seguridad para el aula.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Sonidos de palabras sencillas y conteo de silabas oralmente'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a dar palmadas por cada sílaba de nuestro nombre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos de las palabras y cuántas sílabas tienen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Contamos con palmadas las sílabas de palabras y pintamos un cuadro por cada una.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra tuvo más sílabas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con interés en juegos de sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce las sílabas de palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Cuenta oralmente las sílabas de palabras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Trazos propios representando diversas situaciones, cuentos, entre otros, como cualidad única y personal'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos un cuento y lo dibujamos a nuestra manera con trazos propios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo cada dibujo es único y especial.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Exponemos nuestros dibujos en la galería del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué parte del cuento dibujamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora sus trazos y los de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que sus trazos representan situaciones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa un cuento con trazos propios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Los seres vivos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Salimos al patio con lupas a buscar seres vivos como hormigas, plantas y gusanos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Escuchamos el cuento de la oruga investigadora y conversamos qué necesitan los seres vivos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una oruga con tapas o círculos de papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué ser vivo encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cuida a los seres vivos de su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce seres vivos y sus necesidades.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una oruga con material reciclado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Aprendamos la vocal “O – o”'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a buscar objetos que empiezan con «o»: oso, oveja, ojo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos con la historia de Oscar sobre la vocal «o».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Trazamos la vocal «O - o» con semillas y en papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabras con «o» encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por conocer las letras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la vocal «o» en palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Traza la vocal «o» con distintos materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Elaboramos nuestro instrumento musical'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Exploramos sonidos con objetos de casa: latas, botellas, semillas y cajas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos sobre la música que nos gusta y los instrumentos que conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Construimos un instrumento musical con materiales reciclados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Tocamos nuestro instrumento y contamos cómo lo hicimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta creando y tocando instrumentos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce materiales que producen sonidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Construye un instrumento musical sencillo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Expresión corporal y rítmica acordes a músicas del nuestro contexto local y nacional, no estereotipadas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Bailamos libremente músicas de nuestro país con movimientos que todos podemos hacer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los ritmos de la música local y nacional.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo una danza corta para presentar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué música nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con alegría en la expresión rítmica.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce ritmos de la música local y nacional.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se expresa con movimientos rítmicos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Medios de comunicación de nuestro entorno social, su uso e impacto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a comunicarnos con un teléfono de vasos y lana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre la radio, la televisión, el teléfono y cómo los usamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una radio o un televisor con una caja y presentamos una noticia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cuánto tiempo vemos la televisión y qué es bueno ver.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Usa con responsabilidad los medios de comunicación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce medios de comunicación de su entorno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un medio de comunicación con material reciclado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Medios de transportes y su importancia en la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a ser medios de transporte: autos, bicicletas, botes y aviones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los medios de transporte de la comunidad y para qué sirven.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un medio de transporte con cajas o tapas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo llegamos a la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los medios de transporte de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce medios de transporte y su utilidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un medio de transporte con material reciclado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Normas de seguridad y precauciones ante situaciones de peligro en el contexto familiar, escolar y comunitario'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a identificar en láminas situaciones de peligro en la casa, la escuela y la calle.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las precauciones que tomamos para no lastimarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos tarjetas de «Peligro» y «Seguro» para clasificar situaciones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué precaución tomaremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Actúa con precaución ante situaciones de peligro.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce normas de seguridad ante el peligro.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Clasifica situaciones de peligro y de seguridad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Seguridad vial y peatonal en el entorno social'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos en el patio a ser peatones y conductores en una calle dibujada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre la seguridad vial: la acera, el paso de cebra y el semáforo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un paso de cebra con papel para el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo cruzaremos la calle con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las normas de seguridad vial.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce normas básicas de seguridad vial.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa normas de seguridad vial en el juego.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Vocalización en el canto, expresión de danzas con instrumentos musicales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos una canción y la acompañamos con una danza e instrumentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo vocalizar bien al cantar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Preparamos en grupo una presentación de canto y danza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos al presentarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta del canto y la danza con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la vocalización en el canto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta y danza con instrumentos musicales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Aprendemos la vocal “U –u”'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a buscar objetos que empiezan con «u»: uva, uña, uno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos con la historia de Urías sobre la vocal «u».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Trazamos la vocal «U - u» con plastilina y en papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabras con «u» encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por conocer las letras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la vocal «u» en palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Traza la vocal «u» con distintos materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Canciones de creación propia que promuevan el respeto e igualdad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Inventamos en grupo una canción corta sobre el respeto entre todos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo las canciones nos enseñan a tratarnos por igual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Cantamos nuestra canción con gestos y la grabamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué mensaje tiene nuestra canción.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Promueve el respeto y la igualdad en sus canciones.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce mensajes de respeto en las canciones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea una canción corta con sus compañeros.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Instrumentos musical elaborado de manera sencilla con materiales del contexto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Exploramos materiales de la comunidad (semillas, cañas, calabazas) y sus sonidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los instrumentos que hacen en nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un instrumento sencillo con material del contexto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Tocamos nuestro instrumento en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los materiales de su contexto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce materiales del contexto para hacer instrumentos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un instrumento musical con materiales del contexto.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Manifestaciones culturales y artísticas en la familia y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos tejidos, cerámicas y danzas de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las manifestaciones culturales de la familia y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una manifestación artística sencilla, como un tejido de papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué manifestación cultural hay en nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las manifestaciones culturales de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce manifestaciones culturales y artísticas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una manifestación artística sencilla.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Percepción visual de formas básicas (figura-fondo)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a encontrar figuras escondidas en láminas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo distinguir una figura del fondo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Coloreamos solo las figuras que encontramos en una lámina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cuántas figuras encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera al buscar figuras escondidas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas básicas sobre un fondo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica figuras escondidas en una lámina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Pintura, dibujo transmitidas de generación en generación en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos pinturas y dibujos que hace la familia y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los dibujos que aprendimos de nuestros abuelos y padres.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un diseño que nos enseñó alguien de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos quién nos enseñó ese diseño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las expresiones artísticas de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce pinturas y dibujos transmitidos en la familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Pinta un diseño aprendido en la familia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Transformación de materiales y objetos para la expresión plástica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Exploramos cómo cambian papeles, cajas y botellas al cortarlos, doblarlos o pintarlos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo transformar objetos para crear algo nuevo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Transformamos una caja o botella en un juguete o adorno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestra creación al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta creando con materiales reutilizados.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que los materiales se pueden transformar.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Transforma un objeto en una creación plástica.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Recordemos las vocales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a decir el nombre de imágenes y reconocer las vocales que tienen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Recordamos las cinco vocales con canciones y gestos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Coloreamos las vocales que encontramos en los nombres de las imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué vocal nos gusta más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con interés en juegos con vocales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce las vocales en palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica las vocales en nombres de imágenes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Animales escondidos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a adivinar animales por su silueta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo se llaman esos animales y qué comen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Unimos siluetas con sus animales y las coloreamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué animal fue más difícil de adivinar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra curiosidad por los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce animales por su silueta.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Relaciona siluetas con animales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Jugamos a las carreras'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a las carreras imitando animales que corren, reptan, saltan y vuelan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos sobre cómo se mueven los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Organizamos una carrera de animales en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué animal nos gustó imitar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las reglas del juego.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de desplazamiento de los animales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Imita los movimientos de los animales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Coordinación de movimientos alternando manos y pies, con ritmo y compás'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a tocar palmas y dar pasos alternando manos y pies al ritmo de la música.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo seguir el ritmo y el compás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo una secuencia de palmas y pasos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué movimiento nos costó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera al coordinar sus movimientos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el ritmo y el compás.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Coordina movimientos de manos y pies con ritmo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Desplazamientos con cambios de dirección: adelante, atrás, a un lado al otro'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a movernos adelante, atrás y a los lados según una señal.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los cambios de dirección y cómo hacerlos sin chocar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Recorremos un camino con flechas y cambios de dirección.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos hacia qué dirección nos movimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta el espacio de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce direcciones de desplazamiento.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se desplaza cambiando de dirección.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Expresión corporal, el desarrollo motriz y auditivo en relación con ritmos y melodías musicales de nuestra…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Nos movemos al ritmo de melodías de nuestra cultura y escuchamos sus instrumentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo la música nos invita a mover el cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos movimientos propios para una melodía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué melodía nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de la música de su cultura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce melodías de su cultura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa con el cuerpo ritmos y melodías.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Expresión de movimientos como'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a saltar con los dos pies, con un pie y combinando manos y pies.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los distintos saltos que podemos hacer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Recorremos un circuito de saltos en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué salto nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera en las actividades de movimiento.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce distintos tipos de saltos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza saltos combinando manos y pies.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Formas de equilibrio variando posiciones y movimientos, transportando objetos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Caminamos llevando objetos sobre la cabeza o en las manos sin dejarlos caer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo mantener el equilibrio al cambiar de posición.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Recorremos un circuito de equilibrio con objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos ayudó a no dejar caer el objeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera al mantener el equilibrio.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce posiciones de equilibrio.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Mantiene el equilibrio transportando objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Medios de comunicación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a comunicarnos por radio, teléfono y carta con material del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los medios de comunicación que conocemos y cómo los usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una carta o un teléfono de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué medio de comunicación usamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Usa los medios de comunicación con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los medios de comunicación más conocidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un medio de comunicación de juguete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'El libro es un medio de comunicación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Visitamos el rincón de lectura y elegimos un libro para mirar y contar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Escuchamos la poesía «Mi amigo libro» y conversamos sobre los libros que conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un pequeño libro con dibujos sobre un tema que nos guste.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué libro nos leen en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cuida los libros del aula.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el libro como medio de comunicación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un pequeño libro con dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Nuestra identidad cultural'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos artesanías, tejidos y cerámicas y adivinamos de qué están hechos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos sobre quiénes hacen estos trabajos y qué dicen de nuestra identidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Relacionamos artesanías con sus materiales y elaboramos una sencilla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué artesanía hay en nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora su identidad cultural.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce artesanías de su identidad cultural.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una artesanía sencilla.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Medios de transporte'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a clasificar medios de transporte de tierra, agua y aire.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los medios de transporte de la comunidad y para qué sirven.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Remarcamos y coloreamos los medios de transporte que usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué medio de transporte usa nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los medios de transporte de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Clasifica medios de transporte por el medio en que se desplazan.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Clasifica medios de transporte de tierra, agua y aire.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'El trayecto de los medios de transporte'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a recorrer en el patio el camino de la casa a la escuela en un bus de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo nos trasladamos de la casa a la escuela y a otros lugares.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos el trayecto que hacemos y el transporte que usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cuánto tardamos en llegar a la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra cuidado al trasladarse.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce trayectos que realiza en medios de transporte.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa el trayecto de su casa a la escuela.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Las señales de tránsito'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos al semáforo: caminamos con verde, esperamos con amarillo y paramos con rojo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre para qué sirve el semáforo y otras señales de tránsito.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un semáforo y señales de tránsito con cartón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué señal vimos de camino a casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las señales de tránsito.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce señales de tránsito y los colores del semáforo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un semáforo con cartón.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Nos desplazamos en diferentes direcciones'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Caminamos en distintas direcciones siguiendo consignas en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre hacia dónde caminamos cuando vamos al parque o a la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Seguimos un mapa sencillo con flechas en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos hacia dónde nos gusta caminar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta a sus compañeros al desplazarse.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce direcciones al desplazarse.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se desplaza en diferentes direcciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Expresión oral, gestual y corporal de pensamientos, emociones, sentimientos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a expresar con palabras, gestos y movimientos lo que pensamos y sentimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo comunicar emociones, necesidades y temores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dramatizamos en grupos situaciones donde expresamos lo que sentimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sentimos hoy y qué necesitamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las emociones de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas orales, gestuales y corporales de expresión.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa pensamientos y emociones con el cuerpo y la palabra.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Expresiones comunicativas a partir de diálogos, cuentos, poesías, adivinanzas, rimas, canciones'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos con adivinanzas, rimas y canciones en ronda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Escuchamos cuentos y poesías y conversamos sobre ellos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Inventamos en grupo un diálogo o una rima corta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué rima o canción aprendimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de las expresiones comunicativas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce cuentos, poesías, rimas y adivinanzas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Participa en diálogos, rimas y canciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Familia y comunidad, como forma de complementariedad y reciprocidad con la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «Ayudamos en la comunidad»: por turnos hacemos una tarea para todo el curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo la familia y la comunidad se ayudan mutuamente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos a nuestra familia ayudando en la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo ayudamos a la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Practica la ayuda mutua en su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la complementariedad entre familia y comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa la ayuda mutua en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Manifestaciones del lenguaje en la familia y escuela'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a decir cómo se nombran las cosas en la familia y en la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las palabras, lenguas y formas de hablar de nuestras familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un mural con palabras de nuestras familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos una palabra que usamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las formas de hablar de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce manifestaciones del lenguaje en la familia y la escuela.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Participa en un mural de palabras de las familias.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Representaciones gráficas a través de materiales y recursos propios de su entorno como cualidad única y…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Pintamos con hojas, tierra, flores y otros materiales de nuestro entorno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que representamos y cómo cada obra es única.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una obra con materiales naturales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestra obra al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora sus creaciones y las de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce materiales de su entorno para representar ideas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea representaciones gráficas con materiales del entorno.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Sonidos de la naturaleza, del ambiente y de objetos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos con los ojos cerrados sonidos de la naturaleza, del ambiente y de objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre de dónde viene cada sonido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Jugamos a producir sonidos con objetos y adivinarlos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención los sonidos de su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia sonidos de la naturaleza, del ambiente y de objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce e identifica sonidos de objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Sonidos iniciales en palabras sencillas (conciencia fonológica)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «El tren de los sonidos»: subimos al tren si nuestra palabra empieza con el sonido elegido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre el primer sonido de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Agrupamos imágenes por su sonido inicial.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra empieza como nuestro nombre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos de sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el sonido inicial de palabras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Agrupa palabras por su sonido inicial.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Nos saludamos y nos despedimos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Practicamos saludos y despedidas al llegar a la escuela y a la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre por qué es importante saludar y despedirse.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dramatizamos con títeres situaciones de saludo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo saludamos a la familia hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Saluda y se despide con cortesía.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce saludos y despedidas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Practica saludos y despedidas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Jugando con las palabras'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos con palabras de alimentos y del cuidado del cuerpo en rimas sencillas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo cuidamos el cuerpo y qué alimentos saludables comemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Inventamos rimas con nombres de alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué alimento saludable comimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta jugando con las palabras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce palabras relacionadas con el cuidado del cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea rimas sencillas con palabras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Descripción oral de objetos, imágenes, lugares, situaciones y hechos de su vida cotidiana'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Describimos un objeto o una imagen sin decir su nombre para que los compañeros adivinen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo describir lugares y hechos de la vida diaria.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Describimos nuestra casa o nuestro lugar favorito con ayuda de un dibujo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué describimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con respeto las descripciones de otros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce características de objetos y lugares.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Describe oralmente objetos y situaciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Discriminación auditiva de diferentes sonidos (graves y agudos)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a levantar las manos con sonidos agudos y agacharnos con sonidos graves.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre sonidos graves y agudos de instrumentos y voces.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Producimos sonidos graves y agudos con botellas con agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido fue grave y cuál agudo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención los sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia sonidos graves y agudos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce sonidos graves y agudos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Espacios físicos de riesgo en la escuela, familia y comunidad; la importancia de no exponerse a situaciones…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recorremos la escuela identificando lugares de riesgo como gradas, enchufes o la cocina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre por qué no debemos exponernos a lugares peligrosos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un mapa del aula con los lugares seguros y de riesgo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué lugar de riesgo hay en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Actúa con precaución en lugares de riesgo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce espacios de riesgo en la escuela y la casa.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Señala lugares de riesgo en un mapa sencillo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Expresión y organización de ideas para una comunicación asertiva'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a presentarnos, saludar, pedir y agradecer en distintas situaciones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo organizar nuestras ideas para comunicarnos con respeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dramatizamos en parejas una conversación con respeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo pedimos algo hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Se comunica con respeto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de comunicación asertiva.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa sus ideas de forma organizada y respetuosa.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Rondas infantiles, cantos que promueva los valores de respeto, igualdad y no discriminación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos y bailamos rondas que hablan de respeto e igualdad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los valores que nos enseñan las rondas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Aprendemos una ronda nueva y la enseñamos a otro curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué valor aprendimos con la ronda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Practica el respeto y la igualdad en el juego.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce valores en rondas y cantos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta y baila rondas con sus compañeros.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Sonidos y movimientos de cuerpo propias de las culturas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos músicas de distintas culturas y nos movemos como se baila en cada una.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos e instrumentos propios de cada cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Preparamos un baile de una cultura de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué baile nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora la música y los bailes de distintas culturas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sonidos y movimientos de distintas culturas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Baila al ritmo de músicas de distintas culturas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Sonidos de la naturaleza, ambiente y objetos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos instrumentos musicales y sonidos del entorno y los diferenciamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué instrumento toca la niña de la lámina y de dónde vienen otros sonidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Jugamos a adivinar sonidos con los ojos vendados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido reconocimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención los sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia sonidos de la naturaleza, el ambiente y los objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica sonidos de su entorno.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Los colores primarios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Buscamos objetos rojos, amarillos y azules en el aula y los agrupamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los colores primarios que vemos a nuestro alrededor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un dibujo usando los colores primarios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué objeto de cada color encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta explorando los colores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los colores primarios.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Clasifica objetos por sus colores primarios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Nos cuidamos en el lugar donde estamos para no estar en peligro'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Practicamos frases de seguridad como «Miro bien a todos lados para cruzar la calle».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo cuidarnos en el lugar donde estamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dramatizamos situaciones de cuidado en la calle y en la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos cuidaremos camino a casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Actúa con precaución para no estar en peligro.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de cuidarse en distintos lugares.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Practica acciones de autocuidado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Actividades productivas en la familia y la comunidad en igualdad de oportunidades entre hombres y mujeres'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Representamos jugando oficios de la comunidad que hacen mujeres y hombres por igual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las actividades productivas de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos con plastilina productos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos en qué trabajan nuestras familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora el trabajo de mujeres y hombres.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce actividades productivas de la familia y la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora productos de la comunidad con plastilina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Colores y sus combinaciones plasmados en diferentes expresiones artísticas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Mezclamos pinturas y creamos nuevos colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los colores en las pinturas y tejidos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una pintura con colores combinados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué color creamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de la expresión artística.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce combinaciones de colores.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea una obra combinando colores.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Expresión corporal rítmica mediante juegos y movimientos corporales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a congelarnos y movernos al ritmo de la música.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo el cuerpo sigue el ritmo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo una secuencia de movimientos rítmicos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué movimiento nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos de movimiento.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el ritmo en la música.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se expresa con movimientos rítmicos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Expresión rítmica a través de su cuerpo (canciones, danzas, rondas entre otros)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos, bailamos y hacemos rondas siguiendo el ritmo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las danzas y canciones que conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Preparamos una danza corta para presentar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué canción bailaremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con alegría en danzas y rondas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce canciones, danzas y rondas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se expresa rítmicamente con su cuerpo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Expresiones creativas a partir de diversos trazos, líneas, formas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Trazamos líneas rectas, curvas y onduladas con tiza, pintura y lana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las formas y figuras que podemos crear con líneas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos un dibujo combinando líneas y formas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestro dibujo y decimos qué líneas usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora sus creaciones.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce trazos, líneas y formas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea composiciones con trazos, líneas y formas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Los derechos y deberes de la niña y el niño en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a clasificar tarjetas de derechos y deberes en la familia, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los derechos que tenemos y los deberes que cumplimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cartel con derechos y deberes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué deber cumplimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cumple sus deberes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sus derechos y deberes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un cartel de derechos y deberes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Técnicas plásticas para crear y representar nuestro entorno (pintado, rasgado, collage, recorte, modelado'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Exploramos pintar, rasgar, recortar, pegar y modelar con distintos materiales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las técnicas que usamos para representar nuestro entorno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un paisaje de la comunidad combinando técnicas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestro paisaje al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta creando con distintas técnicas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce técnicas plásticas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa su entorno con diversas técnicas plásticas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Sonidos que se esconden en las palabras'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a decir el sonido inicial de los objetos del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos que se esconden al inicio de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Agrupamos objetos con el mismo sonido inicial.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido descubrimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa en juegos de sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sonidos iniciales de las palabras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica el sonido inicial de palabras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Jugamos a dar palmadas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a dar palmadas por cada sílaba de los nombres de imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cuántos sonidos tienen las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un cuadro por cada palmada y escribimos la cantidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra tuvo más palmadas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con palabras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce las sílabas de las palabras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Cuenta sílabas con palmadas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Mis emociones'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos imágenes y decimos qué emoción siente cada niña o niño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos con la maestra o el maestro sobre por qué sentimos alegría, tristeza o enojo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un termómetro de emociones con caritas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Expresa sus emociones con respeto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce emociones en sí mismo y en otros.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un termómetro de emociones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Colores de la naturaleza aplicados en las actividades cotidianas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Buscamos en el patio hojas, flores y tierra de distintos colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los colores de la naturaleza y dónde los usamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos con tintes naturales de remolacha, café o hojas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué color natural nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los colores de la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce colores de la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Pinta con tintes naturales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Coordinación de movimientos y desplazamiento corporal a partir de distintos juegos tradicionales propios del c'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos juegos tradicionales de nuestra comunidad como la soga, el trompo o la rayuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los movimientos que hacemos en cada juego.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Enseñamos al curso un juego tradicional de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué juego nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las reglas de los juegos tradicionales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce juegos tradicionales de su contexto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Coordina movimientos en juegos tradicionales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Coordinación de patrones de movimiento básicos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recorremos un circuito de reptar, gatear, saltar, correr, lanzar, patear y atrapar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los movimientos básicos de nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo un circuito nuevo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué movimiento nos costó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera en las actividades de movimiento.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce patrones de movimiento básicos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza patrones de movimiento básicos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Espacio corporal personal (kinesfera) y el de las/los demás; reconocimiento y respeto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a movernos con los brazos extendidos sin tocar a los demás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre nuestro espacio personal y el de los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos un círculo alrededor de nuestra silueta como nuestro espacio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo respetamos el espacio de los demás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta el espacio personal de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce su espacio personal y el de los demás.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se desplaza respetando el espacio de los demás.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Medidas antropométrica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Nos medimos la estatura y el brazo con lana y comparamos con los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo crece nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Registramos nuestra estatura en una tira de papel decorada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cuánto hemos crecido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por el crecimiento de su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce medidas de su cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Registra su estatura en una tira de papel.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Técnicas de meditación, relajación y concentración para liberar el estrés'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Practicamos respirar despacio, cerrar los ojos y escuchar música suave.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo relajarnos y concentrarnos cuando estamos nerviosos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un frasco de la calma con agua y purpurina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos después de relajarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra calma y autocontrol.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce técnicas de relajación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Practica ejercicios de relajación y respiración.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Juntos aprendemos adivinanzas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos adivinanzas de verduras y adivinamos con las verduras reales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las verduras que comemos para tener una vida saludable.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Inventamos una adivinanza de una verdura en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué verdura comeremos esta semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de las adivinanzas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce verduras por sus características.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea una adivinanza sencilla.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Mis derechos y deberes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos imágenes de salud, educación, juego y familia y decimos qué derecho muestran.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Describimos las imágenes y conversamos sobre los deberes de ayudar en el hogar y cuidar el ambiente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cartel de derechos y deberes con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué derecho es importante para nosotros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cumple sus deberes y respeta los derechos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sus derechos y deberes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un cartel con derechos y deberes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Actividades productivas en la familia y la comunidad en igualdad de'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Aprendemos adivinanzas sobre los trabajos de la comunidad y las representamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las actividades productivas que hacen mujeres y hombres por igual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos el trabajo de alguien de nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos en qué trabaja nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora el trabajo de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce actividades productivas de la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa un trabajo de la comunidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Lectura descriptiva del entorno y su uso cotidiano en la comunicación familiar y comunitaria'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Salimos a observar el entorno de la escuela y leemos juntos letreros, colores y señales que vemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo «leemos» lo que nos rodea para comunicarnos en la familia y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un mural con lo que leímos en el recorrido: letreros, logos y señales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué letrero reconocemos camino a casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por leer su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce mensajes de su entorno en letreros y señales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Describe oralmente lo que observa en su entorno.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Lenguaje oral y aproximación al lenguaje escrito desde sus propias formas de lectura y escritura'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «leer» un cuento a nuestra manera mirando las imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo leemos y escribimos con nuestras propias formas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Escribimos a nuestra manera el título de nuestro cuento favorito.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Leemos nuestro escrito al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra seguridad al leer y escribir a su manera.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que la escritura comunica mensajes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Lee y escribe con sus propias formas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Realidad histórica y social a partir de experiencias y vivencias locales y nacionales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos a un familiar contar cómo era la comunidad antes y lo comparamos con ahora.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre hechos de nuestra comunidad y del país a partir de nuestras vivencias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos cómo era antes y cómo es ahora nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué cambió en nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora la historia de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce hechos históricos y sociales de su contexto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa cambios de su comunidad en dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Representaciones gráficas y producción de mensajes en situaciones comunicativas mediante garabatos, dibujos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a mandar mensajes con garabatos y dibujos a un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que quisimos comunicar con nuestros dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una invitación con dibujos y garabatos para la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué dice nuestra invitación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra seguridad al producir mensajes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que los dibujos y garabatos comunican mensajes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce mensajes con garabatos y dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Sonidos iniciales en palabras sencillas (conciencia fonológica)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos al «Veo veo» con el sonido inicial de los objetos del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre el primer sonido de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Agrupamos imágenes por su sonido inicial.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra empieza como nuestro nombre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el sonido inicial de palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Agrupa palabras por su sonido inicial.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Uso del lenguaje oral en conversaciones incorporando palabras nuevas a su vocabulario'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «La palabra del día»: aprendemos una palabra nueva y la usamos en una frase.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre palabras nuevas que escuchamos en cuentos y conversaciones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cofre de palabras nuevas con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra nueva usamos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención en las conversaciones.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Incorpora palabras nuevas a su vocabulario.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Usa palabras nuevas en conversaciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Mi familia, mi mayor riqueza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a presentar a nuestra familia con muñecos o fotografías.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre quiénes viven en casa y qué actividades hacemos en familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un portarretrato de nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos gusta hacer en familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra cariño por su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce a los miembros de su familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un portarretrato de su familia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Comprendemos el pictograma'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recordamos el cuento «La familia de Omar» con sus imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Respondemos preguntas sobre la familia de Omar y lo que hace con su hermanita.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos la parte del cuento que más nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos el cuento a un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención los cuentos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Comprende el mensaje de un pictograma.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Responde preguntas sobre un pictograma.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Sonidos iniciales en las palabras'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a nombrar objetos del aula y decir con qué sonido empiezan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos iniciales de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos tarjetas con dibujos agrupados por sonido inicial.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con palabras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sonidos iniciales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica el sonido inicial de palabras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Actividades de la familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a imitar las actividades de la familia: cocinar, lavar, barrer, cuidar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre quién hace cada tarea en casa y cómo todos ayudamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cuadro con dibujos de las actividades de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos con qué tarea ayudaremos esta semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Colabora en las actividades de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce actividades de la familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un cuadro de actividades familiares.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Jugamos a contar los sonidos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Damos palmadas por cada sílaba de los nombres de imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cuántas partes tienen las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un cuadro por cada sílaba.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra tuvo más sílabas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con interés en los juegos de sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la cantidad de sílabas en palabras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Cuenta sílabas con palmadas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Conformación de las familias, sus actividades y roles de género no estereotipados'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a la familia con papeles que intercambiamos niñas y niños.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las distintas formas de familia y cómo todos comparten las tareas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos a nuestra familia compartiendo una actividad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué hacemos juntos en familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las distintas formas de familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la conformación y actividades de las familias.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa a su familia compartiendo tareas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Espacios comunitarios (plazas, parques y otros) y prácticas de cuidado a la propiedad común'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Visitamos o recorremos en imágenes la plaza y el parque de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo cuidar lo que es de todos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos carteles para cuidar la plaza y el parque.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué espacio común usamos con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cuida los espacios comunes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce espacios comunitarios y su cuidado.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora carteles para cuidar espacios comunes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Palabras cortas y largas (contar silabas oralmente)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a decir palabras y dar saltos por cada sílaba.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre palabras cortas y largas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Clasificamos imágenes en palabras cortas y largas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cuál fue la palabra más larga.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con palabras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia palabras cortas y largas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Cuenta oralmente las sílabas de las palabras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Personajes históricos notables en el contexto local y nacional'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos historias de personajes notables de la comunidad y del país.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que hicieron y por qué los recordamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un títere de un personaje histórico.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué personaje nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora a los personajes de la historia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce personajes históricos de su contexto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un títere de un personaje histórico.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Ritmos musicales como expresión de la cultura nacional'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Bailamos ritmos de distintas regiones de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los ritmos de nuestra cultura nacional.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Preparamos un baile para presentar al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué ritmo nos gustó bailar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora la música de su país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce ritmos musicales de Bolivia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Baila ritmos de la cultura nacional.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Sucesos históricos y culturales del contexto local y nacional'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos un relato de un suceso de la comunidad o del país y lo dramatizamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sucesos históricos y culturales que celebramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos la celebración de un suceso importante.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo lo celebramos con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los sucesos de su comunidad y país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sucesos históricos y culturales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa un suceso en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Espacios de nuestra comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Salimos de paseo por la comunidad y observamos sus espacios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre por qué es importante conocer nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un mapa sencillo de los lugares que visitamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué lugar de la comunidad nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los espacios de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce espacios de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un mapa sencillo de su comunidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Sonidos que se esconden en las palabras'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a descubrir el sonido inicial de los objetos del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos escondidos al inicio de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Agrupamos objetos por el sonido con que empiezan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido descubrimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa en juegos de sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sonidos iniciales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica el sonido inicial de palabras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Colores secundarios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Mezclamos pinturas primarias para obtener verde, naranja y violeta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre frutas, verduras y objetos de colores secundarios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un dibujo con los colores que obtuvimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué colores mezclamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta experimentando con colores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los colores secundarios.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Obtiene colores secundarios mezclando primarios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Artesanía y escultura para transmitir mensajes en relación con su contexto, utilizando diversos materiales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Modelamos figuras con arcilla, plastilina y material reciclado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué mensaje quiere dar nuestra escultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una escultura sencilla sobre nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestra escultura y su mensaje.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora sus creaciones artísticas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la artesanía y la escultura como formas de expresión.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una escultura sencilla.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Audición y diferenciación de sonidos agradables y desagradables (melodía y ruido)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos una melodía suave y un ruido fuerte y mostramos cómo nos sentimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre la diferencia entre melodía y ruido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Clasificamos sonidos en agradables y desagradables.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido nos gusta escuchar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cuida el ambiente evitando ruidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia melodías de ruidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Clasifica sonidos agradables y desagradables.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Canciones y rondas infantiles de la cultura'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos y bailamos rondas infantiles de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las rondas que cantaban nuestros padres.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Aprendemos una ronda nueva de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué ronda enseñaremos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con alegría en las rondas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce canciones y rondas de su cultura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta rondas con sus compañeros.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Estado Plurinacional de Bolivia (símbolos, lenguas, costumbres, territorio y otros)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos la bandera, la wiphala, el escudo y trajes de distintas culturas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los símbolos, lenguas, costumbres y territorio del Estado Plurinacional.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una bandera o una wiphala con papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos gusta de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora la diversidad de su país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce símbolos y culturas del Estado Plurinacional.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un símbolo patrio con papel.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Expresiones artísticas a través del dibujo, pintura, collage y otros de manera natural y creativa'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Dibujamos, pintamos y hacemos collage libremente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las técnicas que usamos y lo que expresamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una obra creativa con la técnica que elegimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestra obra al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora sus creaciones y las de los demás.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el dibujo, la pintura y el collage.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea una obra con distintas técnicas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Vocalización, entonación y respiración'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a soplar burbujas y luego cantamos con buena respiración.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo respirar y pronunciar al cantar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Practicamos una canción con buena entonación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos ayudó a cantar mejor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con entusiasmo en el canto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la importancia de la respiración al cantar.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta con buena vocalización y entonación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Sonidos escondidos en las palabras'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a descubrir los sonidos en palabras como agua, tierra, aire y fuego.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos que forman las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Formamos palabras con letras móviles con ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra formamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con palabras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sonidos dentro de las palabras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica sonidos en palabras sencillas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Actividades físicas coordinadas: movimientos de equilibrio, dirección, velocidad y control corporal'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recorremos un circuito con equilibrio, cambios de dirección y velocidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo controlar nuestro cuerpo al movernos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo un circuito nuevo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué parte del circuito nos costó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera en las actividades físicas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el equilibrio, la dirección y la velocidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza actividades físicas coordinadas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Expresiones plásticas y visuales como parte de la identidad cultural de la familia y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos tejidos, cerámicas y pinturas de la familia y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que nos dicen de nuestra identidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un diseño inspirado en nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos quién en la familia hace artesanías.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las expresiones de su identidad cultural.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce expresiones plásticas de su cultura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un diseño inspirado en su cultura.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Juegos tradicionales del contexto que ayudan al desarrollo de la coordinación corporal y ritmo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos juegos tradicionales como la soga, el tunkuña o la ronda del gato.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo estos juegos nos ayudan a coordinar el cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Enseñamos un juego tradicional al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué juego jugaremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las reglas del juego.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce juegos tradicionales de su contexto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Participa en juegos tradicionales con coordinación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Movimientos del cuerpo en distintas velocidades (lento, rápido)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a movernos lento como tortuga y rápido como conejo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las velocidades del movimiento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos una secuencia de movimientos lentos y rápidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué velocidad nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos de movimiento.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia movimientos lentos y rápidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza movimientos a distintas velocidades.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Movimientos rítmicos en actividades variadas de coordinación a nivel ojo-mano y ojo-pie'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a lanzar y atrapar pelotas y a patear al ritmo de la música.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo coordinamos ojos, manos y pies.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Recorremos un circuito de lanzar, atrapar y patear.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué movimiento mejoramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera en las actividades de coordinación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la coordinación ojo-mano y ojo-pie.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza movimientos rítmicos coordinados.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Movimientos, coordinación, ritmos y actividades familiares y escolares a partir del juego comunitario'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos un juego comunitario en el que todos participan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los juegos que hacemos en la familia y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Organizamos en grupo un juego comunitario.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos al jugar juntos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con respeto en los juegos comunitarios.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce juegos de la familia y la escuela.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Coordina movimientos en juegos comunitarios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Conciencia silábica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Pronunciamos el nombre de imágenes y damos palmadas por cada sílaba.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las sílabas de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un cuadro por cada sílaba.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra tenía más sílabas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con palabras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sílabas en las palabras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Cuenta sílabas con palmadas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Comprensión de textos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a las pistas para adivinar elementos de la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las pistas que nos ayudaron a adivinar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Inventamos pistas para que los compañeros adivinen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué adivinamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención las pistas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Comprende textos sencillos a partir de pistas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea pistas para adivinar.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Aprendemos la historia de Bolivia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos un relato sobre el 6 de agosto y la independencia de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre la historia de nuestro país y su nombre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una escarapela y desfilamos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué aprendimos de la historia de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora la historia de su país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce hechos de la historia de Bolivia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una escarapela.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Nuestra identidad cultural'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos la historia de los personajes del texto y conversamos sobre nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que nos hace orgullosos de ser bolivianos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos algo que representa nuestra identidad cultural.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos gusta de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora su identidad cultural.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce elementos de su identidad cultural.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa su identidad en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Nuestros símbolos patrios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos los símbolos patrios y jugamos a reconocerlos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que representan los símbolos patrios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un collage con los símbolos patrios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué símbolo patrio nos gusta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta los símbolos patrios.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los símbolos patrios.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un collage de los símbolos patrios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Creación espontánea de diversos tipos de textos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Inventamos en grupo una canción, un cuento corto o una adivinanza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los textos que podemos crear.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos un cuento corto con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos nuestro cuento a la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora sus creaciones.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce tipos de textos: canciones, cuentos y adivinanzas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea textos sencillos de forma espontánea.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Expresión de ideas, emociones, sentimientos, placeres y displaceres'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a decir qué nos gusta y qué no nos gusta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo expresar ideas y emociones con respeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cartel de «Me gusta» y «No me gusta» con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos gustó hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta los gustos de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sus emociones y preferencias.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa sus ideas y emociones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Lectura y comprensión de textos a partir de imágenes: cuentos, canciones, pictogramas, leyendas y otros'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Leemos cuentos, canciones y pictogramas a partir de sus imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que entendimos de las imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos el final de un cuento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos el cuento a un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por la lectura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Comprende textos a partir de imágenes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Lee imágenes de cuentos y pictogramas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Lenguaje escrito y su uso en situaciones cotidianas de la familia y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Buscamos dónde se escribe en la casa y la comunidad: listas, carteles, etiquetas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre para qué sirve la escritura en la vida diaria.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Escribimos a nuestra manera una lista de compras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos para qué usamos la escritura en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por la escritura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce usos de la escritura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce escritos en situaciones cotidianas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Normas viales y señales de seguridad en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a respetar las señales de tránsito en una calle dibujada en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre normas viales y señales de seguridad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos señales de tránsito con cartón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué señal veremos camino a casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las normas viales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce normas viales y señales de seguridad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora señales de tránsito.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Representaciones gráficas de escrituras propias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escribimos a nuestra manera nuestro nombre y una palabra que nos guste.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre nuestras propias formas de escribir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una tarjeta con nuestra escritura propia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Leemos nuestra tarjeta al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra seguridad al escribir.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que su escritura representa mensajes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce escritos propios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Sonidos iniciales y finales en diversas palabras (conciencia fonológica)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a descubrir con qué sonido empiezan y terminan las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos iniciales y finales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Agrupamos imágenes que terminan igual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabras riman.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sonidos iniciales y finales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Agrupa palabras por sus sonidos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Discriminación auditiva'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos con rimas sencillas y encontramos palabras que suenan igual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué son las rimas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Encerramos los dibujos que riman.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos una rima a la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de las rimas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce rimas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica palabras que riman.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Conciencia fonológica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos el sonido inicial de los nombres de dibujos y los relacionamos con las vocales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las vocales con las que empiezan las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Unimos dibujos con la vocal inicial.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué vocal encontramos más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa en juegos de sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce vocales iniciales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Relaciona palabras con su vocal inicial.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Canto e instrumentos musicales como expresión cultural'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos canciones de nuestra cultura acompañados de instrumentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los instrumentos de nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Preparamos una presentación de canto con instrumentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué instrumento tocamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora la música de su cultura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce instrumentos musicales de su cultura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta acompañado de instrumentos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Cuidado y precaución ante situaciones de riesgo y accidentes en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a identificar situaciones de riesgo en láminas y decir qué hacer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo prevenir accidentes en la familia, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cartel de prevención de accidentes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué precaución tomaremos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Actúa con precaución.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce situaciones de riesgo y accidentes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un cartel de prevención.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Elaboración de instrumentos con materiales reciclados y del contexto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Exploramos los sonidos de botellas, latas, semillas y cañas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué materiales sirven para hacer instrumentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un instrumento con material reciclado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Tocamos nuestro instrumento en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora el uso de materiales reciclados.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce materiales para hacer instrumentos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un instrumento musical.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Medios de comunicación y su importancia en el entorno social'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a ser locutores de radio y presentadores de noticias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre la importancia de los medios de comunicación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un micrófono y presentamos una noticia del curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué medio usamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Usa con responsabilidad los medios de comunicación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce medios de comunicación y su importancia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Presenta una noticia con un micrófono de juguete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Ritmos musicales, locales y nacionales, expresados con el cuerpo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Bailamos ritmos locales y nacionales con todo el cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los ritmos de nuestra región.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos movimientos para una música local.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué ritmo nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de la música de su región.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce ritmos locales y nacionales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa ritmos musicales con su cuerpo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Expresión de ideas y pensamientos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a decir lo que nos da miedo y lo que nos gusta hacer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo expresar ideas y pensamientos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos algo que nos gusta y algo que nos da miedo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos ayuda cuando tenemos miedo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con respeto a sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sus ideas y pensamientos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa sus ideas oralmente y con dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Sonidos iniciales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Mencionamos el nombre de imágenes: manzana, muñeca, luna, mono, mano, pan, mesa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos iniciales de cada palabra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Agrupamos las imágenes que empiezan con el mismo sonido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido se repite más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos de sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sonidos iniciales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Agrupa palabras por su sonido inicial.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Creaciones melódicas y rítmicas simples'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Inventamos melodías sencillas con la voz y ritmos con palmas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo crear música.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo una melodía corta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestra melodía al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora sus creaciones musicales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce melodías y ritmos simples.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea melodías y ritmos simples.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Desarrollo motriz y auditivo en relación a ritmos y melodías musicales de nuestra cultura'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Nos movemos al escuchar melodías de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo la música mueve nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos una danza corta con movimientos propios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué melodía nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de la música de su cultura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce ritmos y melodías de su cultura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se mueve según ritmos y melodías.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Educación vial y peatonal en el entorno social'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a ser peatones y respetar el semáforo en una calle dibujada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre la educación vial y peatonal.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un paso de cebra y un semáforo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo cruzamos la calle.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las normas de seguridad vial.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce normas de educación vial.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Practica normas de seguridad peatonal.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Expresiones artísticas con materiales del contexto (plantas, rocas, semillas, entre otros)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recolectamos hojas, semillas y piedras en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué podemos crear con materiales de la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cuadro con semillas, hojas y piedras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestra obra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los materiales de su contexto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce materiales del contexto para crear.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea una obra con materiales naturales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Expresiones culturales y artísticas en la familia y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos danzas, tejidos y pinturas de la familia y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las expresiones culturales que conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una expresión artística sencilla de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué expresión cultural practica nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las expresiones culturales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce expresiones culturales y artísticas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una expresión artística de su cultura.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Manifestaciones artísticas de nuestra cultura: pintura, modelado e imágenes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos pinturas, cerámicas y figuras de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las manifestaciones artísticas de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Modelamos una figura inspirada en nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué figura modelamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las manifestaciones artísticas de su cultura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce manifestaciones artísticas de su cultura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Modela una figura inspirada en su cultura.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Jugamos a contar sonidos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recordamos nombres de animales y damos una palmada por cada sílaba.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un cuadro por cada sílaba del nombre de animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué animal tenía más sílabas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con palabras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce las sílabas de las palabras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Cuenta sílabas con palmadas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Control postural a partir de la estabilidad y la orientación del cuerpo en el espacio'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a mantener posturas como estatuas en un pie y con los brazos abiertos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo mantener una buena postura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Recorremos un circuito de posturas y equilibrio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué postura fue más difícil.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera en las actividades de postura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la importancia de la postura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Mantiene el control postural.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Coordinación de movimientos con obstáculos en actividades individuales y grupales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recorremos un circuito con obstáculos solos y en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo pasar obstáculos sin caernos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos un circuito con obstáculos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué obstáculo nos costó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Colabora con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de superar obstáculos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Coordina movimientos con obstáculos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Desplazamientos y cambios de dirección por medio de circuitos en forma individual y grupal'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recorremos circuitos con cambios de dirección solos y en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las direcciones del movimiento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos un circuito con flechas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué dirección seguimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta a sus compañeros en los circuitos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce cambios de dirección.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se desplaza cambiando de dirección.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Formas de lanzamiento de diversos objetos, con dirección (con una y dos manos)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a lanzar pelotas y bolsitas a un blanco con una y dos manos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo lanzar con dirección.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Organizamos un juego de puntería en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cuántas veces acertamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera en los lanzamientos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de lanzar.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Lanza objetos con dirección.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Medios de transporte y su importancia en la comunidad para incrementar la productividad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a transportar productos de la comunidad en camiones de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo los medios de transporte ayudan a llevar los productos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un camión con cajas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué productos se llevan en camión.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los medios de transporte.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la importancia del transporte en la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un medio de transporte.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Medios de transporte'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Imitamos los sonidos de distintos medios de transporte.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué medio de transporte usamos para ir lejos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Clasificamos transportes de tierra, agua y aire.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué medio usamos en un viaje.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los medios de transporte.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce medios de transporte.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Clasifica medios de transporte.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Educación vial y peatonal'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos al semáforo para autos y para peatones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los colores del semáforo y cómo cruzar la calle.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un semáforo peatonal.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo cruzaremos la calle.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las normas viales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el semáforo peatonal.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un semáforo peatonal.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Conciencia silábica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos a la maestra o el maestro contar sílabas y las repetimos con palmadas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las sílabas de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un cuadro por cada sílaba.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra fue más larga.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con palabras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce las sílabas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Cuenta sílabas en palabras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Medios de comunicación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos con un teléfono de vasos y una radio de cartón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos sobre los beneficios de los medios de comunicación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un medio de comunicación con material reciclado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué medio usamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Usa con responsabilidad los medios de comunicación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los beneficios de los medios de comunicación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un medio de comunicación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Alimentación saludable, nutritiva y culturalmente apropiada, higiene y consumo en la familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Probamos alimentos de la comunidad (quinua, maíz, frutas) después de lavarnos las manos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la alimentación saludable y apropiada a nuestra cultura y la higiene al comer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Preparamos en grupo una merienda sana con alimentos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento de nuestra cultura comeremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica hábitos de higiene antes de comer.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce alimentos saludables de su cultura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en la preparación de una merienda saludable.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Cuerpo humano, cuidado e higiene personal en la familia, la escuela y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos el lavado de manos, de cara y de dientes con una canción.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo cuidar el cuerpo en la familia, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel con los pasos del aseo personal.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hábito de aseo cumplimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica hábitos de higiene personal.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce formas de cuidar e higienizar su cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Realiza su aseo personal siguiendo pasos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Partes del cuerpo humano, características, funciones'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a «Cabeza, hombros, rodillas y pies» tocando cada parte del cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las partes del cuerpo, para qué sirven y cómo protegerlas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Armamos un rompecabezas del cuerpo humano.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué parte del cuerpo cuidaremos mejor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida y protege su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce las partes del cuerpo y sus funciones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Arma un rompecabezas del cuerpo humano.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Mi cuerpo: un regalo maravilloso'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Cantamos «Mi cuerpo es maravilloso» al ritmo de taquirari moviendo cada parte.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre lo que podemos hacer con las manos, los pies y todo el cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Remarcamos la silueta del cuerpo de una niña y un niño y la decoramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué nos gusta hacer con nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce lo que puede hacer con las partes de su cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Remarca y decora la silueta del cuerpo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Cuidamos nuestro cuerpo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Señalamos y nombramos las partes del cuerpo en un compañero y en un muñeco.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo cuidar cada parte de nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Encerramos y unimos las partes del cuerpo en una lámina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué parte del cuerpo cuidamos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida cada parte de su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Identifica las partes del cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Relaciona las partes del cuerpo en una lámina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Nuestro cuerpo necesita estar limpio'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a bañar un muñeco y nombramos lo que lavamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre por qué es importante mantener limpio nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un dibujo de nuestra rutina de aseo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cuántas veces nos lavamos las manos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica hábitos de limpieza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia de la higiene del cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa su rutina de aseo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Encontramos los materiales de aseo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a encontrar los materiales de aseo escondidos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre el uso adecuado del jabón, la toalla, el cepillo y el peine.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Repasamos y coloreamos los materiales de aseo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué material de aseo usamos cada día.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Usa con cuidado sus materiales de aseo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los materiales de aseo personal.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Identifica los materiales de aseo y su uso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Hábitos alimentarios, saludables, nutritivos, naturales y consumo equilibrado en la familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a la tiendita con alimentos naturales y elegimos los más sanos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los hábitos de comer sano y en cantidades equilibradas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un plato equilibrado con recortes de alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento sano comimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra preferencia por alimentos naturales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce hábitos alimentarios saludables.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un plato equilibrado con recortes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Salud integral: física, emocional y social en interacción con el ambiente'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos, descansamos y compartimos en un circuito de bienestar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo cuidamos el cuerpo, las emociones y la relación con los demás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de cosas que nos hacen sentir bien.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hicimos hoy para estar bien.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su salud física y emocional.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce acciones que favorecen su salud integral.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de bienestar.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Exploramos con nuestros sentidos lo que nos rodea'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Exploramos con los ojos vendados objetos para tocar, oler, escuchar y probar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre las funciones de los cinco sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una caja de los sentidos con objetos de distintas texturas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué sentido usamos más hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra curiosidad al explorar su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los cinco sentidos y sus funciones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Explora objetos con sus sentidos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Comprendemos el pictograma'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Leemos el pictograma de los sentidos señalando cada imagen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Respondemos qué sentido nos permite ver, oler, oír, tocar y saborear.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Unimos cada sentido con su órgano en una lámina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué sentido descubrimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Escucha con atención la lectura de imágenes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Relaciona los sentidos con sus órganos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Une sentidos con órganos en una lámina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Cuidamos nuestros sentidos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a proteger los ojos del sol y los oídos de ruidos fuertes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre los cuidados que necesitan nuestros cinco sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel con los cuidados de los sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidaremos nuestros sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida sus sentidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce cuidados para sus sentidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de cuidado de los sentidos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Es importante la interacción con nuestro medio ambiente'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Salimos al patio a observar, tocar y escuchar la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Observamos imágenes y conversamos por qué es importante relacionarnos con el medio ambiente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Dibujamos lo que más nos gustó del patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidaremos el medio ambiente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora su relación con el medio ambiente.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia del medio ambiente.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa su entorno en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Cuidado y protección del agua de los ríos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos fotografías de ríos y lagos limpios y contaminados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo cuidar el agua de los ríos, lagos y ojos de agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un río de papel limpio con peces y plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos para no contaminar el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el agua de su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia del agua dulce.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un río limpio con papel.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
